# Dockerfile Universal para Projetos Go e Helm Chart

Este Dockerfile foi projetado para ser reutilizável em projetos que utilizam Go e Helm Chart, seguindo boas práticas de segurança, build limpo e portabilidade. Ele realiza o download e instalação manual do Go, compila o binário, e prepara uma imagem final minimalista baseada em RHEL8 (UBI).

## Como usar

1. **Estrutura esperada:**
   - O código Go deve estar em uma pasta (`src/`, `app/`, `files/`, etc.)
   - O arquivo principal do Go deve ser `main.go`.
   - Os arquivos do Helm Chart (`templates/`, `values.yaml`, `Chart.yaml`) devem estar na raiz ou em subpastas.

2. **Build da imagem:**
   ```bash
   docker build -t myapp:latest .
   ```

3. **Deploy com Helm:**
   - O binário gerado estará disponível na imagem para ser usado em containers do deployment do Helm Chart.
   - Ajuste o `deployment.yaml` para usar a imagem gerada.

## Dockerfile

- Baixa e instala Go manualmente (versão configurável)
- Compila o binário com flags para reduzir tamanho
- Copia arquivos essenciais do Helm Chart
- Usa usuário não-root
- Compatível com RHEL8 (Universal Base Image)

## Variáveis importantes
- `GO_VERSION`: Versão do Go a ser instalada
- `APP_DIR`: Diretório do código fonte Go
- `APP_NAME`: Nome do binário gerado

## Exemplo de uso em deployment.yaml
```yaml
spec:
  containers:
    - name: myapp
      image: myrepo/myapp:latest
      ports:
        - containerPort: 8080
      # ...outras configs...
```

## Observações
- Adapte os caminhos conforme a estrutura do seu projeto.
- Para projetos Go com múltiplos arquivos, ajuste o comando de build se necessário.
- Para Helm Chart, garanta que os arquivos necessários estejam presentes na imagem.

## Segurança
- Usuário não-root
- Imagem final minimalista

## Manutenção
- Atualize a versão do Go conforme necessário.
- Adapte variáveis e caminhos para cada projeto.

# Imagens no docker images para Kind Images
kind load docker-image golang-custom

# Port Forwarding
kubectl port-forward service/go-test 8081:8080

# MetalLB LoadBalancer install
kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.13.12/config/manifests/metallb-native.yaml