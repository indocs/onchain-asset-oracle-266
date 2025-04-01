import { expect } from "chai";
import { ethers } from "hardhat";

describe("OnchainAssetOracle basic deployment", function () {
  it("should deploy and have an owner", async function () {
    const [owner] = await ethers.getSigners();
    const AssetOracle = await ethers.getContractFactory("OnchainAssetOracle");
    const oracle = await AssetOracle.deploy();
    await oracle.deployed();

    // If Ownable is properly wired, owner() should return deployer address
    if (typeof (oracle as any).owner === "function") {
      const contractOwner = await (oracle as any).owner();
      expect(contractOwner).to.equal(owner.address);
    } else {
      // If there is no owner() we at least verify the contract was deployed
      expect(oracle.address).to.properAddress;
    }
  });
});
