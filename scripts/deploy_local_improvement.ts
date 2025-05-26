import hre from "hardhat";

async function main() {
  const [deployer] = await hre.ethers.getSigners();
  console.log("Deployer address:", deployer.address);

  // This script is a lightweight helper for local runs to ensure the environment
  // is correctly wired. It does not perform deployments by itself to avoid
  // side effects in CI/test runs.
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
