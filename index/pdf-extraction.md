# PDF Extraction

This repository uses `pypdf` in the local `.venv` to extract text from PDF sources when needed.

## Environment

- Python virtualenv: [`.venv/`](/Users/benburns/src/erdos1040/.venv)
- PDF library: `pypdf`

## Extract text

Use the helper script:

```bash
.venv/bin/python3 scripts/extract-pdf-text.py your-file.pdf
```

## Notes

- This uses the existing `.venv`; do not recreate it unless it is missing.
- `pypdf` is already installed in the checked-in environment used for this workspace.
- If a PDF extraction becomes important enough to preserve, add the extracted result to the library and reference it from `index/source-coverage.md`.
