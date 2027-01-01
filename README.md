# 🌟 Astronomican

Open-source tools, models and notes for tabletop wargaming: magnetized base inserts, transport crates and more, all parametric OpenSCAD.

## 📦 Models

| Model | What it is |
|---|---|
| [Base Insert](models/base_insert/README.md) | Magnet insert for the hollow underside of a round or oval miniature base, or of a vehicle hull |
| [Army Tray](models/army_tray/README.md) | Gridfinity tray that carries one unit of magnetized models or one vehicle in a crate, with a handle |

See [models/README.md](models/README.md) for the catalog and [data/bases.json](data/bases.json) for the base sizes the models know.

## 🧲 Magnet System

- 6x2 mm disc magnets, **North pole up** on every part.
- Printed layers between magnet and tray set the pull force.

## 🔧 Development

```sh
python -m venv .venv && source .venv/Scripts/activate   # .venv/bin/activate on Linux/macOS
pip install -r requirements.txt
scadm install
pre-commit install --hook-type pre-commit --hook-type commit-msg
```

Conventions follow [HomeRacker](https://github.com/kellerlabs/homeracker); agents read [AGENTS.md](AGENTS.md).

## 📄 License

[MIT](LICENSE), for code and models alike.

## ™️ Trademarks

Citadel, Games Workshop, Warhammer and Warhammer 40,000 are trademarks of Games Workshop Limited. This project is not affiliated with or endorsed by Games Workshop. Product names only describe what a part fits.
