# 🚀 Guia Completo - Deploy FlowPhoto no Cloudflare Pages

## 📌 Resumo Executivo

Este guia fornece instruções **passo a passo com imagens** para fazer deploy do FlowPhoto na internet com **custo zero**. Você terá seu aplicativo online em aproximadamente **15-20 minutos**.

| Aspecto | Detalhes |
|--------|----------|
| **Tempo** | 15-20 minutos |
| **Custo** | Grátis |
| **Plataforma** | Cloudflare Pages |
| **Resultado** | URL: `https://flowphoto-app.pages.dev` |
| **Performance** | TTFB < 100ms, LCP < 2.5s |

---

## ✅ Pré-requisitos

Você precisa ter:

1. **Conta GitHub** - Crie em https://github.com (grátis)
2. **Conta Cloudflare** - Crie em https://dash.cloudflare.com (grátis)
3. **Git instalado** - Download em https://git-scm.com
4. **Node.js 18+** - Download em https://nodejs.org
5. **Arquivos FlowPhoto** - Prontos para upload

---

## 🔧 Passo 1: Preparar Repositório GitHub

### Etapa 1.1 - Criar Repositório

Acesse https://github.com e clique no ícone **+** (canto superior direito) → **New repository**.

![Criar Repositório GitHub](https://d2xsxph8kpxj0f.cloudfront.net/310519663405795389/38jjPJ8pT5pFAXb4EAvDnG/step1-github-create-QsJ3gYB6osYYE7Wvanu3cr.webp)

**Preencha os campos:**

| Campo | Valor |
|-------|-------|
| Repository name | `flowphoto-app` |
| Description | `Gerenciamento de fluxo de produção de fotos` |
| Visibility | **Public** |
| Initialize repository | Deixe desmarcado |

Clique em **Create repository** (botão verde).

### Etapa 1.2 - Fazer Upload do Código

Abra o **Terminal** (Mac/Linux) ou **Prompt de Comando** (Windows) na pasta do FlowPhoto e execute:

```bash
# Inicializar repositório
git init

# Adicionar todos os arquivos
git add .

# Criar primeiro commit
git commit -m "Initial commit: FlowPhoto application"

# Renomear branch para main
git branch -M main

# Adicionar repositório remoto (substitua seu-usuario)
git remote add origin https://github.com/seu-usuario/flowphoto-app.git

# Fazer upload para GitHub
git push -u origin main
```

**Resultado esperado:**

![Terminal Git Push](https://d2xsxph8kpxj0f.cloudfront.net/310519663405795389/38jjPJ8pT5pFAXb4EAvDnG/step2-github-push-JsswNqbg5KVJTKWicimPZh.webp)

Você verá mensagens verdes confirmando sucesso:
- ✅ Changes staged
- ✅ Commit created
- ✅ Branch 'main' set up to track remote branch 'main'

### Etapa 1.3 - Verificar no GitHub

Volte para https://github.com/seu-usuario/flowphoto-app e verifique se todos os arquivos aparecem.

---

## ☁️ Passo 2: Conectar Cloudflare Pages

### Etapa 2.1 - Acessar Cloudflare

Abra https://dash.cloudflare.com e faça login com sua conta.

### Etapa 2.2 - Ir para Pages

No menu lateral esquerdo, clique em **Pages** (sob "Workers & Functions").

![Cloudflare Pages Dashboard](https://d2xsxph8kpxj0f.cloudfront.net/310519663405795389/38jjPJ8pT5pFAXb4EAvDnG/step3-cloudflare-pages-4g93CamKXF3aLXihkXB2M3.webp)

### Etapa 2.3 - Criar Novo Projeto

Clique em **Create a project** → **Connect to Git**.

### Etapa 2.4 - Autorizar Cloudflare

Uma janela aparecerá pedindo permissão. Clique em **Authorize Cloudflare Pages**.

![Autorização Cloudflare](https://d2xsxph8kpxj0f.cloudfront.net/310519663405795389/38jjPJ8pT5pFAXb4EAvDnG/step3-cloudflare-pages-4g93CamKXF3aLXihkXB2M3.webp)

### Etapa 2.5 - Selecionar Repositório

Procure e selecione **flowphoto-app** na lista de repositórios.

---

## ⚙️ Passo 3: Configurar Build

### Etapa 3.1 - Preencher Configurações

Na tela de configuração, preencha **exatamente** como abaixo:

![Configuração de Build](https://d2xsxph8kpxj0f.cloudfront.net/310519663405795389/38jjPJ8pT5pFAXb4EAvDnG/step4-cloudflare-config-32UNqmsM2VHs3BmWpUWfzL.webp)

| Campo | Valor |
|-------|-------|
| **Production branch** | `main` |
| **Build command** | `pnpm install && pnpm build` |
| **Build output directory** | `dist` |
| **Root directory** | (deixe em branco) |

### Etapa 3.2 - Variáveis de Ambiente

Se não tiver variáveis especiais, deixe em branco.

### Etapa 3.3 - Iniciar Deploy

Clique em **Save and Deploy** (botão azul).

---

## 🚀 Passo 4: Acompanhar Deploy

### Etapa 4.1 - Tela de Progresso

Você verá uma tela com barra de progresso:

![Deploy em Progresso](https://d2xsxph8kpxj0f.cloudfront.net/310519663405795389/38jjPJ8pT5pFAXb4EAvDnG/step5-cloudflare-deploy-82Ki8iESk29mwfDPHYS6pk.webp)

**Etapas do deploy:**

1. ✅ **Building...** - Compilando código
2. ✅ **Installing dependencies** - Instalando pacotes
3. ✅ **Building application** - Construindo aplicativo
4. ✅ **Deploying** - Fazendo upload para servidores

**Tempo estimado:** 3-5 minutos

### Etapa 4.2 - Deploy Concluído

Quando terminar com sucesso:

![Deploy Sucesso](https://d2xsxph8kpxj0f.cloudfront.net/310519663405795389/38jjPJ8pT5pFAXb4EAvDnG/step6-success-TVrRci8UjhWTSfdAxHggio.webp)

Você verá:
- ✅ Mensagem "Deployment successful"
- 🔗 URL do seu site: `https://flowphoto-app.pages.dev`
- 📊 Estatísticas de deploy

---

## ✨ Passo 5: Testar Aplicativo

### Etapa 5.1 - Acessar URL

Clique no link ou abra em novo navegador:

```
https://flowphoto-app.pages.dev
```

### Etapa 5.2 - Página de Login

Você verá a página de login do FlowPhoto:

![Login FlowPhoto](https://d2xsxph8kpxj0f.cloudfront.net/310519663405795389/38jjPJ8pT5pFAXb4EAvDnG/step7-login-jh8W8VP7uzK2Nn4vSUh9mm.webp)

### Etapa 5.3 - Fazer Login

Use um dos usuários de demonstração:

| Usuário | Senha | Perfil |
|---------|-------|--------|
| Admin | admin123 | Administrador |
| Maria | user123 | Usuário |
| Carlos | user123 | Usuário |

Clique em um usuário ou preencha manualmente e clique em **Entrar**.

### Etapa 5.4 - Quadro Kanban

Após login, você verá o quadro Kanban completo:

![Quadro Kanban](https://d2xsxph8kpxj0f.cloudfront.net/310519663405795389/38jjPJ8pT5pFAXb4EAvDnG/step8-kanban-HW5Mh5yczJWV6HRLbwQNj5.webp)

### Etapa 5.5 - Testar Funcionalidades

1. **Criar Card** (Admin): Clique em "Nova Foto"
2. **Mover Card**: Arraste um card para outro setor
3. **Verificar Persistência**: Recarregue a página (dados salvam em localStorage)

---

## 🔗 Passo 6: Configurar Domínio Personalizado (Opcional)

### Etapa 6.1 - Usar Domínio da Cloudflare

Se quiser um domínio melhor (ex: `flowphoto.com`):

1. No Cloudflare Pages, vá para **Settings**
2. Clique em **Custom domains**
3. Clique em **Add custom domain**
4. Digite seu domínio
5. Siga as instruções para configurar DNS

### Etapa 6.2 - Comprar Domínio

Você pode comprar domínios em:
- Cloudflare (durante configuração)
- GoDaddy
- Namecheap
- Registro.br (para .com.br)

---

## 🔄 Passo 7: Atualizações Futuras

### Etapa 7.1 - Fazer Mudanças Localmente

Edite os arquivos no seu computador.

### Etapa 7.2 - Fazer Commit

```bash
git add .
git commit -m "Descrição da mudança"
git push origin main
```

### Etapa 7.3 - Deploy Automático

Cloudflare detectará automaticamente o push e fará novo deploy! Não precisa fazer nada.

---

## 🐛 Troubleshooting

### ❌ Build falha

**Solução:**
1. Verifique o **Build log** no Cloudflare
2. Certifique-se de que `pnpm-lock.yaml` está no repositório
3. Tente executar localmente: `pnpm install && pnpm build`

### ❌ Página em branco

**Solução:**
1. Abra DevTools (F12)
2. Verifique console para erros
3. Limpe cache do navegador (Ctrl+Shift+Delete)

### ❌ Dados não salvam

**Solução:**
- FlowPhoto usa localStorage do navegador
- Verifique se localStorage está habilitado
- Tente em modo anônimo para testar

### ❌ Imagens não carregam

**Solução:**
- Verifique se as imagens estão em base64
- Tamanho máximo: 1200px
- Formato: JPEG, PNG ou WebP

---

## 📊 Monitoramento

### Acompanhar Analytics

1. No Cloudflare Pages, clique em seu projeto
2. Vá para **Analytics**
3. Visualize:
   - Requisições por dia
   - Tempo de resposta
   - Taxa de erro

### Verificar Logs

1. Vá para **Deployments**
2. Clique em um deploy
3. Veja **Build log** e **Deploy log**

---

## 💡 Dicas Importantes

| Dica | Descrição |
|------|-----------|
| **Backup de Dados** | Os dados são salvos em localStorage. Para backup, use DevTools > Application > Local Storage |
| **Performance** | Cloudflare CDN torna seu site rápido globalmente |
| **HTTPS** | Certificado SSL/TLS automático e grátis |
| **Sem Custo** | Plano gratuito inclui 500 deploys/mês e banda ilimitada |
| **Domínio Grátis** | Use `flowphoto-app.pages.dev` ou compre domínio personalizado |

---

## 🎉 Parabéns!

Seu FlowPhoto está agora **online e acessível** para qualquer pessoa no mundo!

### Próximos passos:

1. ✅ Compartilhe o link com seu time
2. ✅ Configure um domínio personalizado
3. ✅ Adicione mais usuários
4. ✅ Considere integração com banco de dados real

---

## 📚 Documentação Adicional

- [CLOUDFLARE_DEPLOY.md](./CLOUDFLARE_DEPLOY.md) - Guia detalhado de deployment
- [README.md](./README.md) - Documentação completa
- [QUICK_START.md](./QUICK_START.md) - Quick start em 5 minutos
- [SECURITY_PERFORMANCE.md](./SECURITY_PERFORMANCE.md) - Segurança e performance

---

## 📞 Suporte

Se tiver dúvidas:

1. Verifique os documentos acima
2. Acesse [Cloudflare Community](https://community.cloudflare.com/)
3. Consulte [Cloudflare Status](https://www.cloudflarestatus.com/)

---

**Versão:** 1.0  
**Última atualização:** Março 2026  
**Status:** ✅ Pronto para usar
