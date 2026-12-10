"""Lightweight source and reproducibility checks for the Sine beta DLR snapshot."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import tomllib
from lean_lex import spans, token_hash, self_test

ROOT = Path(__file__).resolve().parents[1]
ALLOWED_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}

def load(name):
    return json.loads((ROOT / name).read_text())

def validate():
    self_test()
    inventory = {}
    for line in (ROOT / 'verification/files.sha256').read_text().splitlines():
        digest, name = line.split('  ', 1)
        path = ROOT / name
        assert path.resolve().is_relative_to(ROOT) and path.is_file() and not path.is_symlink(), name
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, name
        inventory[name] = digest
    actual = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob('*')
              if p.is_file() and not any(x in {'.lake', '.git', '__pycache__'} for x in p.relative_to(ROOT).parts)}
    assert actual == set(inventory) | {'verification/files.sha256'}, 'File inventory differs'
    assert not (ROOT / '.github').exists(), 'Unexpected automation directory'
    sources = load('verification/lean-sources.json')
    actual_lean = {n for n in actual if n.endswith('.lean')}
    assert actual_lean == set(sources), 'Lean inventory differs'
    modules = {}
    config_files = [ROOT / 'lakefile.toml'] + sorted((ROOT / 'vendor').glob('*/lakefile.toml'))
    for config_path in config_files:
        config = tomllib.loads(config_path.read_text())
        base = config_path.parent
        for lib in config.get('lean_lib', []):
            src = base / lib.get('srcDir', '.')
            # Each file is indexed relative to its library's source root.
            for path in src.rglob('*.lean'):
                rel = path.relative_to(src).with_suffix('')
                if any(x in {'vendor', 'comparators', 'verification', '.lake'} for x in rel.parts):
                    continue
                name = '.'.join(rel.parts)
                if not (name == lib['name'] or name.startswith(lib['name'] + '.') or
                        any(name == glob.removesuffix('.*').removesuffix('.+')
                            or name.startswith(glob.removesuffix('.*').removesuffix('.+') + '.')
                            for glob in lib.get('globs', []))):
                    continue
                modules[name] = path
    for name, info in sources.items():
        text = (ROOT / name).read_text()
        assert token_hash(text) == info['executable_token_sha256'], name
        assert hashlib.sha256(text.encode()).hexdigest() == info['sha256'], name
        code = ''.join(t if k != 'comment' else '\n' * t.count('\n') + ' ' for k, t in spans(text))
        for imp in re.findall(r'^(?:(?:public|private|meta) )*import\s+(?:all )?([\w.]+)', code, re.M):
            assert imp.split('.')[0] in {'Mathlib', 'Batteries', 'Aesop', 'Qq', 'ProofWidgets',
                'Plausible', 'LeanSearchClient', 'ImportGraph', 'Cli', 'Lean', 'Lake', 'Init', 'Std'} or imp in modules, (name, imp)
        holes = [t for k,t in spans(text) if k == 'identifier' and t in {'sorry', 'admit', 'axiom'}]
        assert not holes or (name == 'comparators/ComparatorChecks/Challenge.lean' and holes == ['sorry'] * 15), (name, holes)
    public_pins = {}
    for path in [ROOT / 'lake-manifest.json'] + sorted((ROOT / 'vendor').glob('*/lake-manifest.json')):
        for package in json.loads(path.read_text())['packages']:
            if package['type'] == 'git':
                assert package['url'].split('/')[3] in {'leanprover', 'leanprover-community'}, package
                assert re.fullmatch('[0-9a-f]{40}', package['rev']), package
                key = package['name']
                assert key not in public_pins or public_pins[key] == package['rev'], package
                public_pins[key] = package['rev']
            else:
                assert package['type'] == 'path', package
                assert (path.parent / package['dir']).resolve().is_relative_to(ROOT), package
                assert (path.parent / package['dir'] / 'lakefile.toml').is_file(), package
    for path in config_files:
        for package in tomllib.loads(path.read_text()).get('require', []):
            if 'path' in package:
                assert (path.parent / package['path'] / 'lakefile.toml').is_file(), package
            else:
                assert package['git'].split('/')[3] in {'leanprover', 'leanprover-community'}, package
                assert public_pins[package['name']] == package['rev'], package
    ledger = load('verification/statements.json')
    expected = {s['declaration'] for s in ledger['statements']}
    challenge = (ROOT / 'comparators/ComparatorChecks/Challenge.lean').read_text()
    for item in ledger['statements']:
        short = item['declaration'].split('.')[-1]
        start = re.search(r'(?m)^theorem ' + short + r'\s*:', challenge).start()
        end = challenge.index(':= by', start)
        assert token_hash(challenge[start:end].rstrip()) == item['signature_token_sha256'], short
    for name in ['comparator.json', 'lean4lean.json']:
        config = load('comparators/' + name)
        assert set(config['theorem_names']) == expected
        assert set(config['permitted_axioms']) == ALLOWED_AXIOMS
        assert not config.get('definition_names')
        assert config['challenge_module'] == 'ComparatorChecks.Challenge'
        assert config['solution_module'] == 'ComparatorChecks.Solution'
    for path in ROOT.rglob('*.md'):
        if any(x in {'.lake', '.git'} for x in path.relative_to(ROOT).parts):
            continue
        for link in re.findall(r'\]\(([^)]+)\)', path.read_text()):
            if '://' in link or link.startswith('#'):
                continue
            assert (path.parent / link.split('#')[0]).exists(), (str(path), link)
    print(f'Checked {len(inventory)} files, {len(sources)} Lean source contracts, {len(expected)} statements.')
    print('Bundled imports, dependency paths, public pins and documentation links checked.')

def axiom_log(path):
    text = Path(path).read_text()
    expected = {s['declaration'] for s in load('verification/statements.json')['statements']}
    expected |= set(load('verification/statements.json')['production_exports'])
    found = set()
    for name, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", text, re.S):
        assert {a.strip() for a in raw.split(',') if a.strip()} <= ALLOWED_AXIOMS, name
        found.add(name)
    assert expected <= found, sorted(expected - found)
    assert 'sorryAx' not in text
    print('All expected axiom reports have the permitted closure.')

if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run Python without optimization.')
    parser = argparse.ArgumentParser()
    parser.add_argument('--axiom-log')
    args = parser.parse_args()
    validate()
    if args.axiom_log:
        axiom_log(args.axiom_log)
