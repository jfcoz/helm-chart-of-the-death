{{- define "monitoring.kubePrometheusStack.kubeStateMetrics.Flux.rbac" }}
# From https://raw.githubusercontent.com/fluxcd/flux2-monitoring-example/refs/heads/main/monitoring/controllers/kube-prometheus-stack/kube-state-metrics-config.yaml
- apiGroups:
  - source.toolkit.fluxcd.io
  - kustomize.toolkit.fluxcd.io
  - helm.toolkit.fluxcd.io
  - notification.toolkit.fluxcd.io
  - image.toolkit.fluxcd.io
  resources:
  - gitrepositories
  - buckets
  - helmrepositories
  - helmcharts
  - ocirepositories
  - kustomizations
  - helmreleases
  - alerts
  - providers
  - receivers
  - imagerepositories
  - imagepolicies
  - imageupdateautomations
  verbs: [ "list", "watch" ]
{{- end }}

{{- define "monitoring.kubePrometheusStack.kubeStateMetrics.Flux.customResourceState" }}
# From https://raw.githubusercontent.com/fluxcd/flux2-monitoring-example/refs/heads/main/monitoring/controllers/kube-prometheus-stack/kube-state-metrics-config.yaml
- groupVersionKind:
    group: kustomize.toolkit.fluxcd.io
    version: v1
    kind: Kustomization
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux Kustomization resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        revision: [ status, lastAppliedRevision ]
        source_name: [ spec, sourceRef, name ]
- groupVersionKind:
    group: helm.toolkit.fluxcd.io
    version: v2
    kind: HelmRelease
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux HelmRelease resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        revision: [ status, history, "0", chartVersion ]
        chart_name: [ status, history, "0", chartName ]
        chart_app_version: [ status, history, "0", appVersion ]
        chart_ref_name: [ spec, chartRef, name ]
        chart_source_name: [ spec, chart, spec, sourceRef, name ]
- groupVersionKind:
    group: source.toolkit.fluxcd.io
    version: v1
    kind: GitRepository
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux GitRepository resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        revision: [ status, artifact, revision ]
        url: [ spec, url ]
- groupVersionKind:
    group: source.toolkit.fluxcd.io
    version: v1
    kind: Bucket
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux Bucket resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        revision: [ status, artifact, revision ]
        endpoint: [ spec, endpoint ]
        bucket_name: [ spec, bucketName ]
- groupVersionKind:
    group: source.toolkit.fluxcd.io
    version: v1
    kind: HelmRepository
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux HelmRepository resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        revision: [ status, artifact, revision ]
        url: [ spec, url ]
- groupVersionKind:
    group: source.toolkit.fluxcd.io
    version: v1
    kind: HelmChart
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux HelmChart resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        revision: [ status, artifact, revision ]
        chart_name: [ spec, chart ]
        chart_version: [ spec, version ]
- groupVersionKind:
    group: source.toolkit.fluxcd.io
    version: v1
    kind: OCIRepository
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux OCIRepository resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        revision: [ status, artifact, revision ]
        url: [ spec, url ]
- groupVersionKind:
    group: notification.toolkit.fluxcd.io
    version: v1beta3
    kind: Alert
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux Alert resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        suspended: [ spec, suspend ]
- groupVersionKind:
    group: notification.toolkit.fluxcd.io
    version: v1beta3
    kind: Provider
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux Provider resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        suspended: [ spec, suspend ]
- groupVersionKind:
    group: notification.toolkit.fluxcd.io
    version: v1
    kind: Receiver
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux Receiver resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        webhook_path: [ status, webhookPath ]
- groupVersionKind:
    group: image.toolkit.fluxcd.io
    version: v1
    kind: ImageRepository
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux ImageRepository resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        image: [ spec, image ]
- groupVersionKind:
    group: image.toolkit.fluxcd.io
    version: v1
    kind: ImagePolicy
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux ImagePolicy resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        source_name: [ spec, imageRepositoryRef, name ]
- groupVersionKind:
    group: image.toolkit.fluxcd.io
    version: v1
    kind: ImageUpdateAutomation
  metricNamePrefix: gotk
  metrics:
    - name: "resource_info"
      help: "The current state of a Flux ImageUpdateAutomation resource."
      each:
        type: Info
        info:
          labelsFromPath:
            name: [ metadata, name ]
      labelsFromPath:
        exported_namespace: [ metadata, namespace ]
        ready: [ status, conditions, "[type=Ready]", status ]
        suspended: [ spec, suspend ]
        source_name: [ spec, sourceRef, name ]
{{- end }}

