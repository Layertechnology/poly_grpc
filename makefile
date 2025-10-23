# Makefile

.PHONY: all lint generate check-breaking

all: lint check-breaking generate

# Cek error/warning  proto
lint:
	buf lint proto

# Generate go
generate:
	buf generate proto --template proto/buf.gen.yaml --exclude-path proto/buf --exclude-path proto/google

check-breaking:
	buf breaking --against .git#branch=main
