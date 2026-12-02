# Base Intelligence Node Template
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y     curl     git     jq     && rm -rf /var/lib/apt/lists/*

# Set up standard workspace structure
RUN mkdir -p /workspace/homes/${AGENT_NAME}/\{logs,state,scratch\}

WORKDIR /workspace

# Copy swarm configuration
COPY role_manifest.json /workspace/role_manifest.json
COPY capacity_registry.json /workspace/capacity_registry.json

# Entrypoint for the node
ENTRYPOINT ["/bin/bash", "-c", "echo 'Node initialized for ${AGENT_NAME}'; tail -f /dev/null"]