{{/* values */}}
{{- define "monitoring.kubePrometheusStack.defaultValues" }}
{{- $me := .Values.components.monitoring.kubePrometheusStack }}
{{- $falco := .Values.components.security.falco }}
grafana:
  revisionHistoryLimit: {{ .Values.general.revisionHistoryLimit }}
  adminPassword: {{ .Values.general.grafanaAdminPassword | required "general.grafanaAdminPassword is mandatory" | quote }}
  grafana.ini:
    # server:
    # root_url is needed for oauth callback, not used yet. TODO: ingress nginx or cilium gateway if both are enabled
    #   root_url: "https://grafana.{{ (((.general).dnsWildcardSuffixes).ingress).nginx }}"
    database:
      # Workaround for database is locked error:  https://github.com/grafana/grafana/issues/65115
      wal: true
    #log:
    #  level: debug
    #log.console:
    #  level: debug
    #dataproxy:
    #  logging: true
  # TODO: re-enable only on mono-zone or multi-zone with regional or bi-zone storage
  persistence:
    enabled: false
    storageClassName: {{ include "common.storage.rwo" . }}
    size: 1Gi
  podAnnotations:
    cluster-autoscaler.kubernetes.io/safe-to-evict-local-volumes: search,sc-dashboard-volume,sc-datasources-volume
  deploymentStrategy:
    # Needed with ReadWriteOnce
    type: Recreate
  additionalDataSources:
    {{- if include "common.used" .Values.components.monitoring.loki }}
    - name: Loki
      type: loki
      access: proxy
      url: {{ template "monitoring.loki.readEndpoint" . }}
    {{- end }}
    - name: alertmanager
      type: alertmanager
      access: proxy
      url: http://{{ "{{" }} template "kube-prometheus-stack.fullname" . }}-alertmanager:9093
      jsonData:
        implementation: prometheus
    {{- if include "common.used" .Values.components.monitoring.tempo }}
    - name: tempo
      type: tempo
      access: proxy
      url: {{ template "monitoring.tempo.queryEndpoint" . }}
      jsonData:
        # https://grafana.com/docs/grafana/latest/datasources/tempo/configure-tempo-data-source/#provision-the-data-source
        serviceMap:
          datasourceUid: 'prometheus'
        nodeGraph:
          enabled: true
        tracesToLogsV2:
          datasourceUid: 'loki'
        tracesToMetrics:
          datasourceUid: 'prometheus'
    {{- end }}
    {{- if include "common.used" .Values.components.monitoring.thanos }}
    - name: thanos
      type: prometheus
      access: proxy
      url: {{ template "monitoring.thanos.endpoint" . }}
    {{- end }}
  {{- if include "common.used" .Values.components.ingress.nginxIngressController }}
  ingress:
    enabled: true
    ingressClassName: nginx
    hosts:
      - grafana.{{ .Values.general.dnsWildcardSuffixes.ingress.nginx }}
    annotations:
      cert-manager.io/cluster-issuer: letsencrypt-production
    tls:
    - secretName: grafana-general-tls
      hosts:
        - grafana.{{ .Values.general.dnsWildcardSuffixes.ingress.nginx }}
  {{- end }}
  {{- if .Values.features.gatewayAPI.enabled }}
  {{- /* TODO: add variables */}}
  route:
    main:
      enabled: true
      hostnames:
        - grafana.{{ .Values.general.dnsWildcardSuffixes.gateway.cilium }}
      parentRefs:
      - group: gateway.networking.k8s.io
        kind: Gateway
        name: scaleway-gateway
        namespace: kube-system
        sectionName: https-prometheus
    redirect:
      enabled: true
      hostnames:
        - grafana.{{ .Values.general.dnsWildcardSuffixes.gateway.cilium }}
      httpsRedirect: true
      parentRefs:
      - group: gateway.networking.k8s.io
        kind: Gateway
        name: scaleway-gateway
        namespace: kube-system
        sectionName: http
  {{- end }}
  dashboardProviders:
    dashboardproviders.yaml:
      apiVersion: 1
      providers:
      - name: 'default'
        orgId: 1
        folder: ''
        type: file
        disableDeletion: true
        editable: false
        options:
          path: /var/lib/grafana/dashboards/default
      - name: fluxcd
        orgId: 1
        folder: 'FluxCD'
        type: file
        disableDeletion: true
        editable: false
        options:
          path: /var/lib/grafana/dashboards/fluxcd
      {{- if include "common.used" .Values.components.cni.cilium }}
      - name: 'Cilium'
        orgId: 1
        folder: 'Cilium'
        type: file
        disableDeletion: true
        editable: false
        options:
          path: /var/lib/grafana/dashboards/cilium
      {{- end }}
      {{- if include "common.used" .Values.components.database.cnpg }}
      - name: 'CNPG'
        orgId: 1
        folder: 'CNPG'
        type: file
        disableDeletion: true
        editable: false
        options:
          path: /var/lib/grafana/dashboards/cnpg
      {{- end }}
      {{- if include "common.used" .Values.components.monitoring.postgresqlExporter }}
      - name: 'PostgreSQL'
        orgId: 1
        folder: 'PostgreSQL'
        type: file
        disableDeletion: true
        editable: false
        options:
          path: /var/lib/grafana/dashboards/postgresql
      {{- end }}
      {{- if include "common.used" .Values.components.monitoring.x509CertificateExporter }}
      - name: 'x509-certificate-exporter'
        orgId: 1
        folder: 'X509 certificate exporter'
        type: file
        disableDeletion: true
        editable: false
        options:
          path: /var/lib/grafana/dashboards/x509-certificate-exporter
      {{- end }}
      {{- if include "common.used" .Values.components.security.falco }}
      - name: 'falco'
        orgId: 1
        folder: 'Falco'
        type: file
        disableDeletion: true
        editable: false
        options:
          path: /var/lib/grafana/dashboards/falco
      {{- end }}
      {{- if include "common.used" .Values.components.storage.rook }}
      - name: 'ceph'
        orgId: 1
        folder: 'Ceph'
        type: file
        disableDeletion: true
        editable: false
        options:
          path: /var/lib/grafana/dashboards/ceph
      {{- end }}
      {{- if include "common.used" .Values.components.security.trivy }}
      - name: 'trivy'
        orgId: 1
        folder: 'Trivy'
        type: file
        disableDeletion: true
        editable: false
        options:
          path: /var/lib/grafana/dashboards/trivy
      {{- end }}
  dashboards:
    fluxcd:
      cluster:
        url: https://raw.githubusercontent.com/fluxcd/flux2-monitoring-example/refs/heads/main/monitoring/configs/dashboards/cluster.json
        datasource: Prometheus
      control-plane:
        url: https://raw.githubusercontent.com/fluxcd/flux2-monitoring-example/refs/heads/main/monitoring/configs/dashboards/control-plane.json
        datasource: Prometheus
      {{- if include "common.used" .Values.components.monitoring.loki }}
      logs:
        url: https://raw.githubusercontent.com/fluxcd/flux2-monitoring-example/refs/heads/main/monitoring/configs/dashboards/logs.json
        datasource: Loki
      {{- end }}
    {{- if include "common.used" .Values.components.cni.cilium }}
    cilium:
      {{- $cilium := .Values.components.cni.cilium }}
      {{- if not ((($cilium).values).dashboards).enabled }}
      cilium-agent:
        url: https://raw.githubusercontent.com/cilium/cilium/refs/heads/main/install/kubernetes/cilium/files/cilium-agent/dashboards/cilium-dashboard.json
        datasource: Prometheus
      {{- end }}
      {{- if not (((($cilium).values).operator).dashboards).enabled }}
      cilium-operator:
        url: https://raw.githubusercontent.com/cilium/cilium/refs/heads/main/install/kubernetes/cilium/files/cilium-operator/dashboards/cilium-operator-dashboard.json
        datasource: Prometheus
      {{- end }}
    {{- end }}
    {{- if include "common.used" .Values.components.database.cnpg }}
    cnpg:
      cloudnativepg:
        url: https://raw.githubusercontent.com/cloudnative-pg/grafana-dashboards/refs/heads/main/charts/cluster/grafana-dashboard.json
        datasource: Prometheus
    {{- end }}
{{- if include "common.used" .Values.components.monitoring.postgresqlExporter }}
    postgresql:
      postgresql-table-stats:
        url: https://raw.githubusercontent.com/jfcoz/grafana-config/refs/heads/main/dashboards/postgresql_table_stats.json
        datasource:
        - name: DS_PROMETHEUS
          value: Prometheus
      postgresql-database-with-kps:
        gnetId: 13115
        revision: 1
        datasource: Prometheus
    {{- end }}
    {{- if include "common.used" .Values.components.security.falco }}
    falco:
      falco-dashboard:
        url: https://raw.githubusercontent.com/falcosecurity/charts/refs/heads/master/charts/falco/dashboards/falco-dashboard.json
        datasource: Prometheus
    {{- end }}
    {{- if include "common.used" .Values.components.storage.rook }}
    ceph:
      ceph-application-overview:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/ceph-application-overview.json
        datasource: Prometheus
      ceph-cluster-advanced:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/ceph-cluster-advanced.json
        datasource: Prometheus
      ceph-cluster:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/ceph-cluster.json
        datasource: Prometheus
      host-details:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/host-details.json
        datasource: Prometheus
      hosts-overview:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/hosts-overview.json
        datasource: Prometheus
      osd-device-details:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/osd-device-details.json
        datasource: Prometheus
      osds-overview:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/osds-overview.json
        datasource: Prometheus
      pool-detail:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/pool-detail.json
        datasource: Prometheus
      pool-overview:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/pool-overview.json
        datasource: Prometheus
      radosgw-detail:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/radosgw-detail.json
        datasource: Prometheus
      radosgw-overview:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/radosgw-overview.json
        datasource: Prometheus
      radosgw-sync-overview:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/radosgw-sync-overview.json
        datasource: Prometheus
      rbd-details:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/rbd-details.json
        datasource: Prometheus
      rbd-overview:
        url: https://raw.githubusercontent.com/ceph/ceph/main/monitoring/ceph-mixin/dashboards_out/rbd-overview.json
        datasource: Prometheus
    {{- end }}
    {{- if include "common.used" .Values.components.monitoring.x509CertificateExporter }}
    x509-certificate-exporter:
      x509-certificate-exporter:
        url: https://raw.githubusercontent.com/enix/x509-certificate-exporter/refs/heads/main/chart/grafana-dashboards/x509-certificate-exporter.json
        datasource: Prometheus
    {{- end }}
    {{- if include "common.used" .Values.components.security.trivy }}
    trivy:
      trivy-image-scan:
        url: https://raw.githubusercontent.com/jfcoz/grafana-config/main/dashboards/trivy_image_scan.json
        datasource: Prometheus
    {{- end }}
    default:
      # TODO subfolders
      ethtool:
        url: https://raw.githubusercontent.com/jfcoz/grafana-config/main/dashboards/ethtool.json
        datasource: Prometheus
      varnish-kube-httpcache:
        url: https://raw.githubusercontent.com/jfcoz/grafana-config/main/dashboards/varnish_kube_httpcache.json
        datasource: Prometheus
      kubernetes-compute-resources-cluster-capacity:
        url: https://raw.githubusercontent.com/jfcoz/grafana-config/main/dashboards/kubernetes_compute_resources_cluster_capacity.json
        datasource: Prometheus
      {{- if include "common.used" .Values.components.security.kyverno }}
      kyverno:
        url: https://raw.githubusercontent.com/kyverno/kyverno/main/charts/kyverno/charts/grafana/dashboard/kyverno-dashboard.json
        datasource: Prometheus
      {{- end }}
      blackbox-exporter:
        gnetId: 7587
        revision: 3
        datasource: Prometheus
      node-exporter-full:
        gnetId: 1860
        revision: 29
        datasource: Prometheus
      {{- if include "common.used" .Values.components.backup.velero }}
      kubernetes-velero:
        gnetId: 11055
        revision: 2
        datasource: Prometheus
      {{- end }}
      nginx-ingress:
        url: https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/grafana/dashboards/nginx.json
      {{- if include "common.used" .Values.components.audit.popeye }}
      popeye:
        #WIP
        #url: https://raw.githubusercontent.com/derailed/popeye/master/grafana/PopDash.json
        url: https://raw.githubusercontent.com/jfcoz/popeye/grafana-dashboard/grafana/popeye-dashboard.json
        datasource:
        - name: DS_PROMETHEUS
          value: Prometheus
      {{- end }}
  plugins:
    - grafana-piechart-panel
  resources:
    requests:
      memory: 150Mi
  sidecar:
    resources:
      requests:
        memory: 80Mi
