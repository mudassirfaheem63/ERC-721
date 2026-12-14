// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Forge cheatcodes ka minimal interface (forge-std dependency ke baghair).
interface Vm {
    function startBroadcast() external;
    function stopBroadcast() external;
    function envAddress(string calldata) external view returns (address);
}

import {MyNFT} from "../src/MyNFT.sol";
contract DeployMyNFT {
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);
    function run() public returns (address) {
        address deployer = vm.envAddress("DEPLOYER_ADDRESS");
        vm.startBroadcast();
        MyNFT nft = new MyNFT();
        nft.mint(deployer);
        nft.mint(deployer);
        vm.stopBroadcast();
        return address(nft);
    }
}
