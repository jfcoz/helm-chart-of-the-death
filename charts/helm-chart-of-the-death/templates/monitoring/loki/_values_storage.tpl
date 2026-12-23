{{/* values for loki.storage */}}
{{- define "monitoring.loki.loki.storage" }}
{{- $me := .Values.components.monitoring.loki }}

{{- if .Capabilities.APIVersions.Has "objectbucket.io/v1alpha1" }}
type: s3
use_thanos_objstore: true
bucketNames:
  chunks: ${CHUNKS_BUCKET}
  # https://github.com/grafana/loki/pull/19882
  ruler: unused
object_store:
  # https://grafana.com/docs/loki/latest/configure/#thanos_object_store_config
  s3:
    access_key_id: ${ACCESS_KEY_ID}
    secret_access_key: ${SECRET_ACCESS_KEY}
    endpoint: ${BUCKET_HOST}.cluster.local:${BUCKET_PORT}
    #endpoint: ${BUCKET_HOST}.cluster.local.:${BUCKET_PORT}
    # same as ceph-bucket storageClass
    #region: us-east-1
    # same as working tempo
    #region: rook
    # region from OBC configmap
    region: ${BUCKET_REGION}
    insecure: true
    bucket_lookup_type: path
    dualstack_enabled: false

{{- else if eq .Values.cloudProvider "aws" }}
type: s3
use_thanos_objstore: true
bucketNames:
  chunks: {{ (((((.Values.components).monitoring).loki).config).buckets).chunks | required "missing loki.monitoring.config.buckets.chunks" }}
  # https://github.com/grafana/loki/pull/19882
  ruler: unused
object_store:
  s3:
    # access_key_id/secret_access_key not needed, we use the serviceAccount role
    region: {{ $me.config.aws.region | required "missing monitoring.loki.config.aws.region" }}

{{- else if eq .Values.cloudProvider "gcp" }}
type: gcs
use_thanos_objstore: true
bucketNames:
  chunks: {{ (((((.Values.components).monitoring).loki).config).buckets).chunks | required "missing loki.monitoring.config.buckets.chunks" }}
  # https://github.com/grafana/loki/pull/19882
  ruler: unused
object_store:
  type: gcs
  #gcs:
    # access_key_id/secret_access_key not needed, we use the serviceAccount role
    #region: {{ $me.config.gcp.region | required "missing monitoring.loki.config.gcp.region" }}

{{- else if eq .Values.cloudProvider "scw" }}
type: s3
use_thanos_objstore: true
bucketNames:
  chunks: {{ (((((.Values.components).monitoring).loki).config).buckets).chunks | required "missing loki.monitoring.config.buckets.chunks" }}
  # https://github.com/grafana/loki/pull/19882
  ruler: unused
object_store:
  s3:
    access_key_id: ${ACCESS_KEY_ID}
    secret_access_key: ${SECRET_ACCESS_KEY}
    {{- if $me.config.aws.endpoint }}
    endpoint: {{ $me.config.aws.endpoint | quote }}
    {{- end }}
    # access_key_id/secret_access_key not needed, we use the serviceAccount role
    region: {{ $me.config.aws.region | required "missing monitoring.loki.config.aws.region" }}
    bucket_lookup_type: path

{{- else if ($me.values.minio).enabled }}
# use_thanos_objstore must be false in case minio is enabled
use_thanos_objstore: false

{{- else }}
# not implemented yet
type: s3
use_thanos_objstore: true
bucketNames:
  chunks: chunks
  ruler: unused
{{- end -}}

{{- end -}}




{{- define "monitoring.loki.loki.objectstore" -}}
{{- $me := .Values.components.monitoring.loki -}}
{{- if .Capabilities.APIVersions.Has "objectbucket.io/v1alpha1" -}}
s3
{{- else if eq .Values.cloudProvider "aws" -}}
s3
{{- else if eq .Values.cloudProvider "gcp" -}}
gcs
{{- else if eq .Values.cloudProvider "scw" -}}
s3
{{- else if ($me.values.minio).enabled -}}
s3
{{- else -}}
{{ fail "monitoning.loki.loki.objectore not implemented yet for this cloudProvider" }}
{{- end -}}
{{- end -}}



{{/* values for loki storage extraEnv for services needing access to the storage */}}
{{- define "monitoring.loki.loki.objectstoreExtraEnv" -}}
{{- $me := .Values.components.monitoring.loki -}}
{{- if .Capabilities.APIVersions.Has "objectbucket.io/v1alpha1" -}}
- name: ACCESS_KEY_ID
  valueFrom:
    secretKeyRef:
      name: loki-bucket
      key: AWS_ACCESS_KEY_ID
- name: SECRET_ACCESS_KEY
  valueFrom:
    secretKeyRef:
      name: loki-bucket
      key: AWS_SECRET_ACCESS_KEY
- name: CHUNKS_BUCKET
  valueFrom:
    configMapKeyRef:
      name: loki-bucket
      key: BUCKET_NAME
- name: BUCKET_HOST
  valueFrom:
    configMapKeyRef:
      name: loki-bucket
      key: BUCKET_HOST
- name: BUCKET_PORT
  valueFrom:
    configMapKeyRef:
      name: loki-bucket
      key: BUCKET_PORT
- name: BUCKET_REGION
  valueFrom:
    configMapKeyRef:
      name: loki-bucket
      key: BUCKET_REGION
{{- else if eq .Values.cloudProvider "aws" -}}
{{/* nothing, pod role */}}
{{- else if eq .Values.cloudProvider "gcp" -}}
{{/* nothing, pod role */}}
{{- else if eq .Values.cloudProvider "scw" -}}
- name: ACCESS_KEY_ID
  valueFrom:
    secretKeyRef:
      name: loki-bucket
      key: AWS_ACCESS_KEY_ID
- name: SECRET_ACCESS_KEY
  valueFrom:
    secretKeyRef:
      name: loki-bucket
      key: AWS_SECRET_ACCESS_KEY
{{- else if ($me.values.minio).enabled -}}
{{/* no more minio */}}
{{- else -}}
{{ fail "monitoning.loki.loki.objectoreExtraEnv not implemented yet for this cloudProvider" }}
{{- end -}}
{{- end }}
