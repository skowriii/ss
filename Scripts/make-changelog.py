#!/usr/bin/env python3

import subprocess

ss_changes: dict[str, str] = {}
sscli_changes: dict[str, str] = {}

def run(command: str) -> str:
    return subprocess.run(command, shell=True, check=True, capture_output=True).stdout.strip().decode("ascii")

def create_section(section_name: str, changes: dict[str, str]) -> str:
    section: str = ""

    if len(changes) > 0:
        section = f"\n## {section_name}\n"

        for hash, description in changes.items():
            description = description.replace("(sscli)", "")
            section += f"- {description} ([{hash[:10]}](https://codeberg.org/skowriii/ss/commit/{hash}))\n"

    return section

def check_eligibility(change: str) -> int:
    eligible: list[str] = ["feat", "fix"]

    for item in eligible:
        if change.startswith(item):
            if change.find("Scripts") != -1:
                continue
            elif change.find("sscli") != -1:
                return 0
            else:
                return 1

    return -1

if __name__ == "__main__":
    print("Getting start point...")
    start_hash: str = run("git log --pretty='format:%H %s' | grep 'version:' | awk 'NR == 1 { print $1 }'")

    print("Getting end point...")
    end_hash: str = run("git log --pretty='format:%H %s' | grep 'version:' | awk 'NR == 2 { print $1 }'")

    print("Getting changes...")
    changes: str = run(f"git log --pretty='format:%H %s' {start_hash}^ ^{end_hash}").split('\n')

    print("Determining ss and sscli changes...")
    for change in changes:
        hash: str = change.split(' ')[0]

        description: str = change.split(' ')[1:]
        description = ' '.join(description)

        if check_eligibility(description) == 0:
            sscli_changes[hash] = description
        elif check_eligibility(description) == 1:
            ss_changes[hash] = description

    print("Creating changelog...")
    changelog: str = "# Changelog"
    changelog += create_section("ss", ss_changes)
    changelog += create_section("sscli", sscli_changes)

    print("Changelog created! Copying to clipboard...")
    subprocess.run(["wl-copy", "-n"], input=changelog.encode("utf-8"), check=True)
