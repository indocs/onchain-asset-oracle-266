import { ethers, network } from "hardhat";
import fs from "fs";
import path from "path";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying OnchainAssetOracle with", deployer.address);

  // Adjust constructor args here if needed
  const OracleFactory = await ethers.getContractFactory("OnchainAssetOracle");
  const oracle = await OracleFactory.deploy();
  await oracle.deployed();

  console.log("OnchainAssetOracle deployed at:", oracle.address);

  // Persist deployed addresses per network for easy local integration
  const root = path.resolve(__dirname, ".." );
  const addrFile = path.resolve(root, "deployed-addresses.json");

  let data: any = {};
  if (fs.existsSync(addrFile)) {
    try {
      const raw = fs.readFileSync(addrFile, "utf8");
      data = JSON.parse(raw);
    } catch {
      data = {};
    }
  }

  const net = network.name || "unknown";
  data[net] = data[net] || {};
  data[net]["OnchainAssetOracle"] = oracle.address;

  fs.writeFileSync(addrFile, JSON.stringify(data, null, 2));
  console.log("Wrote deployed addresses to", addrFile);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
