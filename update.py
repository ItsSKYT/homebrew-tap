"""Bumps the casks to the latest GitHub releases. Run daily by .github/workflows/update.yml."""
import json
import os
import re
import urllib.request

# cask -> (repo, {sha256 key in the cask: file name in the release})
CASKS = {
    "xdrives": ("ItsSKYT/xDrives", {"arm": "xDrives-{v}-macos-arm64.dmg", "intel": "xDrives-{v}-macos-x64.dmg"}),
    "oxytone": ("ItsSKYT/Oxytone", {"": "Oxytone-macos-arm64.zip"}),
}

for cask, (repo, files) in CASKS.items():
    req = urllib.request.Request(f"https://api.github.com/repos/{repo}/releases/latest", headers={"Authorization": f"Bearer {os.environ['GH_TOKEN']}"})
    release = json.load(urllib.request.urlopen(req))
    version = release["tag_name"].removeprefix("v")
    digests = {a["name"]: (a.get("digest") or "").removeprefix("sha256:") for a in release["assets"]}
    path = f"Casks/{cask}.rb"
    text = open(path).read()
    for key, name in files.items():
        sha = digests.get(name.format(v=version), "")
        if not re.fullmatch(r"[0-9a-f]{64}", sha):
            print(f"{cask}: {name.format(v=version)} is missing from {release['tag_name']}, skipping")
            break
        text = re.sub((rf'({key}:\s+)' if key else r"(sha256 )") + r'"[0-9a-f]{64}"', rf'\g<1>"{sha}"', text)
    else:
        if cask == "oxytone":
            # 0.2.0 was released as Rustify. The first Oxytone release (0.3.0) changes the file and app names
            # and no longer needs Soloist. Later runs find nothing to replace.
            text = text.replace("Rustify-macos-arm64.zip", "Oxytone-macos-arm64.zip").replace('app "Rustify.app"', 'app "Oxytone.app"')
            text = re.sub(r"    Version 0\.2\.0 is still.*?soloist\.md\n", "", text, flags=re.S)
            if "Oxytone-macos" in text:
                readme = open("README.md").read()
                open("README.md", "w").write(re.sub(r"Until Oxytone 0\.3\.0 is out.*\n\n", "", readme))
        text = re.sub(r'version "[^"]+"', f'version "{version}"', text, count=1)
        open(path, "w").write(text)
        print(f"{cask}: {version}")
