{{/* values */}}
{{- define "monitoring.x509CertificateExporter.defaultValues" }}


prometheusRules:
{{- if include "common.used" .Values.components.monitoring.kubePrometheusStack }}
  create: true
  # kyverno autorenew at 15 days
  warningDaysLeft: 14
  criticalDaysLeft: 3
{{- else }}
  create: false
{{- end }}

prometheusServiceMonitor:
  {{- if include "common.used" .Values.components.monitoring.kubePrometheusStack }}
  create: true
  {{- else }}
  create: false
  {{- end }}

{{- if eq .Values.kubernetesDistribution "k3s" }}
hostPathsExporter:
  daemonSets:
    masters:
      tolerations:
        - key: master
          operator: Exists
          effect: NoSchedule
      affinity:
        nodeAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            nodeSelectorTerms:
            - matchExpressions:
              - key: node-role.kubernetes.io/control-plane 
                operator: In
                values:
                - "true"
      # config from https://github.com/enix/x509-certificate-exporter/blob/main/docs/examples/distros/k3s.values.yaml
      watchFiles:
        # Server-side CAs and bundles
        - /var/lib/rancher/k3s/server/tls/server-ca.crt
        - /var/lib/rancher/k3s/server/tls/client-ca.crt
        - /var/lib/rancher/k3s/server/tls/request-header-ca.crt
        # Serving certs for the apiserver
        - /var/lib/rancher/k3s/server/tls/serving-kube-apiserver.crt
        # Client certs
        - /var/lib/rancher/k3s/server/tls/client-kube-apiserver.crt
        - /var/lib/rancher/k3s/server/tls/client-controller.crt
        - /var/lib/rancher/k3s/server/tls/client-scheduler.crt
        - /var/lib/rancher/k3s/server/tls/client-kube-proxy.crt
        # etcd — only present when k3s is configured with embedded
        # etcd (default is sqlite). Drop these lines on sqlite-backed
        # single-server installs.
        - /var/lib/rancher/k3s/server/tls/etcd/server-ca.crt
        - /var/lib/rancher/k3s/server/tls/etcd/peer-ca.crt
        - /var/lib/rancher/k3s/server/tls/etcd/client-ca.crt
        # Agent role on the server node
        - /var/lib/rancher/k3s/agent/client-kubelet.crt
        - /var/lib/rancher/k3s/agent/serving-kubelet.crt
      watchKubeconfFiles:
        - /etc/rancher/k3s/k3s.yaml
    nodes:
      tolerations:
        - key: storage
          operator: Exists
          effect: NoSchedule
      affinity:
        nodeAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            nodeSelectorTerms:
            - matchExpressions:
              - key: node-role.kubernetes.io/control-plane 
                operator: NotIn
                values:
                - "true"
      # config from https://github.com/enix/x509-certificate-exporter/blob/main/docs/examples/distros/k3s.values.yaml
      watchFiles:
        - /var/lib/rancher/k3s/agent/client-kubelet.crt
        - /var/lib/rancher/k3s/agent/serving-kubelet.crt
        - /var/lib/rancher/k3s/agent/client-ca.crt
        - /var/lib/rancher/k3s/agent/server-ca.crt
  resources:
    requests:
      cpu: 2m
      memory: 30M
    limits:
      cpu: 1000m
      memory: 45M
{{- end }}

secretsExporter:
  revisionHistoryLimit: {{ .Values.general.revisionHistoryLimit }}
  cache:
    maxDuration: 600
  resources:
    limits:
      cpu: 1000m
{{- end }}

{{/* merged values : default + user  */}}
{{- define "monitoring.x509CertificateExporter.mergedValues" }}
{{- $me := .Values.components.monitoring.x509CertificateExporter }}
{{- $defaultValues := include "monitoring.x509CertificateExporter.defaultValues" . | fromYaml }}
{{- $customValues := $me.values | default dict }}
{{- mergeOverwrite $defaultValues $customValues | toYaml }}
{{- end }}
