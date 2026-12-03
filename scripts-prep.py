from pathlib import Path
import re
root = Path('src/content/docs')
out = Path('public/examples')
out.mkdir(parents=True, exist_ok=True)
lines = ['---','title: 例題ファイルをダウンロード','description: 各章のコードを独立した .lean ファイルとして試す。','sidebar:','  order: 4','---','','各ファイルは `import Std` 付きです。**Lean 4.32.0** で、以下の検証用ファイルをすべて検査できます。','','```bash','lean ファイル名.lean','```','','ファイルは章ごとに独立しています。ファイル名のリンクから開き、保存してVS Codeで編集してください。','']
all_blocks = 0
expected = set()
for p in sorted(root.rglob('*.md')):
    raw = p.read_text()
    blocks = re.findall(r'^```lean\n(.*?)^```', raw, flags=re.M|re.S)
    if not blocks: continue
    name = p.stem.replace('-', '_') + '.lean'
    if name in expected:
        raise SystemExit(f'Duplicate generated filename: {name}')
    expected.add(name)
    title = re.search(r'^title: (.+)', raw, re.M).group(1).strip('"')
    data = 'import Std\n\n-- ' + title + '\n\nnamespace LeanBook\n\n' + '\n\n'.join(block.strip() for block in blocks) + '\n\nend LeanBook\n'
    (out / name).write_text(data)
    lines.append(f'- **{title}**: [`{name}`](../../examples/{name})（{len(blocks)}ブロック）')
    all_blocks += len(blocks)
orphaned = {p.name for p in out.glob('*.lean')} - expected
if orphaned:
    raise SystemExit('Remove obsolete generated examples: ' + ', '.join(sorted(orphaned)))
(root/'reference'/'downloads.md').write_text('\n'.join(lines) + '\n')
print(f'{all_blocks} Lean code blocks')
