{{/* values */}}
{{- define "security.wardpod.defaultValues" }}
{{- $me := .Values.components.security.wardpod }}
cluster:
  name: {{ .Values.general.clusterName | quote }}

agent:
  resources:
  {{- if include "common.used" .Values.components.security.trivy }}
    requests:
      cpu: 100m
      memory: 256Mi
    limits:
      memory: 512Mi
  {{- else }}
    requests:
      cpu: 100m
      memory: 1000Mi
    limits:
      memory: 2Gi
  {{- end }}

collect:
  {{- if include "common.used" .Values.components.security.trivy }}
  source: operator
  {{- else }}
  source: builtin
  {{- end }}

scanner:
  serverMatch: true

  {{- if not (((($me.Values).scanner)).registryAuth).existingSecret }}
  registryAuth:
    existingSecret: merged-registry-credentials
  {{- end }}

  {{- if not (include "common.used" .Values.components.security.trivy) }}
  cache:
    sizeLimit: 1Gi
    persistence:
      enabled: true
      storageClass: {{ include "common.storage.rwo" . }}
      size: 1Gi
  {{- end }}

{{- if $me.excludeFromBackup }}
podLabels:
  # for FileSystemBackup
  velero.io/exclude-from-backup: "true"
{{- end }}

{{- end }}


{{/* merged values : default + user  */}}
{{- define "security.wardpod.mergedValues" }}
{{- $me := .Values.components.security.wardpod }}
{{- $defaultValues := include "security.wardpod.defaultValues" . | fromYaml }}
{{- $customValues := $me.values | default dict }}
{{- mergeOverwrite $defaultValues $customValues | toYaml }}
{{- end }}
