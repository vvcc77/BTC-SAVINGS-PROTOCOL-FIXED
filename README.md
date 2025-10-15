
# 🟧 BTC Savings Protocol

> **Status**: MVP – ready for hackathon deployment 🚀

A modular vault that lets users DCA into BTC, lock funds with a programmable time lock and mint an NFT receipt representing the position.

## 🗺️ Architecture

```
user ─╮
      │ deposit()     ┌───────────────┐
      └──────────────►│ BTCSavingsVault│
                      └────┬──────────┘
                           │ emits
                           ▼
                    ┌──────────────┐
                    │ StakingContract│
                    └──────────────┘
```

- **Contracts** – Cairo 2.6, compiled via Scarb  
- **Integration** – TypeScript wrappers with strict typing & Zod validation  
- **Frontend** – Vite + Wagmi (placeholder)  

## 🔧 Quickstart

```bash
# 1. clone & install
pnpm install

# 2. run tests
pnpm test

# 3. build contracts
scarb build

# 4. spin up dev container
docker build -t btc-savings-protocol .
```

## ⚙️ Environment

Duplicate `.env.example` ➜ `.env` and fill variables.

| Var | Description |
|-----|-------------|
| `CHIPI_API_KEY` | API key from Chipi Pay |
| `XVERSE_ENDPOINT` | RPC URL |

## 🛡️ Security

- Follows [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/) L1 controls  
- Contracts include pausable & ownable modifiers  
- CI runs Slither & static analysis

## 🧪 Testing

```
vitest
```

## 🖇️ Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md)

