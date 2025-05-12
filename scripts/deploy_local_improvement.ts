import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deployer:", deployer.address);

  // Attempt to interact with potential batch price setter if present
  const contractAddress = "0xYourContractAddressHere"; // replace in local runs if needed
  const abi = [
    // only minimal interface to avoid hard dependency on full ABI
    "function setPricesBatch(string[] memory assets, uint256[] memory prices) external",
  ];

  try {
    const contract = new ethers.Contract(contractAddress, abi, deployer);
    // Example usage snippet (will fail gracefully if function not present)
    const assets = ["ETH", "BTC"];
    const prices = [ethers.utils.parseUnits("1800", 18).toString(), ethers.utils.parseUnits("26000", 18).toString()];
    const tx = await contract.setPricesBatch(assets, prices);
    console.log("setPricesBatch tx sent:", tx.hash);
  } catch (e) {
    console.log("setPricesBatch not available or contract not configured:", e?.toString?.() ?? e);
  }
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
