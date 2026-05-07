# TicketToken DApp

A Web3 decentralised ticketing application built with Solidity and ethers.js v6, running on the **Ethereum Sepolia Testnet**.

---

## Files

| File | Purpose |
|---|---|
| `TicketToken.sol` | Solidity ERC-20 smart contract |
| `app.js` | Shared ethers.js helpers and contract ABI |
| `style.css` | Global dark-theme stylesheet |
| `index.html` | Landing page |
| `wallet.html` | Generate a new Ethereum wallet |
| `balance.html` | Check ETH and TKT balance of any address |
| `buy.html` | Buy a TKT ticket via MetaMask |
| `transfer.html` | Return a TKT ticket and receive ETH refund |

---

## 1. Deploy the Smart Contract (Remix IDE)

1. Open [https://remix.ethereum.org](https://remix.ethereum.org)
2. Create a new file called `TicketToken.sol` and paste the contents of `TicketToken.sol` from this project.
3. Go to the **Solidity Compiler** tab:
   - Set compiler version to **0.8.20** or later.
   - Enable **Optimisation** (optional, 200 runs).
   - Click **Compile TicketToken.sol**.
4. Go to the **Deploy & Run Transactions** tab:
   - Set **Environment** to **Injected Provider – MetaMask** (make sure MetaMask is on **Sepolia**).
   - Under **Deploy**, expand the constructor arguments:
     - `name`: `TicketToken`
     - `symbol`: `TKT`
     - `totalSupply`: `1000` (creates 1,000 whole tokens)
     - `ticketPriceInWei`: e.g. `10000000000000000` (= 0.01 ETH)
   - Click **Deploy** and confirm in MetaMask.
5. Once deployed, copy the **contract address** shown in the Deployed Contracts panel.

---

## 2. Update CONTRACT_ADDRESS in app.js

Open `app.js` and replace the placeholder on line 2:

```js
// Before
const CONTRACT_ADDRESS = "YOUR_CONTRACT_ADDRESS_HERE";

// After
const CONTRACT_ADDRESS = "0xYourDeployedContractAddressHere";
```

The same placeholder comment (`<!-- REPLACE WITH YOUR CONTRACT ADDRESS -->`) marks this line in the source.

---

## 3. Run with VS Code Live Server

1. Install the **Live Server** extension in VS Code (by Ritwick Dey).
2. Open the project folder in VS Code.
3. Right-click `index.html` and select **Open with Live Server**.
4. The DApp opens at `http://127.0.0.1:5500/index.html` (port may vary).

> All pages work standalone — no build step, no npm, no bundler required.

---

## 4. Using the DApp

### Wallet page
- Click **Generate New Wallet** to create a fresh Ethereum keypair in-browser.
- Download the JSON file for safekeeping.
- Fund the address with Sepolia ETH from a faucet before transacting.

### Balance page
- Paste any Sepolia address and click **Check Balance** to see its ETH and TKT holdings.

### Buy page
- Connect MetaMask (must be on Sepolia).
- Click **Buy Ticket** to call `buyTicket()` on the contract, sending the required ETH.

### Return page
- Connect MetaMask.
- Click **Return Ticket** to call `returnTicket()`, which sends your TKT back to the owner and refunds the ETH price.

---

## Sepolia Resources

- Faucet: [https://sepoliafaucet.com](https://sepoliafaucet.com)
- Explorer: [https://sepolia.etherscan.io](https://sepolia.etherscan.io)
- Remix IDE: [https://remix.ethereum.org](https://remix.ethereum.org)