prometheus:
  thanosService:
    enabled: {{ include "common.used" .Values.components.monitoring.thanos }}
  thanosServiceMonitor:
    enabled: true
  prometheusSpec:
    enableFeatures:
    # needed by https://github.com/jfcoz/grafana-config/blob/main/dashboards/kubernetes_compute_resources_cluster_capacity.json
    - promql-binop-fill-modifiers
    maximumStartupDurationSeconds: 900
    enableRemoteWriteReceiver: true
    serviceMonitorSelectorNilUsesHelmValues: false
    podMonitorSelectorNilUsesHelmValues: false
    probeSelectorNilUsesHelmValues: false
    ruleSelectorNilUsesHelmValues: false
    externalLabels:
      cluster: {{ .Values.general.clusterName | default "Required general.clusterName" }}
    replicas: {{ if .Values.multiZone }}2{{else}}1{{ end }}
    resources:
      requests:
        cpu: 800m
        memory: 3Gi
      limits:
        memory: 3Gi
    {{- if $me.excludeFromBackup }}
    podMetadata:
      annotations:
        cluster-autoscaler.kubernetes.io/safe-to-evict-local-volumes: "config-out"
      labels:
        # for FileSystemBackup
        velero.io/exclude-from-backup: "true"
    {{- end }}
    storageSpec:
      volumeClaimTemplate:
        {{- if $me.excludeFromBackup }}
        metadata:
          labels:
            # for CSI Snapshot
            velero.io/exclude-from-backup: "true"
        {{- end }}
        spec:
          storageClassName: {{ include "common.storage.rwo" . }}
          accessModes: ["ReadWriteOnce"]
          resources:
            requests:
              storage: 20Gi
    topologySpreadConstraints:
    - maxSkew: 1
      topologyKey: topology.kubernetes.io/zone
      whenUnsatisfiable: DoNotSchedule
      labelSelector:
        matchLabels:
          app: prometheus
    {{- if include "common.used" .Values.components.monitoring.thanos }}
    thanos:
      # https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#monitoring.coreos.com/v1.ThanosSpec
      objectStorageConfig:
        secret:
          type: S3
          config:
            bucket: thanos-bucket
            bucket_lookup_type: path
            endpoint: rook-ceph-rgw-ceph-objectstore.rook-ceph.svc
            region: rook
            access_key: '{{ "{{" }} (((lookup "v1" "Secret" "{{ .Values.components.monitoring.thanos.namespace }}" "thanos-bucket").data).AWS_ACCESS_KEY_ID) | default "bucket secret is not yet available" | b64dec }}'
            secret_key: '{{ "{{" }} (((lookup "v1" "Secret" "{{ .Values.components.monitoring.thanos.namespace }}" "thanos-bucket").data).AWS_SECRET_ACCESS_KEY) | default "bucket secret is not yet available" | b64dec }}'
            insecure: true
    {{- end }}

