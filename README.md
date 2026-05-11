# 📡 ZUVA QR Manager

Página profissional para conectar WhatsApp via Evolution API.
Você envia um link pro cliente, ele abre no celular e escaneia o QR Code.

## Como usar

### Link por cliente
```
https://qr.zuva.com.br?instance=NOME_DA_INSTANCIA
```

Exemplos:
- `https://qr.zuva.com.br?instance=mirante-ceu-azul`
- `https://qr.zuva.com.br?instance=embelezzecar`
- `https://qr.zuva.com.br?instance=qualquercliente`

---

## Deploy no Easypanel

### 1. Criar repo no GitHub
- Crie um repositório privado chamado `zuva-qr-manager`
- Suba todos os arquivos desta pasta

### 2. Criar serviço no Easypanel
1. Acesse seu Easypanel
2. Clique em **+ Create Service** → **App**
3. Nome: `zuva-qr-manager`
4. Source: **GitHub** → selecione o repo
5. Build method: **Dockerfile**
6. Clique em **Save**

### 3. Configurar variáveis de ambiente
No Easypanel, vá em **Environment** e adicione:
```
EVOLUTION_URL=https://SUA-EVOLUTION.easypanel.host
EVOLUTION_API_KEY=SUA-API-KEY
```

### 4. Configurar domínio
1. Vá em **Domains**
2. Adicione: `qr.zuva.com.br`
3. Ative HTTPS (Let's Encrypt automático)

### 5. DNS
No painel do seu domínio, crie um registro:
- Tipo: **A**
- Nome: `qr`
- Valor: **IP do seu KVM2**

### 6. Deploy
Clique em **Deploy** e aguarde ~2 minutos.

---

## Adicionar novo cliente

Só criar uma nova instância na Evolution API e mandar o link:
```
https://qr.zuva.com.br?instance=NOME_DA_NOVA_INSTANCIA
```

Nenhuma configuração extra necessária!

---

## Tecnologias
- nginx:alpine (leve e rápido)
- HTML + CSS + JS vanilla (zero dependências)
- Docker + Traefik (deploy profissional)
