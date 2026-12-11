kubectl create namespace monitoring                # namespace for loki and fluent bit
kubectl create namespace prometheus-stack
kubectl create namespace voting-app

helm install votingapp oci://registry-1.docker.io/voting/app --version v1.0.20 -n voting-app

helm install prometheus oci://ghcr.io/prometheus-community/charts/kube-prometheus-stack -n prometheus-stack

helm repo add fluent https://fluent.github.io/helm-charts
helm install fluent-bit fluent/fluent-bit -f fluentBit-values.yaml -n monitoring

helm repo add grafana-community https://grafana-community.github.io/helm-charts
helm repo update
helm install loki grafana-community/loki -f loki-values.yaml -n monitoring

kubectl get secret prometheus-grafana -n prometheus-stack -o json | grep "admin-password" | cut -d '"' -f4 | base64 -d 
