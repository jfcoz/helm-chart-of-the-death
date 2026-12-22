{{/* values */}}
{{- define "database.opensearchOperator.defaultValues" }}
{{- $me := .Values.components.database.opensearchOperator }}

manager:
  resources:
    requests:
      cpu: 10m
      memory: 200Mi

webhook:
{{- if include "common.used" .Values.components.security.certManager }}
  enabled: true
  certManager:
    enabled: true
{{- else }}
  # the validating webhooks need a certificate issued by cert-manager
  enabled: false
{{- end }}
{{- end }}

{{/* merged values : default + user  */}}
{{- define "database.opensearchOperator.mergedValues" }}
{{- $me := .Values.components.database.opensearchOperator }}
{{- $defaultValues := include "database.opensearchOperator.defaultValues" . | fromYaml }}
{{- $customValues := $me.values | default dict }}
{{- mergeOverwrite $defaultValues $customValues | toYaml }}
{{- end }}
