#!/usr/bin/env bash
set -euo pipefail
iso="$1"
edition="$2"
test -s "$iso"
mkdir -p release
name="NOVA-OS-${edition}-amd64.iso"
mv "$iso" "release/$name"
cd release
sha256sum "$name" > SHA256SUMS.txt
notes="Image Debian 13 pour PC x86-64. A tester dans VirtualBox avant installation."
if (( $(stat -c %s "$name") >= 2147483648 )); then
  split -b 1900M -d -a 3 "$name" "$name.part"
  parts=("$name".part*)
  {
    printf '@echo off\r\ncd /d "%%~dp0"\r\n'
    printf 'copy /b '
    sep=''
    for part in "${parts[@]}"; do
      printf '%s"%s"' "$sep" "$part"
      sep='+'
    done
    printf ' "%s"\r\n' "$name"
    printf 'if errorlevel 1 (\r\n  echo Echec : verifiez que toutes les parties sont presentes.\r\n  pause\r\n  exit /b 1\r\n)\r\necho ISO reconstituee.\r\ncertutil -hashfile "%s" SHA256\r\necho Comparez cette empreinte a SHA256SUMS.txt.\r\npause\r\n' "$name"
  } > assembler-ISO.cmd
  rm -- "$name"
  notes="$notes Telechargez toutes les parties .part et assembler-ISO.cmd dans le meme dossier, puis lancez le fichier CMD pour recreer l ISO. Sous Linux : cat $name.part* > $name. Verifiez SHA256SUMS.txt."
else
  notes="$notes Telechargez directement le fichier ISO et verifiez SHA256SUMS.txt."
fi
tag="nova-${edition}-${GITHUB_RUN_ID}-${GITHUB_RUN_ATTEMPT}"
gh release create "$tag" --target "$GITHUB_SHA" --title "NOVA OS $edition - build $GITHUB_RUN_NUMBER" --notes "$notes" --draft --prerelease
gh release upload "$tag" ./*
gh release edit "$tag" --draft=false
