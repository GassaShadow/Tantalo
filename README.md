<p align="center">
  <img src="sprites/spr_tittle/4f46f177-6107-44f9-a380-fe3f6d271d49.png" width="560" alt="Tântalo" />
</p>

<p align="center">
  <b>A coin-flip betting game against a stranger who never plays fair.</b><br>
  Made in GameMaker · GML · Portuguese (pt-BR)
</p>

---

## About

You arrive in a new town after a long journey, running from drought and hunger, and your pockets are almost empty. At a table on the street, a stranger with piercing eyes proposes a bet.

Every round you pick a coin from your purse and flip it. Each coin has its own odds and its own effect when it wins or loses. Win and the stranger pays you in coins; lose and the coin is gone. Spend your winnings in the shop on stranger coins, string together **10 wins** and the stranger stops playing nice: the boss round is a best-of-five where the first to **3 points** takes everything. Run out of coins and the run is over.

The name comes from Tantalus, the figure from Greek myth punished with a reward that is always just out of reach.

## How to play

- **Left click** the buttons to bet, open the shop and pick coins.
- Before every flip, a **timing bar** appears. **Right click** to stop the cursor inside the green zone and add a bonus to your odds for that flip.
- In the shop, click the coins in your purse to put them in the **payment pot**, then buy. Coins are both your bets and your money.
- You can also refuse the stranger's bet. Some would say that is the best ending.

## Coins

| Coin | Win chance | Cost | Effect |
| :-- | :-: | :-: | :-- |
| **Moeda Comum** (Common) | 50% | free | Win: +1 coin. Lose: the coin is lost. Every run starts with these. |
| **Moeda Viciada** (Loaded) | 70% | 5 | Same rules as the common coin, with better odds. |
| **Moeda da Ganância** (Greed) | 50% | 4 | Win: +2 coins. |
| **Moeda Escudo** (Shield) | 50% | 3 | Survives the first loss of the run. |
| **Moeda Ágil** (Agile) | 10% | 3 | Terrible odds, but hitting the timing bar gives **+80%** instead of +5%. |
| **???** | 80% | 6 | Great odds, but winning *destroys another coin* in your purse. Survives its first loss. |

The shop shows three random coins and rerolls after every bet.

## Under the hood

- **Game state machine**: a single `EstadoJogo` enum (`MENU`, `DIALOGO`, `TRANSICAO`, `LOJA`, `APOSTA`, `BOSS`, `GAMEOVER`) drives the manager object, with a pending state for transitions that wait for the coin animation.
- **Data-driven coins**: every coin is a `Coin` struct built by a factory function. Odds, cost, profit, sprite and tooltip text are data, and the special behaviour is a function stored in the struct (`apply_effect`) that returns whether the coin is consumed and how much it pays. Adding a coin means writing one factory, no changes to the bet logic.
- **Bet resolution**: `scr_resolve_bet` rolls against the coin's chance, applies its effect, updates the win streak or the boss score and checks for game over.
- **Timing bar (QTE)**: the bonus is added to the coin's chance only for that flip and restored right after, so it never sticks to the coin. Each coin can override the bonus amount.
- **Shop and payment**: three coins drawn with a Fisher–Yates shuffle, and a payment pot where you choose which coins to spend.
- **Inventory** with stacked slots, tooltips that read straight from the coin data, a small dialogue system for the intro and the ending, and particle systems for feedback.

## Running the project

1. Install **GameMaker** (project created with IDE 2024.14).
2. Clone the repository and open `JogoMoeda.yyp`.
3. Run the game. It starts in `rm_boot`.

## Credits

- Game design and programming: **Gabriel Sales Dorea (Gassa)** · [Portfolio](https://gassashadow.vercel.app) · [GitHub](https://github.com/GassaShadow)
- Art: **Gigiah** · [Portfolio](https://www.behance.net/giovanacabello)
- Narrative Designer: **Jesler Steviano**
- Sound effects: **Shapeforms Audio** (license in `datafiles/`).
