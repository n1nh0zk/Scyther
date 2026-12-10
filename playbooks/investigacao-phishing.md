# Playbook: Investigação Defensiva de Phishing e Domínios Suspeitos

> **Objetivo:** Analisar um link, domínio ou mensagem suspeita de forma segura e passiva, reunindo evidências técnicas para bloquear o acesso e acionar as equipes de abuso (*Abuse Contacts*).

---

## 🛡️ Regra de Ouro Antes de Começar (OPSEC)

* **Não abra o link diretamente** no seu navegador principal, celular pessoal ou rede doméstica.
* Copie apenas o **domínio ou URL** para análise e utilize ferramentas passivas ou sandboxes isoladas.
* Não informe dados pessoais, credenciais ou códigos em nenhuma página sob suspeita.

---

## 🔍 Passo 1: Sanitizar e Extrair o Alvo

Se você recebeu um link completo como `https://seguranca-conta-exemplo.xyz/login?id=123`, isole apenas o domínio (`seguranca-conta-exemplo.xyz`).

Com o **Scyther**, você pode gerar os links de consulta passiva sem disparar requisições diretas ao alvo:

~~~bash
python scyther.py target seguranca-conta-exemplo.xyz
~~~

---

## 🌐 Passo 2: Analisar Domínio, DNS e Idade do Registro

Golpes de *phishing* costumam usar domínios recém-registrados, *typosquatting* (troca de letras, hífens extras ou extensões incomuns) e infraestrutura descartável.

1. **Registro e titularidade:** Consulte o domínio no WHOIS / RDAP (e no **Registro.br**, caso seja `.br`) para observar data de criação, servidores DNS e status.
2. **Histórico de DNS e subdomínios:** Verifique registros `A`, `AAAA`, `MX` e `TXT` para identificar onde o domínio aponta e se há estrutura de e-mail ou redirecionamento.
3. **Sinal de alerta:** Domínio criado há poucas horas ou dias imitando marca, banco, órgão público ou transportadora conhecida.

---

## 🔐 Passo 3: Checar Certificados SSL/TLS (`crt.sh`)

Ter cadeado ou certificado SSL **não significa que o site é confiável** — hoje qualquer domínio pode obter certificado gratuito rapidamente.

* Consulte os certificados emitidos para o domínio e seus subdomínios.
* Observe a **data de emissão do certificado** e se há subdomínios estranhos (ex.: `login-seguro.dominio.xyz`, `rastrear.dominio.xyz`).

---

## 🧪 Passo 4: Inspeção em Sandbox e Reputação

Antes de decidir se o domínio é malicioso ou falso positivo:

* Consulte bases de reputação e análise de URL (como `urlscan.io` e `VirusTotal`) para verificar detecções, cadeias de redirecionamento, ASN/hospedagem e capturas anteriores.
* Se o site imita uma marca real, compare o domínio exato com o site oficial digitado manualmente no navegador.

---

## 🚨 Passo 5: Coleta de Evidências e Denúncia (`Takedown`)

Quando o golpe for confirmado, registre um resumo simples com:
* Domínio/URL completa e data/hora da observação;
* Provedor de hospedagem / CDN / registrador identificado;
* Prints ou relatórios gerados nas ferramentas passivas (sem expor dados pessoais de vítimas).

Em seguida, abra uma denúncia nos canais adequados listados em [`docs/abuse-contacts.md`](../docs/abuse-contacts.md) (registrador do domínio, provedor de DNS/CDN, CERT.br ou plataformas onde o link foi divulgado).

---

## ✅ Checklist Rápido de Triagem

- [ ] Link não foi aberto diretamente em ambiente não isolado
- [ ] Domínio sanitizado e consultado de forma passiva
- [ ] Data de criação do domínio e emissão de SSL verificadas
- [ ] Reputação e redirecionamentos checados
- [ ] Evidências reunidas para bloqueio ou denúncia de abuso
