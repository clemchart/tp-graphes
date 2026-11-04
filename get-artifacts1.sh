#!/bin/sh
tok=$(cat token.gh)

id=$(jq -r '.artifacts[0].id' gh-artifacts.json)
echo "ID : $id"

curl -L \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $tok" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  https://api.github.com/repos/clemchart/tp-graphes/actions/artifacts

curl -L \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $tok" \
  -H "X-GitHub-Api-Version: 2022-11-28" \
  https://api.github.com/repos/clemchart/tp-graphes/actions/artifacts/$id/zip \
  --output artifact.zip

unzip artifact.zip