prometheus-node-exporter:
  revisionHistoryLimit: {{ .Values.general.revisionHistoryLimit }}
  resources:
    requests:
      memory: 25M
      cpu: 20m
  updateStrategy:
    rollingUpdate:
      maxUnavailable: 30%
  extraArgs:
    - --collector.ethtool
    - --collector.ethtool.device-exclude="^(brq|tap|veth|vxlan|virbr|usb).*$"

prometheusOperator:
  revisionHistoryLimit: {{ .Values.general.revisionHistoryLimit }}
  resources:
    limits:
      cpu: 1000m
      memory: 400Mi
    requests:
      cpu: 0m
      memory: 40Mi
  prometheusConfigReloader:
    resources:
      limits:
        cpu: 500m
        memory: 50Mi
      requests:
        cpu: 1m
        memory: 30Mi
alertmanager:
  alertmanagerSpec:
    replicas: 2
    topologySpreadConstraints:
    - maxSkew: 1
      topologyKey: topology.kubernetes.io/zone
      whenUnsatisfiable: DoNotSchedule
      labelSelector:
        matchLabels:
          app: alertmanager
    resources:
      requests:
        memory: 80M
        cpu: 20m
    logLevel: debug
    storage:
      volumeClaimTemplate:
        spec:
          storageClassName: {{ include "common.storage.rwo" . }}
          accessModes: ["ReadWriteOnce"]
          resources:
            requests:
              storage: 2Gi
  {{- if not (($me.values).alertmanager).config }}
  config:
    {{- with ($me.config).timeIntervals }}
    time_intervals: {{ toYaml . | nindent 6 }}
    {{- end }}
    inhibit_rules:
    - equal:
      - namespace
      - alertname
      source_matchers:
      - "severity = critical"
      target_matchers:
      - "severity =~ warning|info"
    - equal:
      - namespace
      - alertname
      source_matchers:
      - "severity = warning"
      target_matchers:
      - "severity = info"
    - equal:
      - namespace
      source_matchers:
      - "alertname = InfoInhibitor"
      target_matchers:
      - "severity = info"

    {{- $muteTimeIntervals := ($me.config).muteTimeIntervals }}
    route:
      group_by:
      - namespace
      - pod
      # default receiver
      receiver: 'null'
      group_wait: 30s
      group_interval: 5m
      repeat_interval: 10m

      routes:
      - matchers:
        - alertname = "InfoInhibitor"
        receiver: 'null'

      - matchers:
        - alertname = "Watchdog"
        receiver: watchdog
        group_interval: 1m
        repeat_interval: 2m

      {{- if include "common.used" .Values.components.security.falco }}
      #Matcher falco
      # Falco priority list : emergency|alert|critical|error|warning|notice|informational|debug
      #docs :https://github.com/falcosecurity/falcosidekick/blob/master/docs/outputs/alertmanager.md
      - matchers:
          - source = "falco"
        routes:
          {{- with (($falco.config).alerts).critical }}
          - matchers:
              - priority = "Critical"
            routes:
              - receiver: {{ . }}
                {{- with $muteTimeIntervals }}
                mute_time_intervals: {{ toJson . }}
                {{- end }}
          {{- end }}

          {{- with (($falco.config).alerts).emergency }}
          - matchers:
              - priority = "Emergency"
            routes:
              - receiver: {{ . }}
                {{- with $muteTimeIntervals }}
                mute_time_intervals: {{ toJson . }}
                {{- end }}
          {{- end }}

          {{- with (($falco.config).alerts).others }}
          - routes:
              - receiver: {{ . }}
                {{- with $muteTimeIntervals }}
                mute_time_intervals: {{ toJson . }}
                {{- end }}
          {{- end }}
      {{- end }}

      - matchers:
          - severity="critical"

        routes:
          {{- with (($me.config).customRoutes).severityCritical }}
          {{ toYaml . | nindent 10 }}
          {{- end }}

          - receiver: critical_wakeup_oncall
            {{- with $muteTimeIntervals }}
            mute_time_intervals: {{ toJson . }}
            {{- end }}
            #active_time_intervals:
            #  - "${cluster_default_servicelevel}"

      - matchers:
          - severity="critical_tomorrow"
        routes:
          {{- with (($me.config).customRoutes).severityCriticalTomorrow }}
          {{ toYaml . | nindent 10 }}
          {{- end }}

          - receiver: critical_tomorrow_oncall
            {{- with $muteTimeIntervals }}
            mute_time_intervals: {{ toJson . }}
            {{- end }}
            #active_time_intervals:
            #  - "7h_5d"

      - matchers:
          - severity="warning"
        routes:
          # if alerts have duplicates thresholds, send first threshold alerts to day only oncall
          - routes:
              - receiver: critical_tomorrow_oncall
                {{- with $muteTimeIntervals }}
                mute_time_intervals: {{ toJson . }}
                {{- end }}
            matchers:
            - alertname =~ "KubePersistentVolumeFillingUp|KubePersistentVolumeInodesFillingUp|CertificateRenewal|CertificateExpiration"

          {{- with (($me.config).customRoutes).severityWarning }}
          {{ toYaml . | nindent 10 }}
          {{- end }}

          - routes:
            {{- if (($me.config).alerts).warning_oncall }}
            - receiver: warning_oncall
              {{- with $muteTimeIntervals }}
              mute_time_intervals: {{ toJson . }}
              {{- end }}
            {{- end }}

            - receiver: 'null'

      - matchers:
          - severity="info"
        routes:
            {{- if (($me.config).alerts).info_slack }}
            - receiver: info_slack
              {{- with $muteTimeIntervals }}
              mute_time_intervals: {{ toJson . }}
              {{- end }}
            {{- end }}

            - receiver: 'null'

    receivers:
      - name: 'null'

      {{- with (($me.config).alerts).watchdog }}
      - name: watchdog
        webhook_configs:
          - url: {{ . }}
      {{- end }}

      {{- with (($me.config).alerts).critical_wakeup_oncall }}
      - name: critical_wakeup_oncall
        webhook_configs:
          - url: {{ . }}
      {{- end }}

      {{- with (($me.config).alerts).critical_tomorrow_oncall }}
      - name: critical_tomorrow_oncall
        webhook_configs:
          - url: {{ . }}
      {{- end }}

      {{- with (($me.config).alerts).warning_oncall }}
      - name: warning_oncall
        webhook_configs:
          - url: {{ . }}
      {{- end }}

      {{- with (($me.config).alerts).info_slack }}
      - name: info_slack
        slack_configs:
          - api_url: {{ . }}
            send_resolved: true
      {{- end }}

      {{- with (($me.config).alerts).falco_slack }}
      - name: falco_slack
        slack_configs:
          - api_url: {{ . }}
            send_resolved: true
      {{- end }}
  {{- end }}

