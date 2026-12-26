# 🎙️ ARA 4379 · Curador · Bastidores e making of

[![CI](https://github.com/allyxzs/ara4379/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4379/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4379/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4379/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4379/)

## Sobre
Agent local-first e trilíngue para **Bastidores e making of** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 🎙️ Diário de set
- 🎙️ Lista de objetos
- 🎙️ Continuidade
- 🎙️ Festa de encerramento

## Print
![ARA 4379 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4379 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não baixa nem redistribui obras protegidas.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4379.cr` with specs in `spec/ara4379_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
