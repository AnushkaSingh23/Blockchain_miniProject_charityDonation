import "dotenv/config";
import { ethers } from "ethers";
import hre from "hardhat";

async function main() {
  const provider = new ethers.JsonRpcProvider(
    "https://sepolia.drpc.org"
  );

  const key = process.env.PRIVATE_KEY;

   console.log("RAW KEY:", key);
   console.log("TYPE:", typeof key);
   console.log("LENGTH:", key?.length);

  const wallet = new ethers.Wallet(key!, provider);

  const artifact = await hre.artifacts.readArtifact("Charity");

  const factory = new ethers.ContractFactory(
    artifact.abi,
    artifact.bytecode,
    wallet
  );

  const contract = await factory.deploy();

  await contract.waitForDeployment();

  console.log("RPC URL:", process.env.SEPOLIA_URL);
  console.log("Contract deployed to:", await contract.getAddress());
  console.log("KEY:", process.env.PRIVATE_KEY);
  console.log("LENGTH:", process.env.PRIVATE_KEY?.length);
  console.log("RPC URL:", process.env.SEPOLIA_URL);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});