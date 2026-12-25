# 🎄 ChristmasTree

Um app SwiftUI que desenha uma árvore de Natal com luzes que piscam em cores aleatórias.

## Como funciona

- A árvore é um triângulo verde translúcido sobre um fundo preto.
- As lâmpadas (bulbs) são posicionadas sobre a árvore por `TreeLayout`.
- Continuamente, `TreeModel.blink()` sorteia quais lâmpadas mudam de cor, sempre escolhendo uma cor diferente da atual.
- Cores disponíveis: vermelho, verde, dourado, azul e branco.

## Estrutura do projeto

```
ChristmasTree/
├── App/
│   └── ChristmasTreeApp.swift      # Ponto de entrada do app
├── Model/
│   ├── Bulb.swift                  # Lâmpada: id, posição e cor
│   ├── ChristmasColor.swift        # Enum com as cores de Natal
│   ├── ColorPicking.swift          # Protocolo e implementação aleatória de sorteio de cor
│   ├── TreeLayout.swift            # Cálculo das posições das lâmpadas
│   └── TreeModel.swift             # Estado observável da árvore (@Observable)
└── View/
    ├── ContentView.swift           # Tela principal
    ├── BulbView.swift              # Visual de uma lâmpada
    ├── Triangle.swift              # Shape da árvore
    └── Extensions/
        └── ChristmasColor+Color.swift  # Mapeia ChristmasColor para Color do SwiftUI
```

Também há alvos de testes: `ChristmasTreeTests` e `ChristmasTreeUITests`.

## Requisitos

- Xcode 27.3
- Swift / SwiftUI

## Como executar

1. Abra o projeto `ChristmasTree.xcodeproj` no Xcode.
2. Selecione o scheme `ChristmasTree` e um simulador ou dispositivo.
3. Pressione `Cmd + R`.
## Arquitetura

O app segue uma separação simples entre modelo e view (MV). O sorteio de cores é injetado via o protocolo `ColorPicking`, o que permite substituir o comportamento aleatório por um determinístico nos testes.
