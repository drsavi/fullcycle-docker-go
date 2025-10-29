# 🚀 Desafio Full Cycle - Docker e Go (Imagem < 2MB)

Este projeto faz parte do **Desafio Full Cycle**, e tem como objetivo criar uma imagem Docker em Go que exiba a mensagem:

```
Full Cycle Rocks!!
```

A imagem final tem **menos de 2MB** e está publicada no Docker Hub: 👉 [drsavi/fullcycle](https://hub.docker.com/r/drsavi/fullcycle)

---

## 🐳 Como usar

Para executar a imagem diretamente do Docker Hub:

```bash
docker run --rm drsavi/fullcycle
```

Saída esperada:
```
Full Cycle Rocks!!
```

---

## ⚙️ Como buildar localmente

Se quiser compilar e criar a imagem manualmente a partir do código fonte:

```bash
docker build -t drsavi/fullcycle .
docker run --rm drsavi/fullcycle
```

---

## 🧠 Detalhes técnicos

- Linguagem: **Go 1.22**
- Build multi-stage 
- Binário estático 
- Flags de build para reduzir o tamanho
- Tamanho final: **~554kB**
- Imagem hospedada em: [https://hub.docker.com/r/drsavi/fullcycle](https://hub.docker.com/r/drsavi/fullcycle)

---

## 📂 Estrutura do projeto

```
.
├── main.go
├── go.mod
├── Dockerfile
└── .dockerignore
```

---

## ✨ Resultado Final

✅ Imagem menor que 2MB  
✅ Mensagem exibida corretamente  
✅ Publicada no Docker Hub  
✅ Código-fonte versionado no GitHub  

Feito com ❤️ por **@drsavi**