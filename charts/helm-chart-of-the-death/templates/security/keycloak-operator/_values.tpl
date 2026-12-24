{{/* values */}}
{{- define "security.keycloakOperator.defaultValues" }}
{{- $me := .Values.components.security.keycloakOperator }}
# no default values needed: the chart does not provide any ServiceMonitor
{{- end }}

{{/* merged values : default + user  */}}
{{- define "security.keycloakOperator.mergedValues" }}
{{- $me := .Values.components.security.keycloakOperator }}
{{- $defaultValues := include "security.keycloakOperator.defaultValues" . | fromYaml }}
{{- $customValues := $me.values | default dict }}
{{- mergeOverwrite $defaultValues $customValues | toYaml }}
{{- end }}
