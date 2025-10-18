require("dotenv").config();
require("@nomiclabs/hardhat-ethers"); // v5 适配器

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: { version: "0.8.22", settings: { optimizer: { enabled: true, runs: 200 } } },
  networks: { hardhat: {} }
};
