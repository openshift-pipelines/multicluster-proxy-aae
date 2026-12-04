# Build stage
FROM registry.redhat.io/ubi9/go-toolset:9.9-1796287627@sha256:831fdebca4c476fd1346372cb956d3080f9b6f438100c49f88088791dd3f5b92 AS builder

WORKDIR /opt/app-root/src

# Copy go mod files
COPY --chown=1001:0 go.mod go.sum ./

# Copy source code
COPY --chown=1001:0 . .

# Build the application
RUN go build -o proxy-aae ./cmd/proxy-server/main.go

# Final stage
FROM registry.access.redhat.com/ubi9/ubi-minimal@sha256:8f9823218c47955ba8bb32eb9840a3c0ee5c95a026f301cc96d041afa9fec411

WORKDIR /

# Copy the binary from builder stage
COPY --from=builder /opt/app-root/src/proxy-aae .

# Use nonroot user
USER 65532:65532

# Expose port
EXPOSE 8080

# Run the application
ENTRYPOINT ["/proxy-aae"]

LABEL \
    com.redhat.component="openshift-multicluster-proxy-aae-rhel9-container" \
    cpe="cpe:/a:redhat:openshift_pipelines:0.1::el9" \
    description="Red Hat OpenShift Pipelines multicluster-proxy-aae multicluster-proxy-aae" \
    io.k8s.description="Red Hat OpenShift Pipelines multicluster-proxy-aae multicluster-proxy-aae" \
    io.k8s.display-name="Red Hat OpenShift Pipelines multicluster-proxy-aae multicluster-proxy-aae" \
    io.openshift.tags="tekton,openshift,multicluster-proxy-aae,multicluster-proxy-aae" \
    maintainer="pipelines-extcomm@redhat.com" \
    name="openshift-pipelines/multicluster-proxy-aae-rhel9" \
    summary="Red Hat OpenShift Pipelines multicluster-proxy-aae multicluster-proxy-aae" \
    version="v0.1.1"