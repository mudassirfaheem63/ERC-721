# 05 — ERC-721 NFT (Remix)

Do NFT mint karne hain jin ke tokenId alag hon, ek dusri wallet ko
transfer karna hai, aur `ownerOf` se dikhana hai ke ab har token ka
owner kaun hai.

## Remix steps

1. Remix mein `MyNFT.sol` banao, code paste karo, compiler `0.8.20`+
   se **Compile** karo.
2. **Deploy & Run**: Environment `Remix VM`, pehla account (Account A)
   select rakho, **Deploy** dabao. Account A ka address copy kar lo.
3. **Pehla NFT mint karo:** `mint` mein Account A ka address dalo aur
   dabao. Transaction ke logs mein `Transfer` event tokenId `1` dikhayega.
4. **Dusra NFT mint karo:** Dobara `mint` Account A ko. Is dafa tokenId `2`.
5. **Owner check:** `ownerOf` mein `1` → Account A. `ownerOf` mein `2` →
   Account A. `balanceOf` Account A → `2`.
6. **Ek NFT transfer karo:** Account dropdown se dusra account (Account B)
   ka address copy karo, phir Account A par rehte hue `transferFrom`
   mein ye dalo: `from` = Account A, `to` = Account B, `tokenId` = `1`.
7. **Dobara owner check:** `ownerOf(1)` → ab Account B. `ownerOf(2)` →
   ab bhi Account A. `balanceOf` A → `1`, B → `1`.

## Assignment demand checklist

- [x] Do NFT mint, distinct tokenId (1 aur 2)
- [x] Ek NFT dusri wallet ko transfer
- [x] `ownerOf` se dono ke owner saaf nazar aate hain

## Foundry + Sepolia

Ye project ab Foundry structure mein bhi hai (`src/`, `script/`, `test/`).
Upar walay Remix steps waisay hi hain, contract `src/MyNFT.sol` mein hai.

```bash
forge test -vv
forge script script/DeployMyNFT.s.sol:DeployMyNFT --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Deploy script sirf deploy nahi karti, assignment wala kaam bhi Sepolia
par kar deti hai, taake har step ka transaction hash mil jaye. Hashes
`broadcast/` folder ki `run-latest.json` mein hote hain. Saaray projects
ek saath chalane ke liye root mein `deploy-all-sepolia.sh` hai.
