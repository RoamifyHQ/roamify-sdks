#!/usr/bin/env python3
"""The one version number every SDK shares: show it, check it, or set it everywhere it appears.

    python3 scripts/version.py show          # prints it (fails if the SDKs disagree)
    python3 scripts/version.py check 0.2.0   # fails unless every SDK carries 0.2.0
    python3 scripts/version.py set 0.2.0     # writes 0.2.0 everywhere and dates the changelogs

The version sits in package files, version constants (the User-Agent), the generator options in
generate.sh, the few generated lines that carry the generator's package version (so that a release
needs no regeneration), tests and READMEs. PLACES lists every one of them with the number of times
it must appear, so a file that changed shape stops the script instead of being skipped. A new place
that holds the version must be added to PLACES.

`set` also turns the "## Unreleased" heading of each sdks/<sdk>/CHANGELOG.md into
"## <version> (<date>)". A changelog without one gets a heading saying the SDK has no changes.
Python 3.9 or later, standard library only.
"""
import argparse
import datetime
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SDKS = ("typescript", "python", "go", "php", "java", "dotnet", "dart", "ruby")
RELEASE = re.compile(r"^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)$")

# (file, text around the version with {v} where the version goes, times it appears)
PLACES = [
    ("README.md", "Version `{v}`", 1),
    # TypeScript
    ("sdks/typescript/package.json", '"version": "{v}",', 1),
    ("sdks/typescript/package-lock.json", '"name": "@roamify/sdk",\n  "version": "{v}",', 1),
    ("sdks/typescript/package-lock.json", '"name": "@roamify/sdk",\n      "version": "{v}",', 1),
    ("sdks/typescript/src/version.ts", "export const VERSION = '{v}';", 1),
    ("sdks/typescript/test/client.test.ts", "expect(VERSION).toBe('{v}')", 1),
    ("sdks/typescript/test/client.test.ts", "'roamify-typescript/{v}'", 1),
    ("sdks/typescript/test/server.test.ts", "'roamify-typescript/{v}'", 1),
    # Python
    ("sdks/python/pyproject.toml", '\nversion = "{v}"\n', 1),
    ("sdks/python/roamify/_version.py", '__version__ = "{v}"', 1),
    ("sdks/python/generate.sh", "packageVersion={v},", 1),
    ("sdks/python/roamify/_generated/__init__.py", '__version__ = "{v}"', 1),
    ("sdks/python/roamify/_generated/api_client.py", "'OpenAPI-Generator/{v}/python'", 1),
    ("sdks/python/roamify/_generated/configuration.py", '"SDK Package Version: {v}"', 1),
    ("sdks/python/tests/test_client.py", 'assert __version__ == "{v}"', 1),
    ("sdks/python/tests/test_client.py", '"roamify-python/{v}"', 1),
    ("sdks/python/tests/test_server.py", '"roamify-python/{v}"', 1),
    # Go
    ("sdks/go/roamify.go", 'const Version = "{v}"', 1),
    ("sdks/go/generate.sh", "packageVersion={v},", 1),
    ("sdks/go/configuration.go", '"OpenAPI-Generator/{v}/go"', 1),
    ("sdks/go/client_test.go", 'if Version != "{v}"', 1),
    ("sdks/go/README.md", "sdks/go@v{v}", 1),
    ("sdks/go/README.md", "roamify-go/{v}`", 1),
    # PHP
    ("sdks/php/composer.json", '"version": "{v}",', 1),
    ("sdks/php/src/Roamify.php", "public const VERSION = '{v}';", 1),
    ("sdks/php/generate.sh", "artifactVersion={v},", 1),
    ("sdks/php/src/Configuration.php", "'OpenAPI-Generator/{v}/PHP'", 1),
    ("sdks/php/src/Configuration.php", "SDK Package Version: {v}'", 1),
    ("sdks/php/tests/ClientTest.php", "'roamify-php/{v}'", 2),
    ("sdks/php/README.md", "roamify-php/{v}`", 1),
    # Java
    ("sdks/java/pom.xml", "<artifactId>roamify-sdk</artifactId>\n  <version>{v}</version>", 1),
    ("sdks/java/src/main/java/com/getroamify/sdk/Roamify.java", 'public static final String VERSION = "{v}";', 1),
    ("sdks/java/generate.sh", "artifactVersion={v},", 1),
    ("sdks/java/src/main/java/com/getroamify/sdk/client/Configuration.java",
     'public static final String VERSION = "{v}";', 1),
    ("sdks/java/src/test/java/com/getroamify/sdk/ClientTest.java", '"roamify-java/{v}"', 2),
    ("sdks/java/README.md", "<version>{v}</version>", 1),
    ("sdks/java/README.md", 'implementation("com.getroamify:roamify-sdk:{v}")', 1),
    ("sdks/java/README.md", "roamify-java/{v}`", 1),
    # .NET
    ("sdks/dotnet/src/Roamify/Roamify.csproj", "<Version>{v}</Version>", 1),
    ("sdks/dotnet/src/Roamify/Core/RoamifyClient.cs", 'public const string Version = "{v}";', 1),
    ("sdks/dotnet/generate.sh", "packageVersion={v},", 1),
    ("sdks/dotnet/tests/Roamify.Tests/ClientTests.cs", '"roamify-dotnet/{v}"', 1),
    ("sdks/dotnet/README.md", "version {v},", 1),
    ("sdks/dotnet/README.md", "--version {v}", 2),
    ("sdks/dotnet/README.md", "roamify-dotnet/{v}`", 1),
    # Dart
    ("sdks/dart/pubspec.yaml", "\nversion: {v}\n", 1),
    ("sdks/dart/lib/src/http.dart", "const String roamifyVersion = '{v}';", 1),
    ("sdks/dart/generate.sh", "pubVersion={v},", 1),
    ("sdks/dart/test/client_test.dart", "'roamify-dart/{v}'", 1),
    ("sdks/dart/README.md", "version {v}, Dart", 1),
    ("sdks/dart/README.md", "roamify: ^{v}\n", 1),
    ("sdks/dart/README.md", "roamify-dart/{v}`", 1),
    # Ruby (roamify.gemspec reads Roamify::VERSION)
    ("sdks/ruby/lib/roamify/version.rb", "VERSION = '{v}'", 1),
    ("sdks/ruby/generate.sh", "gemVersion={v},", 1),
    ("sdks/ruby/test/client_test.rb", 'assert_equal "{v}", Roamify::VERSION', 1),
    ("sdks/ruby/test/client_test.rb", '"roamify-ruby/{v}"', 1),
    ("sdks/ruby/README.md", "roamify-ruby/{v}`", 1),
]

