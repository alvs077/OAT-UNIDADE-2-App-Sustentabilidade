# 🌱 EcoHábitos

**Aplicativo de Hábitos Sustentáveis** — Registre, acompanhe e pratique hábitos ecológicos no dia a dia, com cálculo de impacto ambiental em tempo real.

> 📱 Projeto desenvolvido como OAT da Unidade 2 — Desenvolvimento Mobile Híbrido (Flutter)

---

## 🌍 O Problema

A sustentabilidade é um dos maiores desafios do nosso tempo. Muitas pessoas querem adotar hábitos mais ecológicos, mas não sabem por onde começar ou não conseguem manter a constância. Falta uma forma simples de registrar e visualizar o impacto positivo que pequenas atitudes do dia a dia podem gerar.

## 💡 A Solução

O **EcoHábitos** é um app que permite cadastrar hábitos sustentáveis em diversas categorias (energia, água, resíduos, transporte, consumo e alimentação), marcar os que foram praticados e acompanhar o impacto ambiental acumulado em **kg de CO₂ economizados**. Com uma interface limpa e motivadora, o app transforma a sustentabilidade em algo tangível e gratificante.

---

## ✨ Funcionalidades

| Funcionalidade | Descrição |
|---|---|
| ➕ **Adicionar hábitos** | Cadastre hábitos sustentáveis com nome e categoria |
| ✅ **Concluir hábitos** | Marque os hábitos praticados no dia |
| 🗑️ **Remover hábitos** | Arraste para o lado para remover (com opção de desfazer) |
| 💾 **Persistência** | Dados salvos localmente — continuam ao fechar e reabrir o app |
| 📊 **Tela de Estatísticas** | Segunda tela com resumo do impacto ambiental |
| 🌱 **Dica do Dia** | Dicas sustentáveis que mudam a cada dia da semana |
| 🧮 **Cálculo de CO₂** | Estimativa de kg de CO₂ economizados por hábito praticado |
| 🎯 **Meta Semanal** | Objetivo de praticar pelo menos 7 hábitos por semana |
| 🌳 **Equivalências** | Converte o impacto em árvores plantadas, km de carro evitados e litros de água salvos |

---

## 🗂️ Categorias de Hábitos

| Categoria | Ícone | Impacto (kg CO₂) |
|---|---|---|
| Energia | ⚡ | 0.8 |
| Água | 💧 | 0.3 |
| Resíduos | ♻️ | 0.5 |
| Transporte | 🚲 | 1.2 |
| Consumo | 🛍️ | 0.6 |
| Alimentação | 🌿 | 0.9 |

---

## 🏗️ Estrutura do Projeto

```
lib/
├── main.dart                          # Ponto de entrada e tema do app
├── models/
│   └── habito.dart                    # Modelo de dados (toJson / fromJson)
├── screens/
│   ├── home_screen.dart               # Tela principal com lista de hábitos
│   └── estatisticas_screen.dart       # Segunda tela com estatísticas de impacto
└── services/
    └── persistencia_service.dart      # Serviço de salvamento/carregamento (SharedPreferences)
```

---

## 💾 Como Funciona a Persistência

O app usa **SharedPreferences** para salvar os dados localmente no dispositivo:

1. **Salvar** — Quando a lista é modificada (adicionar, concluir ou remover), cada hábito é convertido para JSON com `toJson()` e a lista inteira é salva como uma string no SharedPreferences.
2. **Carregar** — Ao abrir o app, a string JSON é lida do SharedPreferences, decodificada de volta para objetos `Habito` com `fromJson()`, e exibida na tela.
3. **Os dados persistem** mesmo após fechar completamente o aplicativo.

---

## 🚀 Como Rodar o Projeto

```bash
# Clone o repositório
git clone https://github.com/alvs077/OAT-UNIDADE-2-App-Sustentabilidade.git

# Entre na pasta
cd OAT-UNIDADE-2-App-Sustentabilidade

# Instale as dependências
flutter pub get

# Rode no emulador ou dispositivo conectado
flutter run

# Para gerar o APK
flutter build apk
```

---

## 📲 Como Instalar o APK

1. Transfira o arquivo `app-release.apk` para o celular Android (via USB, WhatsApp, Drive, etc.)
2. No celular, vá em **Configurações > Segurança** e habilite **Fontes desconhecidas**
3. Abra o arquivo `.apk` e toque em **Instalar**
4. Pronto! O app **EcoHábitos** estará disponível na sua gaveta de aplicativos

---

## 🛠️ Tecnologias Utilizadas

- **Flutter** — Framework de desenvolvimento mobile híbrido
- **Dart** — Linguagem de programação
- **SharedPreferences** — Persistência local de dados
- **Material Design 3** — Interface moderna e responsiva

---

## 📄 Licença

Projeto acadêmico desenvolvido para a disciplina de Desenvolvimento Mobile Híbrido.
