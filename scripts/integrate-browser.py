from pathlib import Path
import yaml
root = Path(__file__).resolve().parents[1]
items = {"ch09-example01": "chapters/09.qmd", "capstone-statistics": "chapters/16.qmd", "capstone-math": "chapters/16.qmd"}
for app, chapter in items.items():
    if not (root / "browser-apps" / app / "index.html").is_file():
        raise SystemExit(f"Missing browser export: {app}")
for app, chapter in items.items():
    path = root / chapter
    text = path.read_text()
    marker = f"<!-- browser:{app} -->"
    if marker not in text:
        text += f'\n\n{marker}\n\n## Interactive demonstration: {app}\n\n::: {{.content-visible when-format="html"}}\n\n<iframe class="app-frame" title="Interactive demonstration {app}" src="../browser-apps/{app}/index.html" loading="lazy"></iframe>\n\n:::\n'
        path.write_text(text)
config = root / "_quarto.yml"
y = yaml.safe_load(config.read_text())
if "browser-apps/**" not in y["project"]["resources"]:
    y["project"]["resources"].append("browser-apps/**")
config.write_text(yaml.safe_dump(y, sort_keys=False))
