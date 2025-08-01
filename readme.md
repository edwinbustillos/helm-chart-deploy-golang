# Helm Chart Simplificado para Aplicações Go

Um Helm Chart minimalista para compilar e fazer deploy de aplicações Go no Kubernetes.

## 🏗️ Estrutura

```
helm-go-build/
├── Chart.yaml                 # Metadados do chart
├── values.yaml               # Configurações
├── templates/                # Templates Kubernetes
│   ├── _helpers.tpl          # Funções auxiliares
│   ├── configmap.yaml        # Código fonte
│   ├── deployment.yaml       # Deployment com build
│   └── service.yaml          # Service
└── files/                    # Código fonte Go
    ├── go.mod               # Módulo Go
    └── main.go              # Aplicação principal
```

## 🚀 Como Usar

### 1. Colocar Código Go

Coloque seus arquivos Go na pasta `files/`:

```bash
# Copiar seus arquivos .go
cp *.go files/
```

### 2. Instalar

```bash
helm install minha-app ./helm-go-build
```

### 3. Testar

```bash
# Port-forward para acesso local
kubectl port-forward service/minha-app 8080:8080

# Testar endpoints
curl http://localhost:8080/
curl http://localhost:8080/health
curl http://localhost:8080/info
```

## 🌐 Opções de Acesso

### Desenvolvimento (Port-Forward):
```bash
kubectl port-forward service/minha-app 8080:8080
curl http://localhost:8080/
```

### Produção (NodePort):
```bash
helm install minha-app . --set service.type=NodePort
kubectl get service minha-app  # Ver porta externa
```

### Cloud (LoadBalancer):
```bash
helm install minha-app . --set service.type=LoadBalancer
kubectl get service minha-app -w  # Aguardar IP externo
```

> 📖 **Veja [ACESSO-API.md](./ACESSO-API.md) para guia detalhado de acesso**

## ⚙️ Configurações

### values.yaml básico
```yaml
replicaCount: 1

app:
  name: "app"
  port: 8080

build:
  image: golang:1.21-alpine
  timeout: 300

resources:
  requests:
    cpu: "100m"
    memory: "128Mi"
  limits:
    cpu: "500m"
    memory: "256Mi"
```

## 🔍 Endpoints Padrão

- `GET /` - Página inicial
- `GET /health` - Health check
- `GET /ready` - Readiness check
- `GET /info` - Informações da aplicação

## 💡 Como Funciona

1. **ConfigMap**: Código fonte é montado via ConfigMap
2. **Init Container**: Compila a aplicação Go no cluster
3. **App Container**: Executa o binário compilado
4. **Service**: Expõe a aplicação na porta 80

## 🎯 Casos de Uso

- ✅ Prototipagem rápida
- ✅ APIs simples
- ✅ Microserviços pequenos
- ✅ Desenvolvimento local

---

**Simples e eficaz!** 🚀
kind create cluster
kubectl cluster-info --context kind-kind
kubectl port-forward service/minha-app 8080:8080 &
