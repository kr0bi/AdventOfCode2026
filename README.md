# Advent of Code 2026

Soluzioni in **Haskell** per [Advent of Code 2026](https://adventofcode.com/2026).

## Struttura del progetto

Ogni giorno ha una propria cartella (`01_day/`, `02_day/`, ...) contenente il file sorgente `Main.hs`:

```text
.
├── 01_day/
│   └── Main.hs
└── README.md
```

## Prerequisiti

- [GHC](https://www.haskell.org/ghc/) (`ghc` / `runghc`)

## Esecuzione

Entra nella cartella del giorno desiderato (con il relativo `input.txt`) ed esegui con `runghc`:

```bash
cd 01_day
runghc Main.hs
```

Oppure compila ed esegui il binario:

```bash
cd 01_day
ghc -O2 Main.hs
./Main
```

## Giorni

| Giorno | Codice | Note |
| :--- | :--- | :--- |
| Day 01 | [01_day/Main.hs](01_day/Main.hs) | Conteggio frequenze con `Data.IntMap.Strict` e calcolo dei 3 valori più/meno frequenti |
