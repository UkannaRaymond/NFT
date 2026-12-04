# Foundry NFT Collection

A Foundry-based Solidity project containing two ERC-721 NFT implementations:

- **Odogwu NFT** (`OdogwuNft`) — mints NFTs with externally supplied token URIs.
- **Mood NFT** (`MoodNft`) — mints on-chain metadata and switches between happy and sad SVG images.

This repository includes deployment scripts, unit and integration tests, local deployment artifacts, and SVG artwork used for dynamic metadata.

## Contracts

### `OdogwuNft`

The Odogwu collection uses the name `Odogwu` and symbol `ODG`.

- `mintNFT(string tokenUri)` mints the next token to `msg.sender`.
- `tokenURI(uint256 tokenId)` returns the URI stored for that token.
- Each URI is supplied by the caller, commonly as an IPFS URI.

Source: [`src/OdogwuNFT.sol`](src/OdogwuNFT.sol)

### `MoodNft`

The Mood NFT collection uses the name `Moon NFT` and symbol `MN`.

- `mintNft()` mints a new NFT to `msg.sender`.
- New NFTs start in the happy mood.
- `flipMood(uint256 tokenId)` changes the mood from happy to sad or sad to happy.
- Only the token owner or an authorized operator can flip the mood.
- `tokenURI(uint256 tokenId)` generates JSON metadata encoded in Base64.
- The image is an embedded Base64-encoded SVG.

Source: [`src/MoodNFT.sol`](src/MoodNFT.sol)

## Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- Git
- A local RPC such as Anvil, or an RPC for a testnet/mainnet

Verify the tools are available:

```shell
forge --version
cast --version
anvil --version
```

## Install

Install project dependencies:

```shell
forge install
```

## Build and Test

Compile the contracts:

```shell
forge build
```

Run the test suite:

```shell
forge test
```

Run one test contract or test with verbose output:

```shell
forge test --match-contract MoodNftIntegrationTest
forge test --match-test testFlipTokenToSad -vvv
```

Format Solidity source files:

```shell
forge fmt
```

## Local Development

Start an Anvil node:

```shell
anvil
```

For the same mnemonic and account setup used by the Makefile:

```shell
make anvil
```

In a second terminal, deploy the Odogwu collection locally:

```shell
make deploy
```

Deploy the Mood NFT locally:

```shell
make deployMood
```

The Makefile broadcasts transactions to `http://localhost:8545` and uses the standard Anvil development private key.

Mint an Odogwu NFT with the URI configured in `Interactions.s.sol`:

```shell
make mint
```

## Deploy to Sepolia

Create a `.env` file in the repository root:

```dotenv
SEPOLIA_RPC_URL=https://your-sepolia-rpc-url
PRIVATE_KEY=0xyour_private_key
ETHERSCAN_API_KEY=your_etherscan_api_key
```

Load the variables in PowerShell:

```powershell
Get-Content .env | ForEach-Object {
    if ($_ -match '^\s*([^#][^=]*)=(.*)$') {
        [Environment]::SetEnvironmentVariable($matches[1].Trim(), $matches[2].Trim())
    }
}
```

Deploy with Foundry directly:

```shell
forge script script/DeployOdogwuNft.s.sol:DeployOdogwuNft \
  --rpc-url $SEPOLIA_RPC_URL \
  --private-key $PRIVATE_KEY \
  --broadcast \
  --verify \
  --etherscan-api-key $ETHERSCAN_API_KEY
```

Deploy the Mood NFT:

```shell
forge script script/DeployMoodNFT.s.sol:DeployMoodNFT \
  --rpc-url $SEPOLIA_RPC_URL \
  --private-key $PRIVATE_KEY \
  --broadcast \
  --verify \
  --etherscan-api-key $ETHERSCAN_API_KEY
```

The Makefile can also use the Sepolia network arguments:

```shell
make deploy ARGS="--network sepolia"
make deployMood ARGS="--network sepolia"
```

> Never commit private keys or RPC secrets. Keep `.env` ignored and use a dedicated test account with faucet funds.

## Interacting with Contracts

### Mint an Odogwu NFT

The interaction script uses `foundry-devops` to find the most recent deployment for the active chain:

```shell
forge script script/Interactions.s.sol:OdogwuNftInteractions \
  --rpc-url http://localhost:8545 \
  --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
  --broadcast
```

### Mint or Flip a Mood NFT

Use `cast send` with the deployed Mood NFT address:

```shell
# Mint
cast send <MOOD_NFT_ADDRESS> "mintNft()" \
  --rpc-url http://localhost:8545 \
  --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80

# Flip token 0
cast send <MOOD_NFT_ADDRESS> "flipMood(uint256)" 0 \
  --rpc-url http://localhost:8545 \
  --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80

# Read token metadata
cast call <MOOD_NFT_ADDRESS> "tokenURI(uint256)(string)" 0 \
  --rpc-url http://localhost:8545
```

## Project Structure

```text
src/
  OdogwuNFT.sol       Odogwu ERC-721 collection
  MoodNFT.sol         Dynamic SVG mood ERC-721 collection
script/
  DeployOdogwuNft.s.sol
  DeployMoodNFT.s.sol
  Interactions.s.sol
test/
  unit/
  integration/
images/
  odgNft/             Odogwu artwork
  dynamicNft/         Happy/sad SVG assets and metadata examples
broadcast/            Deployment transaction data
```

## Useful Make Targets

```text
make build        Compile contracts
make test         Run the test suite
make format       Format Solidity files
make snapshot     Create a gas usage snapshot
make anvil        Start a local Anvil node
make deploy       Deploy OdogwuNft locally
make mint         Mint an OdogwuNft
make deployMood   Deploy MoodNft locally
```

## Documentation

- [Foundry Book](https://book.getfoundry.sh/)
- [OpenZeppelin ERC-721](https://docs.openzeppelin.com/contracts/5.x/api/token/erc721)
