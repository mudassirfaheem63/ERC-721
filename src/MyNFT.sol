// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title MyNFT — Assignment 05: ERC-721 NFT
/// @notice Minimal ERC-721: har token ka apna unique tokenId hai,
///         mint, ownerOf, balanceOf, approve aur transferFrom ke saath.
///         Koi external import nahi, Remix mein seedha paste karke chalega.
contract MyNFT {
    string public name = "Mudasir NFT";
    string public symbol = "MNFT";

    uint256 private nextTokenId = 1;

    mapping(uint256 => address) private owners;
    mapping(address => uint256) private balances;
    mapping(uint256 => address) private tokenApprovals;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event Approval(address indexed owner, address indexed approved, uint256 indexed tokenId);

    error TokenDoesNotExist(uint256 tokenId);
    error NotOwnerOrApproved();
    error TransferToZeroAddress();
    error MintToZeroAddress();

    /// @notice Naya NFT mint karo. Har dafa naya tokenId milega (1, 2, 3...).
    function mint(address to) public returns (uint256 tokenId) {
        if (to == address(0)) revert MintToZeroAddress();
        tokenId = nextTokenId++;
        owners[tokenId] = to;
        balances[to] += 1;
        emit Transfer(address(0), to, tokenId);
    }

    /// @notice Is tokenId ka owner kaun hai?
    function ownerOf(uint256 tokenId) public view returns (address) {
        address owner = owners[tokenId];
        if (owner == address(0)) revert TokenDoesNotExist(tokenId);
        return owner;
    }

    function balanceOf(address owner) public view returns (uint256) {
        return balances[owner];
    }

    function approve(address approved, uint256 tokenId) public {
        address owner = ownerOf(tokenId);
        if (msg.sender != owner) revert NotOwnerOrApproved();
        tokenApprovals[tokenId] = approved;
        emit Approval(owner, approved, tokenId);
    }

    function getApproved(uint256 tokenId) public view returns (address) {
        if (owners[tokenId] == address(0)) revert TokenDoesNotExist(tokenId);
        return tokenApprovals[tokenId];
    }

    /// @notice NFT ek wallet se dusri wallet mein bhejo.
    ///         Sirf owner ya approved address ye kar sakta hai.
    function transferFrom(address from, address to, uint256 tokenId) public {
        address owner = ownerOf(tokenId);
        if (owner != from) revert NotOwnerOrApproved();
        if (msg.sender != owner && msg.sender != tokenApprovals[tokenId]) {
            revert NotOwnerOrApproved();
        }
        if (to == address(0)) revert TransferToZeroAddress();

        tokenApprovals[tokenId] = address(0);
        balances[from] -= 1;
        balances[to] += 1;
        owners[tokenId] = to;
        emit Transfer(from, to, tokenId);
    }
}
