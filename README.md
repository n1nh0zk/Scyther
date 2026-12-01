## Scyther | 🦗


### Por que o Scyther foi criado?

A maioria dos scripts de *debloat* disponíveis atualmente age como uma "caixa-preta": aplicam dezenas de alterações agressivas no registro de uma só vez, sem verificar a saúde do sistema antes e sem oferecer um caminho seguro para desfazer as mudanças caso algo dê errado.

O **Scyther** nasceu para ser uma alternativa **modular, transparente e segura** para otimizar o Windows, baseando-se em quatro pilares:

* **Transparência Total:** Nenhuma remoção fica escondida no código. Tudo o que pode ser removido ou alterado está documentado em arquivos JSON limpos e auditáveis (`config/`).
* **Segurança em Primeiro Lugar:** Antes de aplicar qualquer ajuste, o Scyther verifica a integridade do sistema (`HealthCheck`) e cria pontos de restauração automáticos com suporte a reversão (`Rollback`).
* **Otimização Sob Medida:** Em vez de uma solução única e destrutiva, oferece perfis específicos para cada necessidade — desde trabalho seguro (`Safe/Work`) até máximo desempenho (`Gaming Performance`) ou apenas limpeza (`CleanOnly`).
* **Previsibilidade e Auditoria:** Permite simular alterações antes de aplicá-las (`-DryRun`) e gera relatórios detalhados de tudo o que foi modificado (`logs/`).

### Status do Projeto & Roadmap | 🏗️

> **Nota:** O Scyther encontra-se atualmente na fase de **arquitetura e planejamento**. O código-fonte dos módulos está sendo desenvolvido seguindo os pilares abaixo.

- [x] **Fase 1: Arquitetura & Design** (Estrutura modular, definição de perfis e esquemas JSON)
- [ ] **Fase 2: Core & Segurança** (Implementação do `HealthCheck.psm1` e `Rollback.psm1`)
- [ ] **Fase 3: Limpeza & Poda** (Desenvolvimento do `Cleaner.psm1` e `Debloater.psm1` com suporte a `-DryRun`)
- [ ] **Fase 4: CLI & Interface** (Menu interativo no `scyther.ps1` e geração de `logs/`)
- [ ] **Fase 5: Testes & Release v1.0** (Validação em VMs Windows 10/11)

## Perfis de Otimização (`config/profiles.json`)

O Scyther não aplica alterações genéricas. Você escolhe o nível de intervenção de acordo com o uso da sua máquina:

| Perfil | Foco Principal | Remoção de Apps (UWP) | Ajustes de Registro & Serviços | Nível de Risco |
| :--- | :--- | :--- | :--- | :--- |
| **`CleanOnly`** | Manutenção & Espaço | ❌ Nenhuma | ❌ Nenhum | 🟢 **Zero** |
| **`Safe/Work`** | Produtividade & Estabilidade | 🟡 Leve (Apenas *bloatware* óbvio) | 🟡 Moderado (Telemetria básica) | 🟢 **Muito Baixo** |
| **`Gaming Performance`** | Máximo FPS & Baixa Latência | 🔴 Agressiva (Mantém apenas o essencial) | 🔴 Avançado (Foco total em hardware) | 🟡 **Moderado (Reversível)** |

---

### Detalhamento dos Perfis

#### 1. `CleanOnly`
Ideal para quem **não quer alterar configurações do Windows**, mas precisa liberar espaço em disco e resolver lentidões causadas por acúmulo de lixo digital.
* **O que faz:** Limpa arquivos temporários do usuário e do sistema (`%TEMP%`, `Prefetch`), esvazia caches de atualizações antigas do Windows Update, limpa o cache de DNS e remove logs obsoletos.
* **O que mantém:** Todos os aplicativos instalados, serviços e configurações visuais permanecem intactos.

#### 2. `Safe/Work`
Projetado para **computadores de uso diário, estudo ou trabalho corporativo**, onde a estabilidade e a compatibilidade com periféricos e softwares são prioridades.
* **O que faz:**
  * Remove apenas aplicativos pré-instalados claramente dispensáveis (jogos promocionais, notícias, clima, dicas).
  * Reduz a coleta de telemetria diagnóstica da Microsoft e desativa anúncios/sugestões no Menu Iniciar.
  * Desativa tarefas agendadas de rastreamento em segundo plano.
