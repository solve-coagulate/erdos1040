#!/usr/bin/env python3

from pathlib import Path
import sys

from pypdf import PdfReader


def main() -> int:
    if len(sys.argv) != 2:
        print("usage: extract-pdf-text.py PDF_FILE", file=sys.stderr)
        return 2

    pdf_path = Path(sys.argv[1])
    reader = PdfReader(str(pdf_path))
    for i, page in enumerate(reader.pages, 1):
        print(f"===== PAGE {i} =====")
        print(page.extract_text() or "")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
