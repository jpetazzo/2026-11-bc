#!/bin/sh
for COMPOSANT in hasher rng redis webui worker; do
  helm install $COMPOSANT ./generic --values values-$COMPOSANT.yaml
done

