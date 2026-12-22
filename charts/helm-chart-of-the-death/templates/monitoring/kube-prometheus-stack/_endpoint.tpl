{{/* alertManager endpoint */}}
{{- define "monitoring.kubePrometheusStack.alertManagerEndpoint" -}}
http://prometheus-kube-prometheus-alertmanager.{{ .Values.components.monitoring.kubePrometheusStack.namespace}}.svc.cluster.local.:9093
{{- end }}

{{/* prometheus write endpoint */}}
{{- define "monitoring.kubePrometheusStack.prometheusWriteEndpoint" -}}
http://prometheus-kube-prometheus-prometheus.{{ .Values.components.monitoring.kubePrometheusStack.namespace}}.svc.cluster.local.:9090/api/v1/write
{{- end }}
