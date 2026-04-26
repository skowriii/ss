#!/usr/bin/env python3

import os
import subprocess
import sys

def GetIcons(path: str = "") -> list[str]:
    icons = []

    with os.scandir(path) as it:
        for entry in it:
            if entry.is_file():
                icons.append(entry.path)
            if entry.is_dir():
                icons.extend(GetIcons(entry.path))

    return icons

def ShowProgress(items, prefix = "", width = 60, output = sys.stdout) -> None:
    count = len(items)

    def show(j):
        x = int(width * j / count)

        print(f"{prefix}[{u'#' * x}{('.' * (width - x))}] {j}/{count}\x1b[K",
              end="\n",
              file=output)

    show(0.1)

    for i, item in enumerate(items):
        yield item
        show(i + 1)

if __name__ == "__main__":
    icons = GetIcons("./Icons/")

    for icon in ShowProgress(icons):
        print(f"\x1b[2FCompressing \"{icon}\"...\x1b[K")

        subprocess.run(["scour",
                        "-i", icon,
                        "-o", icon + ".compressed.svg",
                        "--disable-style-to-xml",
                        "--strip-xml-prolog",
                        "--remove-titles",
                        "--remove-descriptions",
                        "--remove-metadata",
                        "--remove-descriptive-elements",
                        "--enable-comment-stripping",
                        "--no-line-breaks",
                        "--strip-xml-space"
                       ],
                       capture_output=True,
                       check=True)

        os.replace(icon + ".compressed.svg", icon)
