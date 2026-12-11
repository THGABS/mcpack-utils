# mcpack-utils

Utilities for working with Minecraft packs.

## Tools

- `gen-contents.ps1` — Scan a pack directory and generate a `contents.json` manifest.
- `texture_list_gen.py` — Python CLI to generate a `textures_list.json` in each `textures/` folder, optionally recursing into `subpacks`.
- `brarchive.ps1` — Use brarchive CLI to correctly encode a pack and its subpacks, clean up unwanted files, and optionally zip it.
- `zip-pack.ps1` — Archive your pack as a zip file, with the `.mcpack` file extension if it is a Bedrock pack.

## Requirements

- [PowerShell](https://github.com/PowerShell/PowerShell)
- [Python](https://www.python.org/) 3.8+
- [bedrock-crustaceans/brarchive](https://github.com/bedrock-crustaceans/brarchive)
- [7-Zip](https://github.com/ip7z/7zip) CLI

## Examples

### Generate `contents.json`
Run this script from the root of the pack, or use the `-PackDir` argument to specify the pack folder:
```powershell
pwsh /path/to/mcpack-utils/gen-contents.ps1 -PackDir "/path/to/pack"
```
This writes `contents.json` in the pack directory listing files with extensions: `.json`, `.png`, `.tga`, `.hdr`, `.lang`

### Generate `textures_list.json`
Generate `textures_list.json` inside the `textures/` folder for the given pack:
```bash
python3 /path/to/mcpack-utils/texture_list_gen.py /path/to/pack
# Options:
#   -s, --subpacks   also generate texture lists for subpacks (if /subpacks exists)
#   -d, --display    print the texture list to stdout instead of creating files
```

### Archive a pack
Archive a pack as a zip file. It will automatically decide whether it is a Java or Bedrock pack, and use correct file filter and extension (zip/mcpack).

```powershell
pwsh /path/to/mcpack-utils/zip-pack.ps1 -PackDir "/path/to/pack" -OutputDir "/path/to/pack-archives"
```

Arguments (optional):
- `-PackDir`: Root of the pack directory; default to current directory (`./`)
- `-OutputDir`: Folder that stores the `.zip` or `.mcpack` archive; default to be the same as `-PackDir`
- `-PackName`: Specify a name for the pack your are archiving, instead of simply using the name of `-PackDir`

### Make a pack in brarchive
The `brarchive.ps1` script expects to be run from the pack folder. It:
- Encodes your pack contents in brarchive format
- Also deal with subpacks properly if a `subpacks/` directory exists
- Removes extra brarchive files that do not work
- Files in the pack's root directory will stay untouched
- Uses 7z to create a `.mcpack` archive in the configured output path (optional)

```powershell
pwsh /path/to/mcpack-utils/brarchive.ps1  -PackDir "/path/to/pack" -OutputDir "/path/to/mcpack-archives" -BrarchiveDir "/path/to/brarchives"
# It will prompt "Press Enter to output, or Ctrl + C to exit" before zipping.
```

Arguments (optional):
- `-PackDir`: Root of the pack directory; default to current directory (`./`)
- `-OutputDir`: Folder that stores the `.mcpack` archive, which will be delivered to `zip-pack.ps1`; default to be the same as `-PackDir`
- `-BrarchiveDir`: Temporary folder where contents from the original pack are transformed into `.brarchive` files; default to `../brarchive`
- `-PackName`: Specify a name for the pack your are archiving, instead of simply using the name of `-PackDir`
