#!/bin/sh
set -eu
for YAML in values-*.yaml; do
  BASENAME=${YAML%.yaml}
  COMPOSANT=${BASENAME#values-}
  helm upgrade --install $COMPOSANT ./generic --values $YAML
done

