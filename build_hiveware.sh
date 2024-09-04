docker buildx build -t registry.sectorfour/meleneth/hiveware:latest --push .
kubectl get pods | grep hiveware | awk '{print $1}' | xargs kubectl delete pod