* **O que mantém:** Microsoft Store, Calculadora, Ferramenta de Captura, suporte a impressoras, Bluetooth, Xbox Game Bar (útil para gravação de tela) e recursos de rede/VPN.

#### 3. `Gaming Performance`
Voltado para **máquinas focadas em jogos, renderização ou hardware mais modesto**, onde cada megabyte de RAM e ciclo de CPU fazem diferença.
* **O que faz:**
  * Aplica tudo do perfil `Safe/Work`.
  * Remove pacotes UWP pesados que rodam em segundo plano (Cortana, Widgets, OneDrive, apps de mídia nativos não essenciais).
  * Desativa serviços secundários que consomem recursos (indexação excessiva de busca, telemetria avançada, diagnósticos de experiência do usuário).
  * Ajusta prioridades de agendamento do processador e plano de energia para **Alto Desempenho**, reduzindo *stuttering* e latência de entrada.
* **Aviso:** Como realiza cortes mais profundos, o Scyther aciona obrigatoriamente o módulo `Rollback.psm1` antes da execução para garantir que você possa restaurar qualquer recurso caso sinta falta.

## Arquitetura do Projeto | 🔧

O Scyther foi projetado de forma **modular**, separando a lógica de execução, as regras de configuração e os mecanismos de segurança:

```text
scyther/
├── scyther.ps1              # Ponto de entrada principal (CLI + Menu interativo)
├── config/
│   ├── bloatware.json       # Lista transparente e auditável de pacotes removíveis
│   └── profiles.json        # Definição das regras de cada perfil (CleanOnly, Safe/Work, Gamer)
├── modules/
│   ├── HealthCheck.psm1     # Diagnóstico prévio (saúde SMART do disco, RAM e integridade do SO)
│   ├── Cleaner.psm1         # Limpeza segura de temporários, caches e DNS (suporte a -DryRun)
│   ├── Debloater.psm1       # Remoção cirúrgica de apps UWP e ajustes de registro por perfil
│   └── Rollback.psm1        # Criação automática de ponto de restauração e reversão de chaves
├── logs/                    # Relatórios detalhados de execução e histórico de alterações
└── README.md
```

### Papel de Cada Camada
* **`scyther.ps1` (Orquestrador):** Gerencia a interface no terminal, recebe parâmetros via linha de comando (como `-Profile` e `-DryRun`) e coordena a ordem segura de execução dos módulos.
* **`config/` (Regras Auditáveis):** Isola os dados do código. Qualquer usuário pode abrir os arquivos `.json` antes de rodar o script para conferir exatamente quais chaves e pacotes serão afetados.
* **`modules/` (Motor Modular):** Divide as responsabilidades em arquivos `.psm1` independentes, facilitando a manutenção, os testes unitários e a leitura do código.
* **`logs/` (Rastreabilidade):** Registra cada ação executada com data, hora e status, garantindo transparência total após o término do processo.

## Como Instalar?

> **Requisitos:** Windows 10 ou Windows 11 (x64) e **PowerShell 5.1+** aberto como **Administrador**.

### Instalação
1. Abra o **PowerShell como Administrador**.
2. Cole o comando abaixo e pressione `Enter`:

```powershell
irm "[https://raw.githubusercontent.com/n1nh0zk/scyther/main/install.ps1](https://raw.githubusercontent.com/n1nh0zk/scyther/main/install.ps1)" | iex

🚨 | Antes de executar, você pode inspecionar o código completo do instalador no arquivo install.ps1. Para desinstalar e remover o comando scyther a qualquer momento, execute scyther -Uninstall.

## Comandos Básicos

Após a instalação, basta digitar scyther em qualquer janela do terminal:

scyther                           # Abre o menu interativo
scyther -Profile SafeWork -DryRun # Simula as mudanças sem alterar o PC
scyther -Profile CleanOnly        # Apenas limpa temporários e cache
scyther -Rollback                 # Desfaz as alterações aplicadas

 
