kubectl create namespace monitoring                # namespace for loki and fluent bit
kubectl create namespace prometheus-stack
kubectl create namespace voting-app
helm install votingapp oci://registry-1.docker.io/voting/app --version v1.0.20 -n voting-app
