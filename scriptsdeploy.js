const hre = require("hardhat");


async function main() {
const RPS = await hre.ethers.getContractFactory("RPS");
const rps = await RPS.deploy();


await rps.deployed();
console.log("RPS deployed to:", rps.address);
}


main().catch((error) => {
console.error(error);
process.exitCode = 1;
});