kubeControllerManager:
  enabled: false

kube-state-metrics:
  revisionHistoryLimit: {{ .Values.general.revisionHistoryLimit }}
  metricLabelsAllowlist:
    - nodes=[topology.kubernetes.io/region,topology.kubernetes.io/zone]
  resources:
    requests:
      memory: 200Mi
      cpu: 30m
    limits:
      memory: 300Mi
  rbac:
    extraRules:
      {{- include "monitoring.kubePrometheusStack.kubeStateMetrics.Flux.rbac" . | nindent 6 }}
  customResourceState:
    enabled: true
    config:
      spec:
        resources:
          {{- include "monitoring.kubePrometheusStack.kubeStateMetrics.Flux.customResourceState" . | nindent 10 }}

defaultRules:
  rules:
    # TODO: kubernetesDistribution condition
    kubeProxy: false
    kubeSchedulerAlerting: false
    kubeSchedulerRecording: false

# custom Rules to override "for" and "severity" in defaultRules
customRules:
  # TODO: cluster-autoscaler condition
  # unneeded when cluster-autoscaler is used
  KubeMemoryOvercommit:
    severity: info
  KubeCPUOvercommit:
    severity: info
  PrometheusRuleFailures:
    severity: info

additionalPrometheusRulesMap: 
  rule-name:
    groups:
      # From https://fluxcd.io/docs/guides/monitoring/#metrics
      - name: Flux
        rules:
          #- alert: ReconciliationFailure
          #  expr: sum by(kind,name) (gotk_reconcile_condition{status="False",type="Ready"}) > 0
          #  for: 10m
          #  labels:
          #    severity: critical
          #  annotations:
          #    summary: '{{ "{{" }} $labels.kind }} {{ "{{" }} $labels.name }} reconciliation has been failing for more than ten minutes.'

          # From https://raw.githubusercontent.com/cozystack/cozystack/cad9cdedf5be97904e778629ccaafb590c9d7d4e/packages/system/monitoring/alerts/flux.yaml

          - alert: HelmReleaseNotReady
            expr: gotk_resource_info{customresource_kind="HelmRelease", ready!="True"} > 0
            for: 30m
            labels:
              severity: critical_tomorrow
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "HelmRelease {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is not ready"
              description: "HelmRelease {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is in an unready state for more than 15 minutes."
          - alert: GitRepositorySyncFailed
            expr: gotk_resource_info{customresource_kind="GitRepository", ready!="True"} > 0
            for: 5m
            labels:
              severity: warning
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "GitRepository {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} sync failed"
              description: "GitRepository {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} has not been successfully synced for more than 15 minutes."
          - alert: KustomizationNotApplied
            expr: gotk_resource_info{customresource_kind="Kustomization", ready!="True"} > 0
            for: 15m
            labels:
              severity: critical_tomorrow
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "Kustomization {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is not applied"
              description: "Kustomization {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is not successfully applied for more than 15 minutes."
          - alert: ImageRepositorySyncFailed
            expr: gotk_resource_info{customresource_kind="ImageRepository", ready!="True"} > 0
            for: 5m
            labels:
              severity: warning
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "ImageRepository {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} sync failed"
              description: "ImageRepository {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} has not been successfully synced for more than 15 minutes."
          - alert: HelmChartFailed
            expr: gotk_resource_info{customresource_kind="HelmChart", ready!="True"} > 0
            for: 5m
            labels:
              severity: warning
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "HelmChart {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} has failed"
              description: "HelmChart {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is not ready for more than 15 minutes."
          - alert: HelmReleaseSuspended
            expr: gotk_resource_info{customresource_kind="HelmRelease", suspended="true"} > 0
            for: 5m
            labels:
              severity: warning
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "HelmRelease {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is suspended"
              description: "HelmRelease {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} has been suspended."
          - alert: GitRepositorySuspended
            expr: gotk_resource_info{customresource_kind="GitRepository", suspended="true"} > 0
            for: 5m
            labels:
              severity: warning
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "GitRepository {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is suspended"
              description: "GitRepository {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} has been suspended."
          - alert: KustomizationSuspended
            expr: gotk_resource_info{customresource_kind="Kustomization", suspended="true"} > 0
            for: 5m
            labels:
              severity: warning
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "Kustomization {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is suspended"
              description: "Kustomization {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} has been suspended."
          - alert: ImageRepositorySuspended
            expr: gotk_resource_info{customresource_kind="ImageRepository", suspended="true"} > 0
            for: 5m
            labels:
              severity: warning
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "ImageRepository {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is suspended"
              description: "ImageRepository {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} has been suspended."
          - alert: HelmChartSuspended
            expr: gotk_resource_info{customresource_kind="HelmChart", suspended="true"} > 0
            for: 5m
            labels:
              severity: warning
              service: fluxcd
              exported_instance: '{{ "{{" }} $labels.exported_namespace }}/{{ "{{" }} $labels.name }}'
            annotations:
              summary: "HelmChart {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} is suspended"
              description: "HelmChart {{ "{{" }} $labels.name }} in namespace {{ "{{" }} $labels.exported_namespace }} has been suspended."
      {{- if include "common.used" .Values.components.security.trivy }}
      - name: Trivy
        rules:
          - alert: ImageScanJobBlocked
            expr: sum by(job_name) (kube_job_complete{namespace="infra-trivy"})
            for: 5m
            labels:
              severity: critical
            annotations:
              summary: '{{ "{{" }} $labels.job_name }} image scan job is finished but not removed after more than five minutes.'
      {{- end }}
      {{- if include "common.used" .Values.components.database.cnpg }}
      # Cluster-wide alerts for every CNPG Cluster, including those deployed without the
      # cloudnative-pg/cluster chart (which ships its own rules but none about backups).
      # The job label is "<namespace>/<cluster>" (PodMonitor created by the operator).
      # barman-cloud plugin backups expose barman_cloud_cloudnative_pg_io_* (cnpg_collector_* stays at 0),
      # in-tree barmanObjectStore backups expose cnpg_collector_* : take the max of both.
      - name: CNPG
        rules:
          # instances down, or cluster metrics vanished less than one day ago
          - alert: CNPGClusterOffline
            expr: |-
              (max by (namespace, job) (cnpg_collector_up) == 0)
              or
              (max by (namespace, job) (max_over_time(cnpg_collector_up[1d])) unless max by (namespace, job) (cnpg_collector_up))
            for: 5m
            labels:
              severity: critical
            annotations:
              summary: 'CNPG cluster {{ "{{" }} $labels.job }} is offline'
              description: 'No instance of CNPG cluster {{ "{{" }} $labels.job }} is up.'
          - alert: CNPGReplicationLag
            expr: max by (namespace, job, pod) (cnpg_pg_replication_lag) > 300
            for: 10m
            labels:
              severity: warning
            annotations:
              summary: 'CNPG replica {{ "{{" }} $labels.pod }} is lagging'
              description: 'Replica {{ "{{" }} $labels.pod }} of CNPG cluster {{ "{{" }} $labels.job }} is more than 5 minutes behind the primary.'
          # only the primary exposes a non-zero timestamp, hence the max
          - alert: CNPGBackupTooOld
            expr: |-
              (time() - max by (namespace, job) ({__name__=~"cnpg_collector_last_available_backup_timestamp|barman_cloud_cloudnative_pg_io_last_available_backup_timestamp"}) > 26 * 3600)
              and
              max by (namespace, job) ({__name__=~"cnpg_collector_last_available_backup_timestamp|barman_cloud_cloudnative_pg_io_last_available_backup_timestamp"}) > 0
            for: 30m
            labels:
              severity: critical_tomorrow
            annotations:
              summary: 'Last backup of CNPG cluster {{ "{{" }} $labels.job }} is too old'
              description: 'No successful backup of CNPG cluster {{ "{{" }} $labels.job }} for more than 26 hours.'
          - alert: CNPGBackupFailed
            expr: |-
              max by (namespace, job) ({__name__=~"cnpg_collector_last_failed_backup_timestamp|barman_cloud_cloudnative_pg_io_last_failed_backup_timestamp"})
              >
              max by (namespace, job) ({__name__=~"cnpg_collector_last_available_backup_timestamp|barman_cloud_cloudnative_pg_io_last_available_backup_timestamp"})
            for: 5m
            labels:
              severity: critical_tomorrow
            annotations:
              summary: 'Last backup of CNPG cluster {{ "{{" }} $labels.job }} failed'
              description: 'The last backup of CNPG cluster {{ "{{" }} $labels.job }} failed after the last successful one.'
          - alert: CNPGNoBackup
            expr: max by (namespace, job) ({__name__=~"cnpg_collector_last_available_backup_timestamp|barman_cloud_cloudnative_pg_io_last_available_backup_timestamp"}) == 0
            for: 1d
            labels:
              severity: critical_tomorrow
            annotations:
              summary: 'CNPG cluster {{ "{{" }} $labels.job }} has no backup'
              description: 'CNPG cluster {{ "{{" }} $labels.job }} never had a successful backup (backup not configured?).'
          # a threshold on time since last archived WAL gives false positives on low-write databases:
          # alert when the last failure is more recent than the last success
          - alert: CNPGWALArchivingFailing
            expr: max by (namespace, job, pod) (cnpg_pg_stat_archiver_last_failed_time) > max by (namespace, job, pod) (cnpg_pg_stat_archiver_last_archived_time)
            for: 10m
            labels:
              severity: critical
            annotations:
              summary: 'WAL archiving of CNPG cluster {{ "{{" }} $labels.job }} is failing'
              description: 'Continuous WAL archiving of {{ "{{" }} $labels.pod }} is failing: point-in-time recovery is no longer guaranteed.'
      {{- end }}
      - name: Nodes
        rules:
          - record: node:load1_per_cpu_ratio
            expr: |-
              avg by(node) (
                  avg by(internal_ip) (
                      label_replace(
                          avg by(instance) (instance:node_load1_per_cpu:ratio),
                          "internal_ip",
                          "$1",
                          "instance",
                          "([^:]+):.*"
                      )
                  )
                  * on(internal_ip) group_right
                  kube_node_info
              )

          - alert: NodeLoadHigh5m
            expr: |-
              avg by(node) (
                  node:load1_per_cpu_ratio
              ) > 16
            for: 5m
            labels:
              severity: warning
            annotations:
              summary: 'Load per core > 16 for 5m on {{ "{{" }} $labels.node }}'
              description: "The load average on node {{ "{{" }} $labels.node }} is too high since too long"
          - alert: NodeLoadHigh15m
            expr: |-
              avg by(node) (
                  node:load1_per_cpu_ratio
              ) > 8
            for: 15m
            labels:
              severity: warning
            annotations:
              summary: 'Load per core > 8 for 15m on {{ "{{" }} $labels.node }}'
              description: "The load average on node {{ "{{" }} $labels.node }} is too high since too long"
          - alert: NodeLoadHigh30m
            expr: |-
              avg by(node) (
                  node:load1_per_cpu_ratio
              ) > 4
            for: 30m
            labels:
              severity: warning
            annotations:
              summary: 'Load per core > 4 for 30m on {{ "{{" }} $labels.node }}'
              description: "The load average on node {{ "{{" }} $labels.node }} is too high since too long"
          - alert: NodeLoadHigh120m
            expr: |-
              avg by(node) (
                  node:load1_per_cpu_ratio
              ) > 1
            for: 120m
            labels:
              severity: warning
            annotations:
              summary: 'Load per core > 1 for 120m on {{ "{{" }} $labels.node }}'
              description: "The load average on node {{ "{{" }} $labels.node }} is too high since too long"
          - alert: NodeMemoryHigh
            expr: |-
              avg by(node) (
                  avg by(internal_ip) (
                      label_replace(
                          avg by(instance) (
                              (node_memory_MemFree_bytes + node_memory_Cached_bytes) / node_memory_MemTotal_bytes
                          ),
                          "internal_ip",
                          "$1",
                          "instance",
                          "([^:]+):.*"
                      )
                  )
                  * on(internal_ip) group_right
                  kube_node_info
              )
              < 0.1
            for: 3m
            labels:
              severity: warning
            annotations:
              summary: 'Memory high on {{ "{{" }} $labels.node }}'
              description: "The memory usage on node {{ "{{" }} $labels.node }} is too high. Free+cache is less than 10%"
          - alert: NodeReboot
            # uptime < 1h sur un objet Node existant depuis plus d'1h : vrai redemarrage.
            # Les noeuds neufs (autoscaler, upgrade, auto-repair qui recree la VM) sont ignores.
            expr: |-
              (
                avg by(node) (
                    avg by(internal_ip) (
                        label_replace(
                            avg by(instance) (
                                (node_time_seconds{} - node_boot_time_seconds{})
                            ),
                            "internal_ip",
                            "$1",
                            "instance",
                            "([^:]+):.*"
                        )
                    )
                    * on(internal_ip) group_right
                    kube_node_info
                )
                < 3600
              )
              and on(node)
              (time() - kube_node_created) > 3600
            for: 3m
            labels:
              severity: warning
            annotations:
              summary: 'Node {{ "{{" }} $labels.node }} has rebooted'
              description: "Node uptime on {{ "{{" }} $labels.node }} is less than one hour. Investigate reboot reason"
          - alert: CpuTemperatureWarning
            expr: |-
              avg by(node) (
                  avg by(internal_ip) (
                      label_replace(
                          avg by(instance) (
                              (node_hwmon_temp_celsius{} / node_hwmon_temp_crit_celsius{})
                          ),
                          "internal_ip",
                          "$1",
                          "instance",
                          "([^:]+):.*"
                      )
                  )
                  * on(internal_ip) group_right
                  kube_node_info
              )
              > 0.8
            for: 3m
            labels:
              severity: info
            annotations:
              summary: 'Node CPU temperature warning on{{ "{{" }} $labels.node }}'
              description: "Node CPU temperature on {{ "{{" }} $labels.node }} is more than 80% of limit"
          - alert: CpuTemperatureCritical
            expr: |-
              avg by(node) (
                  avg by(internal_ip) (
                      label_replace(
                          avg by(instance) (
                              (node_hwmon_temp_celsius{} / node_hwmon_temp_crit_celsius{})
                          ),
                          "internal_ip",
                          "$1",
                          "instance",
                          "([^:]+):.*"
                      )
                  )
                  * on(internal_ip) group_right
                  kube_node_info
              )
              > 0.9
            for: 1m
            labels:
              severity: warning
            annotations:
              summary: 'Node CPU temperature warning on{{ "{{" }} $labels.node }}'
              description: "Node CPU temperature on {{ "{{" }} $labels.node }} is more than 90% of limit"
      - name: Upgrades
        rules:
          - alert: ApiserverRequestedDeprecatedApis
            # uniquement les API dont la suppression est planifiee (removed_release renseigne) :
            # certaines API depreciees sans suppression prevue sont appelees par le control plane
            # lui-meme (ex. Endpoints v1 par l'endpoint-controller depuis k8s 1.33) et ne sont pas corrigeables.
            expr: |-
              apiserver_requested_deprecated_apis{removed_release!=""} > 0
            for: 1m
            labels:
              severity: warning
            annotations:
              summary: 'ApiserverRequestedDeprecatedApis'
              description: 'Apiserver receive requests for deprecated API {{ "{{" }} $labels.group }}/{{ "{{" }} $labels.version }} {{ "{{" }} $labels.resource }}, removed in {{ "{{" }} $labels.removed_release }}. This must be corrected before upgrading to this release'
      - name: Applications
        rules:
          - alert: ContainerRestartsTooMuch
            expr: |-
              sum by(namespace,pod,container) (stdvar_over_time(kube_pod_container_status_restarts_total[10m])) > 1
            for: 15m
            labels:
              severity: warning
            annotations:
              summary: 'ContainerRestartsTooMuch'
              description: 'The container {{ "{{" }} $labels.container }} of pod {{ "{{" }} $labels.pod }} in namespace {{ "{{" }} $labels.namespace }} has restarted more than one time in the last hour, please analyse the cause'
          - alert: ContainerProbeIsFlapping
            expr: |-
              sum by(namespace, pod, container, probe_type) (stddev_over_time(prober_probe_total{result="failed",probe_type!="Startup"}[10m])) > 2
            for: 15m
            labels:
              severity: warning
            annotations:
              summary: 'ContainerProbeIsFlapping'
              description: 'The {{ "{{" }} $labels.probe_type}} of container {{ "{{" }} $labels.container }} of pod {{ "{{" }} $labels.pod }} in namespace {{ "{{" }} $labels.namespace }} is flapping, please check the application'
{{- end }}

{{/* merged values : default + user  */}}
{{- define "monitoring.kubePrometheusStack.mergedValues" }}
{{- $me := .Values.components.monitoring.kubePrometheusStack }}
{{- $defaultValues := include "monitoring.kubePrometheusStack.defaultValues" . | fromYaml }}
{{- $customValues := $me.values | default dict }}
{{- mergeOverwrite $defaultValues $customValues | toYaml }}
{{- end }}
