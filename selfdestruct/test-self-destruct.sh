#!/bin/bash
set -eu
TARGET=target-$RANDOM
echo $TARGET
kubectl create namespace $TARGET
kubectl create --namespace $TARGET deployment blue --image jpetazzo/color --replicas 2
kubectl expose --namespace $TARGET deployment blue --port 80

SCHEDULE="$(date --date="@$(echo $(($(date +%s) + 120)))" "+%M %H %d %m *")"

# heredoc
kubectl apply -f- <<YAML
apiVersion: batch/v1
kind: CronJob
metadata:
  name: destruct-$TARGET
spec:
  jobTemplate:
    metadata:
      name: destruct-$TARGET
    spec:
      template:
        spec:
          volumes:
          - name: kubeconfig
            secret:
              secretName: kubeconfig
          containers:
          - command:
            - sh
            - -c
            - |
              apk add kubectl
              kubectl delete namespace $TARGET
            image: alpine
            name: destruct-$TARGET
            volumeMounts:
            - name: kubeconfig
              mountPath: /root/.kube
          restartPolicy: OnFailure
  schedule: "$SCHEDULE"
YAML
