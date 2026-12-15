{{/* common.storage.rwo: default ReadWriteOnce storage class to use */}}
{{- define "common.storage.rwo" }}
{{- if include "common.used" .Values.components.storage.rook -}}
ceph-block
{{- else if eq .Values.kubernetesDistribution "kind" -}}
local-path
{{- else if eq .Values.cloudProvider "scw" -}}
sbs-default
{{- else if eq .Values.cloudProvider "aws" -}}
{{- /* requires the EBS CSI driver and a gp3 StorageClass (not created by default on EKS) */ -}}
gp3
{{- else if eq .Values.cloudProvider "gcp" -}}
standard-rwo
{{- else }}
{{- fail "unsupported cloudProvider" }}
{{- end }}
{{- end }}
