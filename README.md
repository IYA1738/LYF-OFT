# LYFToken & LYFTimeLock

LYFToken is the core **economic token** of our in-house DeFi ecosystem.  
It is an omnichain ERC-20 token implemented with LayerZero’s **OFT standard**, allowing seamless cross-chain transfers while remaining fully ERC-20 compliant on each chain.  
Governance and configuration are secured through **TimeLock**, a TimelockController contract that ensures all sensitive operations (e.g., setting peers, enabling destination chains) pass through a time-delayed, multisig-approved execution flow.

LYFToken 是自研 DeFi 生态的**经济代币**。  
它基于 LayerZero 的 **OFT 跨链标准** 实现，支持多链之间的无缝转移，并在各链上保持完整的 ERC-20 兼容性。  
治理与配置由 **TimeLock 时间锁控制器** 合约负责，所有关键操作（例如设置跨链 peer 或启用目标链）均需经过**延时执行与多签审批**流程，确保安全与透明。

---

## Architecture Overview 架构概览

### LYFToken
  - Based on `OFT`, `Ownable`, and `ERC20Permit`.  
  - Supports LayerZero cross-chain messaging.  
  - Only the timelock (owner) can update configuration (e.g. `setPeer`, `setAllowedDstEid`).  
  - Total supply: 1 billion tokens, minted to the Treasury wallet for ecosystem operation and liquidity.  

  - 基于 `OFT`、`Ownable` 和 `ERC20Permit` 实现。  
  - 支持 LayerZero 跨链通信。  
  - 仅 Timelock （合约所有者）可修改配置（如 `setPeer`、`setAllowedDstEid`）。  
  - 总发行量 10 亿枚，用于生态激励、流动性与治理金库。

### TimeLock
-  Inherits `OpenZeppelin TimelockController`, controlled by a Gnosis Safe multisig as proposer and executor, enforcing time-delayed governance.  
-  继承自 `OpenZeppelin TimelockController`，由 Gnosis Safe 多签钱包担任提案者与执行者，确保所有治理操作具备延时与可追溯性。

---