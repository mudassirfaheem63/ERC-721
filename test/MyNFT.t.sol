// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import {MyNFT} from "../src/MyNFT.sol";
interface Vm {
    function prank(address) external;
}
contract MyNFTTest {
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);
    function testMintTwoAndTransferOne() public {
        MyNFT nft = new MyNFT();
        address alice = address(0xA11CE);
        address bob = address(0xB0B);
        uint256 id1 = nft.mint(alice);
        uint256 id2 = nft.mint(alice);
        require(id1 == 1 && id2 == 2, "distinct ids");
        vm.prank(alice);
        nft.transferFrom(alice, bob, id1);
        require(nft.ownerOf(id1) == bob, "id1 bob");
        require(nft.ownerOf(id2) == alice, "id2 alice");
    }
}
