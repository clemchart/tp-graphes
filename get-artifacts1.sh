#!/bin/sh
tok=$(tr -d ' \r\n' < ~/token.gh)

curl -L \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $tok" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  https://api.github.com/repos/clemchart/tp-graphes/actions/artifacts > gh-artifacts.json


echo "Téléchargement de l'artefact $id"

curl -L \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $tok" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  https://api.github.com/repos/clemchart/tp-graphes/actions/artifacts/$id/zip \
  --output artifact.zip

unzip -o artifact.zip