from pathlib import Path
root = Path('_book')
expected = ['index.html', 'gallery.html', 'images/cover.png']
expected += [f'chapters/{i:02}.html' for i in range(1,17)]
expected += [f'appendices/{x}.html' for x in 'ABCDEFG']
expected += [f'browser-apps/{x}/index.html' for x in ('ch09-example01','capstone-statistics','capstone-math')]
expected += [f'downloads/{x.name}' for x in Path('downloads').glob('*.zip')]
missing = [x for x in expected if not (root/x).is_file()]
if missing: raise SystemExit('Missing output: '+', '.join(missing))
print(f'Checked {len(expected)} generated files. Browser execution still requires testing.')
