cd ../pki

# 1. Generate a random 32-byte key encoded in base64
ENCRYPTION_KEY=$(head -c 32 /dev/urandom | base64)

# 2. Create encryption-config.yaml
cat <<EOF | tee encryption-config.yaml
apiVersion: apiserver.config.k8s.io/v1
kind: EncryptionConfiguration
resources:
  - resources:
      - secrets
    providers:
      - aescbc:
          keys:
            - name: key1
              secret: ${ENCRYPTION_KEY}
      - identity: {}
EOF
