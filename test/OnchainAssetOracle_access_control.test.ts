import { expect } from "chai";
import { ethers } from "hardhat";

describe("OnchainAssetOracle - access control", function () {
  it("owner can set asset price and others cannot", async function () {
    const [owner, addr1] = await ethers.getSigners();

    const OnchainAssetOracle = await ethers.getContractFactory("OnchainAssetOracle");
    const oracle = await OnchainAssetOracle.deploy();
    await oracle.deployed();

    // Owner sets price
    await expect(oracle.connect(owner).setAssetPrice("ETH", 1000)).to.not.be.reverted;

    // Read back price
    const price = await oracle.getAssetPrice("ETH");
    expect(price).to.equal(1000);

    // Non-owner attempts to set price should be reverted
    await expect(oracle.connect(addr1).setAssetPrice("ETH", 2000)).to.be.reverted;
  });
});
