# Diretório de Abuse Contacts e Canais de Denúncia (Brasil e Global)

> **Objetivo:** Centralizar os canais oficiais para reportar domínios maliciosos, páginas de *phishing*, bots fraudulentos e infraestruturas usadas em golpes digitais, apoiando o processo de bloqueio e *takedown*.

---

## 🇧🇷 Canais Nacionais (Brasil)

| Órgão / Entidade | Escopo de Atuação | Canal Oficial |
| :--- | :--- | :--- |
| **CERT.br (NIC.br)** | Notificação de incidentes de segurança envolvendo redes e domínios brasileiros (phishing, malware, varreduras) | `cert@cert.br` / [cert.br/notificacoes](https://www.cert.br/notificacoes/) |
| **Registro.br** | Denúncia de abuso ou uso malicioso envolvendo domínios `.br` (após identificar o responsável técnico/provedor) | [registro.br/contato](https://registro.br/contato/) |
| **SaferNet Brasil** | Central Nacional de Denúncias de Crimes Cibernéticos (violações de direitos humanos e crimes online) | [new.safernet.org.br/denuncie](https://new.safernet.org.br/denuncie) |
| **Polícia Civil / Delegacia Virtual** | Registro formal de Boletim de Ocorrência (estelionato digital, fraude, invasão de dispositivo) | Portal da Delegacia Virtual do respectivo Estado |
| **Banco Central (BCB)** | Consulta de instituições autorizadas e registro de reclamações envolvendo instituições financeiras/Pix | [bcb.gov.br](https://www.bcb.gov.br/) |

---

## 🌐 Provedores de Infraestrutura, CDN e Registradores Internacionais

Antes de enviar uma denúncia, identifique quem hospeda o conteúdo ou gerencia o DNS (via WHOIS, `urlscan.io` ou histórico de DNS) para acionar o provedor correto:

| Provedor / Plataforma | Tipo de Serviço | Canal de Abuse |
| :--- | :--- | :--- |
| **Cloudflare** | CDN, Proxy Reverso e DNS | [abuse.cloudflare.com](https://abuse.cloudflare.com/) |
| **Vercel** | Hospedagem Web / Front-end | [vercel.com/abuse](https://vercel.com/abuse) |
| **Netlify** | Hospedagem Web / Páginas Estáticas | `fraud@netlify.com` / [netlify.com/support](https://www.netlify.com/support/) |
| **GitHub** | Repositórios e GitHub Pages | [support.github.com/contact/report-abuse](https://support.github.com/contact/report-abuse) |
| **Namecheap** | Registrador de Domínios e Hospedagem | [namecheap.com/support/knowledgebase/article.aspx/9196](https://www.namecheap.com/support/knowledgebase/article.aspx/9196/5/how-and-where-can-i-file-abuse-complaints/) |
| **GoDaddy** | Registrador de Domínios e Hospedagem | [supportcenter.godaddy.com/AbuseReport](https://supportcenter.godaddy.com/AbuseReport) |
| **Tucows / OpenSRS** | Registrador de Domínios | [tucowsdomains.com/report-abuse](https://tucowsdomains.com/report-abuse/) |
| **Telegram** | Bots, canais e perfis usados em golpes | `abuse@telegram.org` / `@notoscam` (no app) |

---

## 📋 Boas Práticas ao Enviar um Reporte de Abuso

Para aumentar a chance de resposta rápida da equipe de *Trust & Safety* do provedor:

1. **Vá direto ao ponto no assunto:** Ex.: `Phishing Report - Impersonating [Marca/Órgão] - [dominio-suspeito.xyz]`.
2. **Inclua evidências técnicas objetivas:**
   * URL completa (escreva desarmada no texto, ex.: `hxxps://exemplo[.]xyz/login`, para não disparar filtros automáticos de spam);
   * Data e hora em UTC;
   * Link de análise pública (ex.: relatório do `urlscan.io` ou `VirusTotal`);
   * Endereço IP ou registro DNS observado no momento da coleta.
3. **Não anexe arquivos maliciosos brutos** sem compactação com senha padrão (`infected`) ou sem seguir as instruções específicas do provedor.
