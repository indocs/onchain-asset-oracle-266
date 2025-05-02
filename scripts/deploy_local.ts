import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Using deployer:", deployer.address);

  const Factory = await ethers.getContractFactory("OnchainAssetOracle");
  const oracle = await Factory.deploy();
  await oracle.deployed();

  console.log("OnchainAssetOracle deployed at:", oracle.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
