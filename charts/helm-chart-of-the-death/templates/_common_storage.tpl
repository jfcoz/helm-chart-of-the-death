{{/* common.storage.rwo: default ReadWriteOnce storage class to use */}}
{{- define "common.storage.rwo" }}
{{- if include "common.used" .Values.components.storage.rook -}}
ceph-block
{{- else if eq .Values.cloudProvider "none" -}}
{{- if eq .Values.kubernetesDistribution "kind" -}}
standard
{{- else if eq .Values.kubernetesDistribution "k3s" -}}
local-path
{{- else }}
{{- fail "unsupported kubernetesDistribution on this cloudProvider" }}
{{- end }}
{{- else if eq .Values.cloudProvider "scw" -}}
sbs-default
{{- else if eq .Values.cloudProvider "aws" -}}
{{- /* requires the EBS CSI driver and a gp3 StorageClass (not created by default on EKS) */ -}}
gp3
{{- else if eq .Values.cloudProvider "gcp" -}}
standard-rwo
{{- else if eq .Values.cloudProvider "ovh" -}}
{{- if eq .Values.kubernetesDistribution "k3s" -}}
local-path
{{- else }}
csi-cinder-high-speed
{{- end }}
{{- else }}
{{- fail "unsupported cloudProvider" }}
{{- end }}
{{- end }}
