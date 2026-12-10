<div align="center">

# SCYTHER 🕵
**Framework Híbrido de OSINT Defensivo, Threat Intelligence & Triagem de Ameaças (Foco Brasil)**

[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-1E293B?style=for-the-badge)](LICENSE)
[![Focus: Defensive OSINT](https://img.shields.io/badge/Foco-OSINT%20Defensivo%20%26%20Blue%20Team-0F172A?style=for-the-badge)]()
[![LGPD Compliant](https://img.shields.io/badge/Conformidade-LGPD%20%7C%20Fontes%20Abertas-166534?style=for-the-badge)]()

*Curadoria estruturada de inteligência em fontes abertas aliada a uma CLI leve para pivotagem passiva, análise de phishing e resposta rápida.*

</div>

> ⚠️ **Uso Estritamente Defensivo e Educacional:** O Scyther cataloga apenas fontes públicas abertas (OSINT) e exige conformidade integral com a LGPD (Lei nº 13.709/2018). Leia o [Aviso Legal e Isenção de Responsabilidade](#-aviso-legal-conformidade-e-isenção-de-responsabilidade) antes de utilizar.

---

## 🦗 O que é o Scyther?

O **Scyther** é um framework aberto de **OSINT (*Open Source Intelligence*) Defensivo** desenvolvido para analistas de suporte, estudantes de Segurança da Informação, equipes de resposta a incidentes e pesquisadores que precisam investigar infraestruturas suspeitas, validar domínios e consultar fontes públicas brasileiras de forma ágil e organizada.

Diferente de listas estáticas tradicionais, onde o usuário precisa abrir dezenas de links manualmente e testar ferramentas sem contexto, o Scyther atua como uma **base única de conhecimento (`JSON`) conectada a uma interface de linha de comando (`Python`)**, entregando:

* **Pivotagem Passiva Instantânea (`target`):** Limpa URLs suspeitas automaticamente e gera links diretos de consulta em bases de reputação, transparência de certificados e WHOIS — sem enviar requisições diretas ao servidor investigado.
* **Matriz de Privacidade e OPSEC:** Cada fonte catalogada é classificada com selos objetivos (`[PASSIVO]`, `[SEM LOGIN]`, `[API GRATUITA]`), permitindo saber de antemão se a consulta deixa rastros ou exige autenticação.
* **Playbooks de Triagem Defensiva:** Roteiros práticos passo a passo para investigar tentativas de *phishing*, validar empresas/CNPJs e reportar abusos aos provedores responsáveis.
* **Zero Dependências Externas:** Construído utilizando apenas a biblioteca padrão do Python, rodando nativamente em Windows, Kali Linux, Parrot OS e outras distribuições.

---

## 🔍 Para que foi criado?

O projeto nasceu com três objetivos práticos:

1. **Prevenção a Fraudes e Phishing:** Agilizar a identificação de domínios maliciosos (*typosquatting*), certificados recém-emitidos e infraestruturas descartáveis usadas em golpes digitais no Brasil.
2. **Apoio à Tomada de Decisão e Due Diligence:** Facilitar o acesso a bases públicas oficiais (Receita Federal, Registro.br, diários oficiais e órgãos reguladores) para verificação de legitimidade.
3. **Educação e Padronização em Blue Team:** Servir como ambiente de estudo prático sobre reconhecimento passivo, higiene operacional (OPSEC) e documentação técnica modular.

---

## 🗂️ Estrutura do Repositório

```text
scyther/
├── README.md                  # Documentação principal, ética e guia de uso
├── scyther.py                 # Motor CLI para busca, listagem e pivotagem passiva
├── data/
│   └── resources.json         # Base estruturada de ferramentas, tags, OPSEC e templates
├── playbooks/
│   ├── investigar-phishing.md # Fluxo de análise de domínios suspeitos e coleta de evidências
│   └── validar-empresa-br.md  # Roteiro de verificação pública de CNPJ e presença digital
└── docs/
    └── abuse-contacts.md      # Canais oficiais para denúncia e takedown de infraestrutura maliciosa
