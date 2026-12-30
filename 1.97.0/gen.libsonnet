{
  autoscaling: {
    // Enable autoscaling
    //
    // Default: `false`
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    // Number of maximum replicas
    //
    // Default: `100`
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    // Number of minimum replicas
    //
    // Default: `1`
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    // CPU usage to target replica
    //
    // Default: `80`
    withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } },
  },
  deployment: {
    // Labels to add to the deployment
    withLabels(labels): { deployment+: { labels: labels } },
    // Labels to add to the deployment
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { deployment+: { labels+: labels } },
  },
  gateway: {
    // Configure the listener
    listener: {
      // TLS configuration
      tls: {
        // Transforms each element using the function f.
        mapCertificateRefs(f): { gateway+: { listener+: { tls+: { certificateRefs: std.map(f, super.certificateRefs) } } } },
        // See https://gateway-api.sigs.k8s.io/reference/spec/#secretobjectreference
        withCertificateRefs(certificateRefs): { gateway+: { listener+: { tls+: { certificateRefs: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } },
        // See https://gateway-api.sigs.k8s.io/reference/spec/#secretobjectreference
        //
        // **Note:** This function appends passed data to existing values
        withCertificateRefsMixin(certificateRefs): { gateway+: { listener+: { tls+: { certificateRefs+: if std.isArray(v=certificateRefs) then certificateRefs else [certificateRefs] } } } },
        // Enable TLS
        //
        // Default: `false`
        withEnabled(enabled): { gateway+: { listener+: { tls+: { enabled: enabled } } } },
      },
      // Define which Routes may be attached to this Listener
      withAllowedRoutes(allowedRoutes): { gateway+: { listener+: { allowedRoutes: allowedRoutes } } },
      // Define which Routes may be attached to this Listener
      //
      // **Note:** This function merges passed data with existing values
      withAllowedRoutesMixin(allowedRoutes): { gateway+: { listener+: { allowedRoutes+: allowedRoutes } } },
      // Listener network port. May depend on implementation (eg. Traefik)
      //
      // Default: `80`
      withPort(port): { gateway+: { listener+: { port: port } } },
      // TLS configuration
      withTls(tls): { gateway+: { listener+: { tls: tls } } },
      // TLS configuration
      //
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { gateway+: { listener+: { tls+: tls } } },
    },
    // Annotations to add to the Gateway
    withAnnotations(annotations): { gateway+: { annotations: annotations } },
    // Annotations to add to the Gateway
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { gateway+: { annotations+: annotations } },
    // Name of an existing Gateway Class. Mandatory non-empty field
    //
    // Default: `""`
    withClassName(className): { gateway+: { className: className } },
    // Create Gateway if gateway.enabled = true. Otherwise, httpRoute will need parentRefs to attach to an existing Gateway.
    //
    // Default: `false`
    withEnabled(enabled): { gateway+: { enabled: enabled } },
    // Labels to add to the Gateway
    withLabels(labels): { gateway+: { labels: labels } },
    // Labels to add to the Gateway
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { gateway+: { labels+: labels } },
    // Configure the listener
    withListener(listener): { gateway+: { listener: listener } },
    // Configure the listener
    //
    // **Note:** This function merges passed data with existing values
    withListenerMixin(listener): { gateway+: { listener+: listener } },
    // Name of the Gateway. Defaults to the chart's full name if empty
    //
    // Default: `""`
    withName(name): { gateway+: { name: name } },
  },
  httpRoute: {
    // Transforms each element using the function f.
    mapHostnames(f): { httpRoute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } },
    // Transforms each element using the function f.
    mapRules(f): { httpRoute+: { rules: std.map(f, super.rules) } },
    // Enable HttpRoute
    //
    // Default: `false`
    withEnabled(enabled): { httpRoute+: { enabled: enabled } },
    // Hostnames to match for this HTTPRoute
    withHostnames(hostnames): { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Hostnames to match for this HTTPRoute
    //
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Labels to add to the HTTPRoute
    withLabels(labels): { httpRoute+: { labels: labels } },
    // Labels to add to the HTTPRoute
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { httpRoute+: { labels+: labels } },
    // See https://gateway-api.sigs.k8s.io/reference/spec/#parentreference
    withParentRefs(parentRefs): { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // See https://gateway-api.sigs.k8s.io/reference/spec/#parentreference
    //
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // See https://gateway-api.sigs.k8s.io/reference/spec/#httprouterule
    withRules(rules): { httpRoute+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // See https://gateway-api.sigs.k8s.io/reference/spec/#httprouterule
    //
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { httpRoute+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  image: {
    // Docker pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Docker image registry
    //
    // Default: `"ollama/ollama"`
    withRepository(repository): { image+: { repository: repository } },
    // Docker image tag, overrides the image tag whose default is the chart appVersion.
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Helpers to construct a single item of `hosts`.
    hosts: {
      // Transforms each element using the function f.
      mapPaths(f): { paths: std.map(f, super.paths) },
      // Helpers to construct a single item of `paths`.
      paths: {
        // Default: `"/"`
        withPath(path): { path: path },
        // Default: `"Prefix"`
        withPathType(pathType): { pathType: pathType },
      },
      // Default: `"ollama.local"`
      withHost(host): { host: host },
      withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
    },
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    // Transforms each element using the function f.
    mapTls(f): { ingress+: { tls: std.map(f, super.tls) } },
    // Additional annotations for the Ingress resource.
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // Additional annotations for the Ingress resource.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // IngressClass that will be used to implement the Ingress (Kubernetes 1.18+)
    //
    // Default: `""`
    withClassName(className): { ingress+: { className: className } },
    // Enable ingress controller resource
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    // The tls configuration for hostnames to be covered with this ingress record.
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // The tls configuration for hostnames to be covered with this ingress record.
    //
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  knative: {
    modelBootstrap: {
      // Time to keep completed Knative model bootstrap Jobs before cleanup. Set to null to disable TTL-based cleanup.
      //
      // Default: `300`
      withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { knative+: { modelBootstrap+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } } },
    },
    // Knative service annotations
    withAnnotations(annotations): { knative+: { annotations: annotations } },
    // Knative service annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { knative+: { annotations+: annotations } },
    // Knative service container concurrency
    //
    // Default: `0`
    withContainerConcurrency(containerConcurrency): { knative+: { containerConcurrency: containerConcurrency } },
    // Enable Knative integration
    //
    // Default: `false`
    withEnabled(enabled): { knative+: { enabled: enabled } },
    // Knative service idle timeout seconds
    //
    // Default: `300`
    withIdleTimeoutSeconds(idleTimeoutSeconds): { knative+: { idleTimeoutSeconds: idleTimeoutSeconds } },
    withModelBootstrap(modelBootstrap): { knative+: { modelBootstrap: modelBootstrap } },
    // **Note:** This function merges passed data with existing values
    withModelBootstrapMixin(modelBootstrap): { knative+: { modelBootstrap+: modelBootstrap } },
    // Knative service response start timeout seconds
    //
    // Default: `300`
    withResponseStartTimeoutSeconds(responseStartTimeoutSeconds): { knative+: { responseStartTimeoutSeconds: responseStartTimeoutSeconds } },
    // Knative service timeout seconds
    //
    // Default: `300`
    withTimeoutSeconds(timeoutSeconds): { knative+: { timeoutSeconds: timeoutSeconds } },
  },
  livenessProbe: {
    // Enable livenessProbe
    //
    // Default: `true`
    withEnabled(enabled): { livenessProbe+: { enabled: enabled } },
    // Failure threshold for livenessProbe
    //
    // Default: `6`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for livenessProbe
    //
    // Default: `60`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Request path for livenessProbe
    //
    // Default: `"/"`
    withPath(path): { livenessProbe+: { path: path } },
    // Period seconds for livenessProbe
    //
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for livenessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for livenessProbe
    //
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapExtraArgs(f): { extraArgs: std.map(f, super.extraArgs) },
  // Transforms each element using the function f.
  mapExtraEnv(f): { extraEnv: std.map(f, super.extraEnv) },
  // Transforms each element using the function f.
  mapExtraEnvFrom(f): { extraEnvFrom: std.map(f, super.extraEnvFrom) },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapVolumeMounts(f): { volumeMounts: std.map(f, super.volumeMounts) },
  // Transforms each element using the function f.
  mapVolumes(f): { volumes: std.map(f, super.volumes) },
  ollama: {
    gpu: {
      mig: {
        // Specify the mig devices and the corresponding number
        withDevices(devices): { ollama+: { gpu+: { mig+: { devices: devices } } } },
        // Specify the mig devices and the corresponding number
        //
        // **Note:** This function merges passed data with existing values
        withDevicesMixin(devices): { ollama+: { gpu+: { mig+: { devices+: devices } } } },
        // Enable multiple mig devices If enabled you will have to specify the mig devices If enabled is set to false this section is ignored
        //
        // Default: `false`
        withEnabled(enabled): { ollama+: { gpu+: { mig+: { enabled: enabled } } } },
      },
      // DRA GPU DriverClass
      //
      // Default: `"gpu.nvidia.com"`
      withDraDriverClass(draDriverClass): { ollama+: { gpu+: { draDriverClass: draDriverClass } } },
      // Enable DRA GPU integration If enabled, it will use DRA instead of Device Driver Plugin and create a ResourceClaim and GpuClaimParameters
      //
      // Default: `false`
      withDraEnabled(draEnabled): { ollama+: { gpu+: { draEnabled: draEnabled } } },
      // Existing DRA GPU ResourceClaim Template
      //
      // Default: `""`
      withDraExistingClaimTemplate(draExistingClaimTemplate): { ollama+: { gpu+: { draExistingClaimTemplate: draExistingClaimTemplate } } },
      // Enable GPU integration
      //
      // Default: `false`
      withEnabled(enabled): { ollama+: { gpu+: { enabled: enabled } } },
      withMig(mig): { ollama+: { gpu+: { mig: mig } } },
      // **Note:** This function merges passed data with existing values
      withMigMixin(mig): { ollama+: { gpu+: { mig+: mig } } },
      // Specify the number of GPU If you use MIG section below then this parameter is ignored
      //
      // Default: `1`
      withNumber(number): { ollama+: { gpu+: { number: number } } },
      // only for nvidia cards; change to (example) 'nvidia.com/mig-1g.10gb' to use MIG slice
      //
      // Default: `"nvidia.com/gpu"`
      withNvidiaResource(nvidiaResource): { ollama+: { gpu+: { nvidiaResource: nvidiaResource } } },
      // GPU type: 'nvidia' or 'amd' If 'ollama.gpu.enabled', default value is nvidia If set to 'amd', this will add 'rocm' suffix to image tag if 'image.tag' is not override This is due cause AMD and CPU/CUDA are different images
      //
      // Default: `"nvidia"`
      withType(type): { ollama+: { gpu+: { type: type } } },
    },
    models: {
      // Transforms each element using the function f.
      mapCreate(f): { ollama+: { models+: { create: std.map(f, super.create) } } },
      // Transforms each element using the function f.
      mapPull(f): { ollama+: { models+: { pull: std.map(f, super.pull) } } },
      // Transforms each element using the function f.
      mapRun(f): { ollama+: { models+: { run: std.map(f, super.run) } } },
      // Automatically remove models present on the disk but not specified in the values file
      //
      // Default: `false`
      withClean(clean): { ollama+: { models+: { clean: clean } } },
      // List of models to create at container startup, there are two options 1. Create a raw model 2. Load a model from configMaps, configMaps must be created before and are loaded as volume in "/models" directory. create: - name: llama3.1-ctx32768 configMapRef: my-configmap configMapKeyRef: configmap-key - name: llama3.1-ctx32768 template: | FROM llama3.1 PARAMETER num_ctx 32768
      withCreate(create): { ollama+: { models+: { create: if std.isArray(v=create) then create else [create] } } },
      // List of models to create at container startup, there are two options 1. Create a raw model 2. Load a model from configMaps, configMaps must be created before and are loaded as volume in "/models" directory. create: - name: llama3.1-ctx32768 configMapRef: my-configmap configMapKeyRef: configmap-key - name: llama3.1-ctx32768 template: | FROM llama3.1 PARAMETER num_ctx 32768
      //
      // **Note:** This function appends passed data to existing values
      withCreateMixin(create): { ollama+: { models+: { create+: if std.isArray(v=create) then create else [create] } } },
      // List of models to pull at container startup The more you add, the longer the container will take to start if models are not present pull: - llama2 - mistral
      withPull(pull): { ollama+: { models+: { pull: if std.isArray(v=pull) then pull else [pull] } } },
      // List of models to pull at container startup The more you add, the longer the container will take to start if models are not present pull: - llama2 - mistral
      //
      // **Note:** This function appends passed data to existing values
      withPullMixin(pull): { ollama+: { models+: { pull+: if std.isArray(v=pull) then pull else [pull] } } },
      // List of models to load in memory at container startup run: - llama2 - mistral
      withRun(run): { ollama+: { models+: { run: if std.isArray(v=run) then run else [run] } } },
      // List of models to load in memory at container startup run: - llama2 - mistral
      //
      // **Note:** This function appends passed data to existing values
      withRunMixin(run): { ollama+: { models+: { run+: if std.isArray(v=run) then run else [run] } } },
    },
    withGpu(gpu): { ollama+: { gpu: gpu } },
    // **Note:** This function merges passed data with existing values
    withGpuMixin(gpu): { ollama+: { gpu+: gpu } },
    // Add insecure flag for pulling at container startup
    //
    // Default: `false`
    withInsecure(insecure): { ollama+: { insecure: insecure } },
    withModels(models): { ollama+: { models: models } },
    // **Note:** This function merges passed data with existing values
    withModelsMixin(models): { ollama+: { models+: models } },
    // Override ollama-data volume mount path, default: "/root/.ollama"
    //
    // Default: `""`
    withMountPath(mountPath): { ollama+: { mountPath: mountPath } },
    // Default: `11434`
    withPort(port): { ollama+: { port: port } },
  },
  persistentVolume: {
    // Transforms each element using the function f.
    mapAccessModes(f): { persistentVolume+: { accessModes: std.map(f, super.accessModes) } },
    // Ollama server data Persistent Volume access modes Must match those of existing PV or dynamic provisioner Ref: http://kubernetes.io/docs/user-guide/persistent-volumes/
    withAccessModes(accessModes): { persistentVolume+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Ollama server data Persistent Volume access modes Must match those of existing PV or dynamic provisioner Ref: http://kubernetes.io/docs/user-guide/persistent-volumes/
    //
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistentVolume+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Ollama server data Persistent Volume annotations
    withAnnotations(annotations): { persistentVolume+: { annotations: annotations } },
    // Ollama server data Persistent Volume annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistentVolume+: { annotations+: annotations } },
    // Enable persistence using PVC
    //
    // Default: `false`
    withEnabled(enabled): { persistentVolume+: { enabled: enabled } },
    // If you'd like to bring your own PVC for persisting Ollama state, pass the name of the created + ready PVC here. If set, this Chart will not create the default PVC. Requires server.persistentVolume.enabled: true
    //
    // Default: `""`
    withExistingClaim(existingClaim): { persistentVolume+: { existingClaim: existingClaim } },
    // Ollama server data Persistent Volume size
    //
    // Default: `"30Gi"`
    withSize(size): { persistentVolume+: { size: size } },
    // Ollama server data Persistent Volume Storage Class If defined, storageClassName: <storageClass> If set to "-", storageClassName: "", which disables dynamic provisioning If undefined (the default) or set to null, no storageClassName spec is set, choosing the default provisioner.  (gp2 on AWS, standard on GKE, AWS & OpenStack)
    //
    // Default: `""`
    withStorageClass(storageClass): { persistentVolume+: { storageClass: storageClass } },
    // Subdirectory of Ollama server data Persistent Volume to mount Useful if the volume's root directory is not empty
    //
    // Default: `""`
    withSubPath(subPath): { persistentVolume+: { subPath: subPath } },
    // Ollama server data Persistent Volume Binding Mode If defined, volumeMode: <volumeMode> If empty (the default) or set to null, no volumeBindingMode spec is set, choosing the default mode.
    //
    // Default: `""`
    withVolumeMode(volumeMode): { persistentVolume+: { volumeMode: volumeMode } },
    // Pre-existing PV to attach this claim to Useful if a CSI auto-provisions a PV for you and you want to always reference the PV moving forward
    //
    // Default: `""`
    withVolumeName(volumeName): { persistentVolume+: { volumeName: volumeName } },
  },
  readinessProbe: {
    // Enable readinessProbe
    //
    // Default: `true`
    withEnabled(enabled): { readinessProbe+: { enabled: enabled } },
    // Failure threshold for readinessProbe
    //
    // Default: `6`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for readinessProbe
    //
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Request path for readinessProbe
    //
    // Default: `"/"`
    withPath(path): { readinessProbe+: { path: path } },
    // Period seconds for readinessProbe
    //
    // Default: `5`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for readinessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for readinessProbe
    //
    // Default: `3`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  resources: {
    // Pod limit
    withLimits(limits): { resources+: { limits: limits } },
    // Pod limit
    //
    // **Note:** This function merges passed data with existing values
    withLimitsMixin(limits): { resources+: { limits+: limits } },
    // Pod requests
    withRequests(requests): { resources+: { requests: requests } },
    // Pod requests
    //
    // **Note:** This function merges passed data with existing values
    withRequestsMixin(requests): { resources+: { requests+: requests } },
  },
  service: {
    // Transforms each element using the function f.
    mapIpFamilies(f): { service+: { ipFamilies: std.map(f, super.ipFamilies) } },
    // Annotations to add to the service
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Annotations to add to the service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // IP Families for the service
    withIpFamilies(ipFamilies): { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // IP Families for the service
    //
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // IP Family Policy for the service
    //
    // Default: `""`
    withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipFamilyPolicy: ipFamilyPolicy } },
    // Labels to add to the service
    withLabels(labels): { service+: { labels: labels } },
    // Labels to add to the service
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    // Load Balancer IP address
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Service node port when service type is 'NodePort'
    //
    // Default: `31434`
    withNodePort(nodePort): { service+: { nodePort: nodePort } },
    // Service port
    //
    // Default: `11434`
    withPort(port): { service+: { port: port } },
    // Service type
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Annotations to add to the service account
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations to add to the service account
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Automatically mount a ServiceAccount's API credentials?
    //
    // Default: `true`
    withAutomount(automount): { serviceAccount+: { automount: automount } },
    // Specifies whether a service account should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the service account to use. If not set and create is true, a name is generated using the fullname template
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  tests: {
    // Annotations to add to the tests
    withAnnotations(annotations): { tests+: { annotations: annotations } },
    // Annotations to add to the tests
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { tests+: { annotations+: annotations } },
    // Default: `true`
    withEnabled(enabled): { tests+: { enabled: enabled } },
    // Labels to add to the tests
    withLabels(labels): { tests+: { labels: labels } },
    // Labels to add to the tests
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { tests+: { labels+: labels } },
  },
  updateStrategy: {
    // Deployment strategy can be "Recreate" or "RollingUpdate". Default is Recreate
    //
    // Default: `"Recreate"`
    withType(type): { updateStrategy+: { type: type } },
  },
  // Affinity for pod assignment
  withAffinity(affinity): { affinity: affinity },
  // Affinity for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  withDeployment(deployment): { deployment: deployment },
  // **Note:** This function merges passed data with existing values
  withDeploymentMixin(deployment): { deployment+: deployment },
  // Additional arguments on the output Deployment definition.
  withExtraArgs(extraArgs): { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // Additional arguments on the output Deployment definition.
  //
  // **Note:** This function appends passed data to existing values
  withExtraArgsMixin(extraArgs): { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // Additional environments variables on the output Deployment definition. For extra OLLAMA env, please refer to https://github.com/ollama/ollama/blob/main/envconfig/config.go
  withExtraEnv(extraEnv): { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] },
  // Additionl environment variables from external sources (like ConfigMap)
  withExtraEnvFrom(extraEnvFrom): { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] },
  // Additionl environment variables from external sources (like ConfigMap)
  //
  // **Note:** This function appends passed data to existing values
  withExtraEnvFromMixin(extraEnvFrom): { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] },
  // Additional environments variables on the output Deployment definition. For extra OLLAMA env, please refer to https://github.com/ollama/ollama/blob/main/envconfig/config.go
  //
  // **Note:** This function appends passed data to existing values
  withExtraEnvMixin(extraEnv): { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] },
  // Extra K8s manifests to deploy
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Extra K8s manifests to deploy
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // String to fully override template
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGateway(gateway): { gateway: gateway },
  // **Note:** This function merges passed data with existing values
  withGatewayMixin(gateway): { gateway+: gateway },
  // Use the host’s ipc namespace.
  //
  // Default: `false`
  withHostIPC(hostIPC): { hostIPC: hostIPC },
  // Use the host's network namespace.
  //
  // Default: `false`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  // Use the host’s pid namespace
  //
  // Default: `false`
  withHostPID(hostPID): { hostPID: hostPID },
  withHttpRoute(httpRoute): { httpRoute: httpRoute },
  // **Note:** This function merges passed data with existing values
  withHttpRouteMixin(httpRoute): { httpRoute+: httpRoute },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Docker registry secret names as an array
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Docker registry secret names as an array
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Init containers to add to the pod
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Init containers to add to the pod
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  withKnative(knative): { knative: knative },
  // **Note:** This function merges passed data with existing values
  withKnativeMixin(knative): { knative+: knative },
  // Lifecycle for pod assignment (override ollama.models startup pull/run)
  withLifecycle(lifecycle): { lifecycle: lifecycle },
  // Lifecycle for pod assignment (override ollama.models startup pull/run)
  //
  // **Note:** This function merges passed data with existing values
  withLifecycleMixin(lifecycle): { lifecycle+: lifecycle },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // String to partially override template  (will maintain the release name)
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // String to fully override namespace
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  // Node labels for pod assignment.
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment.
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withOllama(ollama): { ollama: ollama },
  // **Note:** This function merges passed data with existing values
  withOllamaMixin(ollama): { ollama+: ollama },
  withPersistentVolume(persistentVolume): { persistentVolume: persistentVolume },
  // **Note:** This function merges passed data with existing values
  withPersistentVolumeMixin(persistentVolume): { persistentVolume+: persistentVolume },
  // Map of annotations to add to the pods
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Map of annotations to add to the pods
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Map of labels to add to the pods
  withPodLabels(podLabels): { podLabels: podLabels },
  // Map of labels to add to the pods
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // Default: `""`
  withPodSchedulerName(podSchedulerName): { podSchedulerName: podSchedulerName },
  // Pod Security Context
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // Pod Security Context
  //
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // Priority Class Name
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Number of replicas
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Number of old ReplicaSets to retain for rollback. Default is 10.
  //
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // Specify runtime class
  //
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  // Container Security Context
  withSecurityContext(securityContext): { securityContext: securityContext },
  // Container Security Context
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Wait for a grace period
  //
  // Default: `120`
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  withTests(tests): { tests: tests },
  // **Note:** This function merges passed data with existing values
  withTestsMixin(tests): { tests+: tests },
  // Tolerations for pod assignment
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for pod assignment
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology Spread Constraints for pod assignment
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: topologySpreadConstraints },
  // Topology Spread Constraints for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: topologySpreadConstraints },
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
  // Additional volumeMounts on the output Deployment definition.
  withVolumeMounts(volumeMounts): { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
  // Additional volumeMounts on the output Deployment definition.
  //
  // **Note:** This function appends passed data to existing values
  withVolumeMountsMixin(volumeMounts): { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
  // Additional volumes on the output Deployment definition.
  withVolumes(volumes): { volumes: if std.isArray(v=volumes) then volumes else [volumes] },
  // Additional volumes on the output Deployment definition.
  //
  // **Note:** This function appends passed data to existing values
  withVolumesMixin(volumes): { volumes+: if std.isArray(v=volumes) then volumes else [volumes] },
}
