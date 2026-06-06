# 🌾 AgroSat — Alertas Climáticos via Satélite

> **Global Solution 2026.1 · FIAP · 3º Ano – Sistemas de Informação · Turma Fevereiro**
> Tema: Space Connect — Tecnologia Espacial Aplicada a Desafios Reais
> Disciplina: Desenvolvimento Cross Platform — Prof. Heider Pinholi Lopes
>
>
>
>        Equipe: Isaque Santana Paixão - RM558864
>         Karla Louise Famula de Melo - RM555733

---

## 📋 Resumo do Projeto

O **AgroSat** é uma solução mobile desenvolvida em Flutter como resposta ao desafio da Global Solution 2026.1 da FIAP, com tema **Space Connect — Tecnologia Espacial Aplicada a Desafios Reais**.

O projeto conecta a infraestrutura orbital existente — satélites da NASA, ESA e INPE — com um dos maiores problemas do agronegócio brasileiro: agricultores e comunidades rurais perdem safras inteiras por eventos climáticos que poderiam ser previstos, mas a informação não chega a tempo, especialmente em regiões sem internet.

---

## ❗ O Problema

Agricultores e comunidades rurais perdem muito com eventos climáticos que poderiam ser previstos — mas a informação não chega a tempo.

Eventos climáticos extremos causaram **R$ 287 bilhões** em perdas na agropecuária brasileira entre 2013 e 2022, segundo levantamento da Confederação Nacional de Municípios (CNM) com base no Sistema Integrado de Informações sobre Desastres do Ministério da Integração. As secas foram responsáveis por 87% desses prejuízos, com perdas em 6,8 milhões de hectares de lavouras — uma área equivalente à soma dos territórios do Rio de Janeiro e Alagoas.

Ao mesmo tempo, **74,7%** das propriedades rurais do Brasil não possuem cobertura integral de internet, o que torna inúteis a maioria dos aplicativos meteorológicos convencionais para esses produtores. Apenas 5 mil dos 5 milhões de estabelecimentos agropecuários do país são considerados digitais hoje.

Os dados existem. Os satélites monitoram o clima em tempo real. Mas essa informação não chega ao agricultor — especialmente em regiões sem internet.

> **Fontes:** CNM / Ministério da Integração (2023) · Banco do Brasil, Mapa de Conectividade Rural (2025) · Aegro / Summit Agro Estadão (2025)

---

## 💡 A Solução

O AgroSat processa dados dos satélites abaixo para gerar alertas climáticos personalizados por região com **24 a 72 horas de antecedência**:

| Satélite | Agência | Sensor | Cobertura |
|---|---|---|---|
| GOES-16 | NOAA (EUA) | Imageamento atmosférico contínuo | América do Sul inteira |
| CBERS-4A | INPE / CNSA (Brasil/China) | Câmera multiespectral WFI | Brasil completo |
| Sentinel-1 | ESA (Europa) | Radar SAR banda C | Sul e Sudeste |
| Sentinel-2 | ESA (Europa) | Óptico multiespectral | Sul e Sudeste |
| Terra / Aqua | NASA (EUA) | MODIS — temperatura e vegetação | Global |
| SMAP | NASA (EUA) | Umidade do solo | Global |

O aplicativo foi projetado para funcionar mesmo sem conexão com a internet, podendo enviar alertas via SMS para garantir que a informação chegue ao campo.

---

## 🌍 Contexto Espacial

A solução está diretamente alinhada ao desafio **Space Connect** da FIAP, que propõe o uso de tecnologia espacial para resolver problemas reais aqui na Terra.

Satélites como o GOES-16 (geoestacionário, monitoramento contínuo), o CBERS-4A (parceria Brasil-China, cobertura nacional) e os Sentinel da ESA já estão em órbita coletando dados sobre o clima, a vegetação e a umidade do solo brasileiros. A Carta Internacional Space and Major Disasters já utiliza dados satelitais para resposta rápida a desastres — o AgroSat aplica o mesmo princípio de forma preventiva, entregando a informação antes do evento ocorrer.

---

## 📊 Impacto Esperado

Com alertas antecipados e acessíveis, o produtor rural pode tomar decisões preventivas — cobrindo culturas, ajustando a irrigação ou adiando pulverizações — reduzindo significativamente as perdas por eventos climáticos previsíveis.

| Indicador | Valor |
|---|---|
| Perdas agropecuárias evitáveis por ano | R$ 287 bi (2013–2022) |
| Propriedades rurais sem internet integral | 74,7% |
| Estabelecimentos agropecuários no Brasil | 5 milhões |
| Antecedência dos alertas | 24 a 72 horas |
| Satélites monitorando o Brasil | 6 em operação |

---

## ⚙️ Funcionalidades

- Listagem de alertas climáticos ativos por tipo e severidade (geada, seca, granizo, chuva intensa, vento forte, calor extremo)
- Cadastro de propriedade rural com seleção de estado, cultura e tipo de alerta preferido
- Busca e filtro de regiões monitoradas por nome, estado ou cultura
- Monitoramento de 6 satélites reais com status online e horário da última passagem
- Oráculo Climático com simulação de consulta aos satélites usando `dart:math` e `async/await`
- Toggle para ativar alertas via SMS (funciona sem internet)

---

## 🚀 Como Rodar

### Pré-requisitos

- Flutter SDK 3.x instalado → [flutter.dev](https://flutter.dev/docs/get-started/install)
- Android Studio ou VS Code com extensão Flutter
- Dispositivo Android físico ou emulador (Android 6.0+)


<<<<<<< HEAD
=======
```bash
# 1. Entre na pasta do projeto
cd agrosat

# 2. Instale as dependências
flutter pub get

# 3. Execute o app
flutter run

# 4. Gerar APK
flutter build apk --release
# APK em: build/app/outputs/flutter-apk/app-release.apk
```

### Verificar instalação

```bash
flutter doctor
```

---

## 📱 Telas do Aplicativo

### Tela 1 — Splash
![Splash](screenshots/1.png)

### Tela 2 — Introdução (Bem-vindo)
![Intro](screenshots/2.png)

### Tela 3 — Central AgroSat (Home)
![Home](screenshots/3.png)

### Tela 4 — Alertas Climáticos
![Alertas](screenshots/4.png)

### Tela 5 — Registrar Propriedade
![Formulário](screenshots/5.png)

### Tela 6 — Regiões Monitoradas
![Regiões](screenshots/6.png)

### Tela 7 — Satélites Ativos
![Satélites](screenshots/7.png)

### Tela 8 — Oráculo Climático (Estado Inicial)
![Oráculo Inicial](screenshots/8.png)

### Tela 9 — Oráculo Climático (Resultado)
![Oráculo Resultado](screenshots/9.png)
## 📡 Fontes dos Dados

| Dado | Fonte |
|---|---|
| R$ 287 bi em perdas agropecuárias 2013–2022 | CNM / Ministério da Integração, mai/2023 |
| 74,7% das propriedades sem internet integral | Banco do Brasil, Mapa de Conectividade Rural, 2025 |
| -3,2% no PIB agropecuário em 2024 | IBGE, mar/2025 |
| R$ 3,2 trilhões — PIB do agronegócio 2025 | CEPEA / CNA |
| Apenas 5 mil estabelecimentos digitais | Aegro / Summit Agro Estadão, nov/2025 |
| R$ 8,5 bi em perdas no RS em 2024 | OMM / ONU News, mar/2025 |


---
>>>>>>> 0f6058a411f9027a5abb2b90ec6a7c4578567a60


*AgroSat — Do espaço para o campo.*