UNRELEASED = re.compile(r"^## \[?Unreleased\]?[ \t]*$", re.M | re.I)
NO_CHANGES = "No changes in this SDK; released to keep every SDK on the same version."


class Problem(Exception):
    pass


def pattern(template):
    before, _, after = template.partition("{v}")
    # The version may not run on into more digits ("0.1.0" must not match the start of "0.1.05").
    return re.compile(re.escape(before) + r"(?P<v>\d+\.\d+\.\d+)(?!\.?\d)" + re.escape(after))


def read(path):
    with open(ROOT / path, encoding="utf-8", newline="") as f:  # newline="": keep line endings as they are
        return f.read()


def write(path, text):
    with open(ROOT / path, "w", encoding="utf-8", newline="") as f:
        f.write(text)


def find(path, template, count):
    try:
        matches = list(pattern(template).finditer(read(path)))
    except FileNotFoundError:
        raise Problem(f"{path} does not exist; update PLACES in scripts/version.py")
    if len(matches) != count:
        raise Problem(
            f"{path}: expected {count} x {template!r}, found {len(matches)}. "
            "If the file changed shape, update PLACES in scripts/version.py."
        )
    return matches


def current():
    """The version every place carries; a Problem if they disagree."""
    seen = {}
    for path, template, count in PLACES:
        for m in find(path, template, count):
            seen.setdefault(m.group("v"), set()).add(path)
    if len(seen) > 1:
        lines = [f"  {v}: {', '.join(sorted(paths))}" for v, paths in sorted(seen.items())]
        raise Problem("the SDKs do not carry one version:\n" + "\n".join(lines))
    return next(iter(seen))


def as_tuple(version):
    return tuple(int(part) for part in version.split("."))


def set_version(new):
    old = current()  # also checks that every place is where PLACES says
    if new == old:
        print(f"Every SDK already carries {new}.")
        return
    if as_tuple(new) < as_tuple(old):
        raise Problem(f"{new} is lower than the current version {old}")

    def swap(m):
        start, end = m.span("v")
        return m.group(0)[: start - m.start()] + new + m.group(0)[end - m.start():]

    texts = {}
    for path, template, count in PLACES:
        text, replaced = pattern(template).subn(swap, texts.get(path) or read(path))
        if replaced != count:
            raise Problem(f"{path}: replaced {replaced} x {template!r}, expected {count}; nothing was written")
        texts[path] = text
    for path, text in texts.items():  # write only once every place is done
        write(path, text)
    print(f"{old} -> {new} in {len(PLACES)} places in {len(texts)} files.")

    without_notes = date_changelogs(new)
    if without_notes:
        print(
            "No '## Unreleased' notes in the CHANGELOG of: " + ", ".join(without_notes)
            + f'. Their {new} entry says: "{NO_CHANGES}"'
        )


def date_changelogs(version):
    heading = f"## {version} ({datetime.date.today().isoformat()})"
    without_notes = []
    for sdk in SDKS:
        path = f"sdks/{sdk}/CHANGELOG.md"
        text = read(path)
        if re.search(rf"^## \[?{re.escape(version)}(?!\.?\d)", text, re.M):
            continue  # already has an entry for this version
        text, found = UNRELEASED.subn(heading, text, count=1)
        if not found:
            first = re.search(r"^## ", text, re.M)
            at = first.start() if first else len(text)
            text = f"{text[:at]}{heading}\n\n{NO_CHANGES}\n\n{text[at:]}"
            without_notes.append(sdk)
        write(path, text)
    return without_notes


def release_version(text):
    if not RELEASE.match(text):
        raise argparse.ArgumentTypeError(f"{text!r} is not a version such as 0.2.0")
    return text


def main():
    parser = argparse.ArgumentParser(description="Show, check or set the version of every SDK.")
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("show", help="print the version every SDK carries")
    check = commands.add_parser("check", help="fail unless every SDK carries VERSION")
    check.add_argument("version", type=release_version)
    change = commands.add_parser("set", help="write VERSION everywhere and date the changelogs")
    change.add_argument("version", type=release_version)
    args = parser.parse_args()
    try:
        if args.command == "show":
            print(current())
        elif args.command == "check":
            version = current()
            if version != args.version:
                raise Problem(f"the SDKs carry {version}, not {args.version}")
            print(f"Every SDK carries {version}.")
        else:
            set_version(args.version)
    except Problem as problem:
        print(f"version.py: {problem}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
