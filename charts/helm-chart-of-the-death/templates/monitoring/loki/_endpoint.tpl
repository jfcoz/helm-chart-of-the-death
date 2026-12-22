{{/* loki read endpoint */}}
{{- define "monitoring.loki.readEndpoint" }}
{{- $me := .Values.components.monitoring.loki }}
{{- if eq $me.config.deploymentMode "SimpleScalable" -}}
http://loki-read.{{ $me.namespace}}.svc.cluster.local.:3100
{{- else if eq $me.config.deploymentMode "Distributed" -}}
http://loki-query-frontend.{{ $me.namespace}}.svc.cluster.local.:3100
{{- else if eq $me.config.deploymentMode "Monolithic" -}}
http://loki.{{ $me.namespace}}.svc.cluster.local.:3100
{{- else }}
{{- fail "Unsupported monitoring.loki.config.deploymentMode" }}
{{- end }}
{{- end }}

{{/* loki write endpoint */}}
{{- define "monitoring.loki.writeEndpoint" -}}
{{- $me := .Values.components.monitoring.loki }}
{{- if eq $me.config.deploymentMode "SimpleScalable" -}}
http://loki-write.{{ $me.namespace}}.svc.cluster.local.:3100
{{- else if eq $me.config.deploymentMode "Distributed" -}}
http://loki-distributor.{{ $me.namespace}}.svc.cluster.local.:3100
{{- else if eq $me.config.deploymentMode "Monolithic" -}}
http://loki.{{ $me.namespace}}.svc.cluster.local.:3100
{{- else }}
{{- fail "Unsupported monitoring.loki.config.deploymentMode" }}
{{- end }}
{{- end }}
