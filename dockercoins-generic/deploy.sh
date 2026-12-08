#!/bin/sh
set -eu
for COMPOSANT in hasher rng redis webui worker; do
  helm upgrade --install $COMPOSANT ./generic --values values-$COMPOSANT.yaml
done

