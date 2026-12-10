<div align="center">

# SCYTHER 📡
**Framework Híbrido de OSINT Defensivo, Threat Intelligence & Triagem de Ameaças (Foco Brasil)**

[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-1E293B?style=for-the-badge)](LICENSE)
[![Focus: Defensive OSINT](https://img.shields.io/badge/Foco-OSINT%20Defensivo%20%26%20Blue%20Team-0F172A?style=for-the-badge)]()
[![LGPD Compliant](https://img.shields.io/badge/Conformidade-LGPD%20%7C%20Fontes%20Abertas-166534?style=for-the-badge)]()

*Curadoria estruturada de inteligência em fontes abertas aliada a uma CLI leve para pivotagem passiva, análise de phishing e resposta rápida.*

</div>

> ⚠️ **Uso Estritamente Defensivo e Educacional:** O Scyther cataloga apenas fontes públicas abertas (OSINT) e exige conformidade integral com a LGPD (Lei nº 13.709/2018). Leia o [Aviso Legal e Isenção de Responsabilidade](#-aviso-legal-conformidade-e-isenção-de-responsabilidade) antes de utilizar.

---

## O que é o Scyther?

O **Scyther** é um framework aberto de **OSINT (*Open Source Intelligence*) Defensivo** desenvolvido para analistas de suporte, estudantes de Segurança da Informação, equipes de resposta a incidentes e pesquisadores que precisam investigar infraestruturas suspeitas, validar domínios e consultar fontes públicas brasileiras de forma ágil e organizada.

Diferente de listas estáticas tradicionais, onde o usuário precisa abrir dezenas de links manualmente e testar ferramentas sem contexto, o Scyther atua como uma **base única de conhecimento (`JSON`) conectada a uma interface de linha de comando (`Python`)**, entregando:

* **Pivotagem Passiva Instantânea (`target`):** Limpa URLs suspeitas automaticamente e gera links diretos de consulta em bases de reputação, transparência de certificados e WHOIS — sem enviar requisições diretas ao servidor investigado.
* **Matriz de Privacidade e OPSEC:** Cada fonte catalogada é classificada com selos objetivos (`[PASSIVO]`, `[SEM LOGIN]`, `[API GRATUITA]`), permitindo saber de antemão se a consulta deixa rastros ou exige autenticação.
* **Playbooks de Triagem Defensiva:** Roteiros práticos passo a passo para investigar tentativas de *phishing*, validar empresas/CNPJs e reportar abusos aos provedores responsáveis.
* **Zero Dependências Externas:** Construído utilizando apenas a biblioteca padrão do Python, rodando nativamente em Windows, Kali Linux, Parrot OS e outras distribuições.

---

##  Para que foi criado?

O projeto nasceu com três objetivos práticos:

1. **Prevenção a Fraudes e Phishing:** Agilizar a identificação de domínios maliciosos (*typosquatting*), certificados recém-emitidos e infraestruturas descartáveis usadas em golpes digitais no Brasil.
2. **Apoio à Tomada de Decisão e Due Diligence:** Facilitar o acesso a bases públicas oficiais (Receita Federal, Registro.br, diários oficiais e órgãos reguladores) para verificação de legitimidade.
3. **Educação e Padronização em Blue Team:** Servir como ambiente de estudo prático sobre reconhecimento passivo, higiene operacional (OPSEC) e documentação técnica modular.

---

## 🗂️ Estrutura do Repositório

~~~text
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
~~~

---

## ⚡ Instalação e Uso Rápido

### Pré-requisitos
* **Python 3.10 ou superior** instalado (nenhum pacote `pip` externo é necessário).

### Clonando o projeto
~~~bash
git clone https://github.com/SEU-USUARIO/scyther.git
cd scyther
~~~

### Comandos principais

**1. Listar todas as fontes catalogadas (ou filtrar por categoria):**
~~~bash
python scyther.py list
python scyther.py list --category dominios-dns
~~~

**2. Buscar ferramentas por palavra-chave ou tag:**
~~~bash
python scyther.py search phishing
python scyther.py search cnpj
~~~

**3. Gerar links de investigação passiva para um domínio suspeito:**
~~~bash
python scyther.py target https://exemplo-suspeito.xyz/login
~~~
> *O Scyther sanitiza a URL automaticamente (removendo protocolos e caminhos) e exibe os links prontos para consulta em fontes de inteligência sem interagir com o host alvo.*

---

## ⚖️ Aviso Legal, Conformidade e Isenção de Responsabilidade

> **Leia atentamente antes de utilizar este repositório ou qualquer ferramenta aqui referenciada.**

### 1. Finalidade Estritamente Educacional e Defensiva
O **Scyther** reúne exclusivamente referências a **fontes públicas de acesso aberto** e ferramentas legítimas voltadas para auditoria defensiva, *Threat Intelligence*, resposta a incidentes, pesquisa acadêmica e prevenção a fraudes. **Este projeto não contém, não distribui e não incentiva o uso de exploits, malwares, ferramentas de invasão ou técnicas de coleta não autorizada.**

### 2. Conformidade com a Legislação Brasileira (LGPD e Marco Civil)
Todas as fontes catalogadas operam sobre dados publicamente disponíveis na internet. O uso das informações obtidas por meio dessas plataformas deve respeitar rigorosamente:
* **Lei Geral de Proteção de Dados Pessoais — LGPD (Lei nº 13.709/2018):** É vedado o tratamento, armazenamento indevido, comercialização ou cruzamento de dados pessoais para fins ilícitos, discriminatórios ou sem base legal adequada.
* **Marco Civil da Internet (Lei nº 12.965/2014)** e **Lei Carolina Dieckmann (Lei nº 12.737/2012):** Qualquer tentativa de acesso não autorizado a dispositivos, sistemas ou contas de terceiros constitui crime previsto no Código Penal Brasileiro.

### 3. Exclusão de Responsabilidade do Desenvolvedor
* O autor e os eventuais colaboradores deste projeto **não se responsabilizam** pelo uso indevido, ilegal ou antiético das informações, scripts ou links de terceiros catalogados neste repositório.
* Todo usuário é **integral e exclusivamente responsável** por suas próprias ações e pela conformidade legal das consultas realizadas em sua jurisdição.
* O Scyther não possui vínculo oficial com os órgãos governamentais, empresas ou plataformas externas listadas em sua base de dados; a disponibilidade e os termos de uso de cada serviço pertencem aos seus respectivos mantenedores.

---

## 🛡️ Boas Práticas de OPSEC ao Investigar

Ao analisar links suspeitos ou infraestruturas desconhecidas, siga sempre princípios básicos de segurança operacional:
* **Nunca acesse URLs suspeitas diretamente** pelo seu navegador principal ou rede doméstica sem isolamento (use sandboxes como *urlscan.io* ou ambientes virtualizados descartáveis).
* **Priorize consultas passivas** (WHOIS, histórico de DNS, transparência de certificados) antes de qualquer interação direta com o servidor investigado.
* **Documente evidências com responsabilidade** caso precise acionar equipes de abuso (*Abuse Contacts*) ou autoridades competentes.

---

##  Contribuições

Sugestões de novas fontes públicas, melhorias na CLI ou novos playbooks defensivos são bem-vindos. Para manter a integridade do projeto:
* Não envie links para serviços pagos fechados sem opção gratuita, repositórios de dados vazados brutos ou ferramentas ofensivas de intrusão.
* Toda nova entrada em `data/resources.json` deve incluir descrição clara, tags e classificação precisa de `opsec`.

---

## 📄 Licença

Distribuído sob a licença **MIT**. Consulte o arquivo `LICENSE` para mais detalhes.
