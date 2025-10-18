//SPDX-License-Identifier:MIT
pragma solidity 0.8.22;

import {ERC20Permit} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import "@layerzerolabs/oft-evm/contracts/OFT.sol";

contract LYFToken is Ownable, OFT,ERC20Permit{
    uint256 public constant TOTALSUPPLY = 1_000_000_000;

    mapping(uint32=>bool) public allowedDstEid;
    constructor(
        string memory name_,
        string memory symbol_,
        address lzEndpoint_,
        address owner_,  //owner_ will be Timelock contract
        address vault
    )  ERC20Permit(name_) OFT(name_,symbol_,lzEndpoint_,owner_) Ownable(owner_){
        require(lzEndpoint_ != address(0) &&  owner_ != address(0), "zero address");
        _mint(vault, TOTALSUPPLY * 10 ** decimals());
    }

    function setAllowedDstEid(uint32 eid, bool allowed) external onlyOwner{
        allowedDstEid[eid]  =  allowed;
    }

    function setPeer(uint32 eid, bytes32 peer) public override onlyOwner{
        require(allowedDstEid[eid] , "eid not allowed");
        super.setPeer(eid,peer);
    }

    function burn(uint256 amount) external{
        _burn(msg.sender, amount);
    }
    fallback() external payable{
        revert("Direct ETH not accepted");
    }
    receive() external payable{
        revert("Direct ETH not accepted");
    }
}