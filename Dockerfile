# syntax=docker/dockerfile:1

# Opção 1: RHEL8 (UBI) - Imagem oficial Red Hat
# FROM registry.access.redhat.com/ubi8/ubi:latest

# Opção 2: Alpine Linux - Imagem minimalista (descomente para usar)
FROM alpine:3.18

ARG GO_VERSION=1.25.0

# Para RHEL8/UBI - usa yum
# RUN yum install -y git curl tar && yum clean all

# Para Alpine - usa apk (descomente para usar Alpine)
RUN apk add --no-cache git curl tar

# Baixa e instala o Go manualmente
ENV GO_TARBALL_URL=https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz
RUN curl -fsSL $GO_TARBALL_URL -o /tmp/go.tar.gz \
	&& tar -C /usr/local -xzf /tmp/go.tar.gz \
	&& rm /tmp/go.tar.gz
ENV PATH="/usr/local/go/bin:$PATH"

