// Deploys FeeProof to Avalanche Fuji and writes the address into config.js
const hre = require("hardhat");
const fs = require("fs");

async function main() {
  const Factory = await hre.ethers.getContractFactory("FeeProof");
  const contract = await Factory.deploy();
  await contract.waitForDeployment();
  const address = await contract.getAddress();
  console.log("FeeProof deployed to:", address);
  fs.writeFileSync("config.js", `window.FEEPROOF_ADDRESS = "${address}";\n`);
  console.log("config.js updated.");
  console.log("Explorer: https://testnet.snowtrace.io/address/" + address);
}

main().catch((e) => { console.error(e); process.exitCode = 1; });
