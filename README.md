# FeeProof - fee receipts nobody can lose

Students lose paper fee slips, and at clearance after 8 semesters the bank and university cannot find their copies. FeeProof stores a tamper-proof fingerprint (hash) of every receipt on the Avalanche Fuji testnet, so payments can always be verified.

## What is inside
| File | Purpose |
|---|---|
| `index.html` | The whole web app (admin, student records, clearance report, verify) |
| `config.js` | Holds your deployed contract address |
| `contracts/FeeProof.sol` | Smart contract |
| `scripts/deploy.js`, `hardhat.config.js`, `package.json` | Optional: deploy from the terminal instead of Remix |
| `PITCH.md`, `DEMO_SCRIPT.md` | Hackathon pitch and demo steps |

## Network details (Avalanche Fuji C-Chain)
Chain ID 43113, RPC https://api.avax-test.network/ext/bc/C/rpc, symbol AVAX, explorer https://testnet.snowtrace.io

## Step 1: Deploy the contract (choose ONE way)
**A. Remix (easiest):** open remix.ethereum.org, paste `contracts/FeeProof.sol`, compile (EVM version cancun), choose Environment -> Browser Extension -> MetaMask (Fuji), press Deploy, copy the contract address.

**B. Hardhat (terminal):**
1. Install Node.js, then run `npm install`.
2. Copy `.env.example` to `.env` and put the private key of a **throwaway test wallet** in it. Never use a wallet with real money, and never share or commit `.env`.
3. Get test AVAX from the Core faucet (core.app/tools/testnet-faucet).
4. Run `npm run deploy:fuji`. It prints the address and writes it into `config.js`.

## Step 2: Set the address
Open `config.js` and paste the address between the quotes (Hardhat does this for you). You can also paste it in the box at the top of the app.

## Step 3: Run locally
Run `python -m http.server 8000` in this folder, then open http://localhost:8000 in the Chrome profile that has MetaMask. Do not double-click `index.html`.

## Step 4: Put it online (optional)
Make sure `config.js` has your address, then use any static host:
- **Netlify:** go to app.netlify.com/drop and drag this whole folder in.
- **GitHub Pages:** push the folder to a GitHub repo, then Settings -> Pages -> deploy from the main branch.
- **Vercel:** import the repo; no build settings are needed.

MetaMask works on https sites. Only the admin wallet (the one that deployed the contract) can add receipts.

## How the hash works
`receiptString = studentId|semester|feeType|amount|date`, then `keccak256` of that text. Verifying recomputes the same hash and asks the contract if it exists. Change one character and it no longer matches.

## Limits of this demo
Receipt details (names, amounts) are kept in the browser's localStorage, and only hashes go on-chain. A real system would use a database with student logins and bank integration. A visitor on a hosted copy will not see receipts you added on your own computer, so record your demo video from the browser where you added them.
