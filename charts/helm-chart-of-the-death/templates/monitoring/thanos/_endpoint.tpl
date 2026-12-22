{{/* thanos endpoint */}}
{{- define "monitoring.thanos.endpoint" -}}
http://thanos-query.{{ .Values.components.monitoring.thanos.namespace }}.svc.cluster.local.:10902
{{- end }}
