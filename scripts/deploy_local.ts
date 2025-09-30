// A local deployment script for Hardhat
import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying contracts with:", deployer.address);

  // Deploy the main OnchainAssetOracle contract
  const OracleFactory = await ethers.getContractFactory("OnchainAssetOracle");
  const oracle = await OracleFactory.deploy();
  await oracle.deployed();
  console.log("OnchainAssetOracle deployed to:", oracle.address);

  // Optional: Deploy the Pausable extension as a separate contract instance
  try {
    const PausableFactory = await ethers.getContractFactory("OnchainAssetOraclePausable");
    const pausable = await PausableFactory.deploy();
    await pausable.deployed();
    console.log("OnchainAssetOraclePausable deployed to:", pausable.address);
  } catch (err) {
    console.warn("Could not deploy OnchainAssetOraclePausable (might be unused in this setup)");
  }
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
