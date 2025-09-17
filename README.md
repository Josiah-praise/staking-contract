# Staking Contract

A Solidity-based staking contract built with Foundry that allows users to stake ERC20 tokens and earn rewards over time.

## Overview

This project implements a secure and feature-rich staking system with the following components:

### Contracts

1. **StakingContract.sol** - The main staking contract with the following features:
   - **Dynamic APR System**: Starts with an initial APR that decreases as more tokens are staked
   - **Time-locked Staking**: Minimum lock duration before users can withdraw
   - **Reward Calculation**: Minute-based reward calculation with high precision
   - **Emergency Withdrawal**: Users can withdraw early with a penalty
   - **Pausable**: Contract can be paused by the owner
   - **Reentrancy Protection**: Uses OpenZeppelin's ReentrancyGuard
   - **Admin Functions**: Owner can update APR, lock duration, and penalties

2. **GovernanceToken.sol** - A simple ERC20 governance token with fixed supply

### Key Features

#### StakingContract Features:
- **Dynamic Rewards**: APR decreases as total staked amount increases
- **Flexible Staking**: Users can stake and withdraw any amount (minimum lock respected)
- **Real-time Rewards**: View pending rewards without claiming
- **Emergency Exit**: Early withdrawal option with configurable penalty
- **Security**: Built with OpenZeppelin contracts for security best practices
- **Events**: Comprehensive event logging for all actions
- **Admin Controls**: Owner can pause/unpause and recover mistakenly sent tokens

#### Constructor Parameters:
- `_stakingToken`: Address of the ERC20 token to stake
- `_initialApr`: Initial APR percentage (e.g., 1000 for 10%)
- `_minLockDuration`: Minimum time tokens must be locked (in seconds)
- `_aprReductionPerThousand`: APR reduction per 1000 tokens staked
- `_emergencyWithdrawPenalty`: Penalty percentage for emergency withdrawals (0-100)

#### Main Functions:
- `stake(uint256 _amount)`: Stake tokens and start earning rewards
- `withdraw(uint256 _amount)`: Withdraw staked tokens after lock period
- `claimRewards()`: Claim accumulated rewards
- `emergencyWithdraw()`: Withdraw immediately with penalty
- `getPendingRewards(address _user)`: View unclaimed rewards
- `getUserDetails(address _user)`: Get comprehensive user staking info

## Development

This project uses **Foundry** for development, testing, and deployment.

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- Git

### Installation

```shell
git clone <repository-url>
cd staking-contract2
forge install
```

### Build

```shell
forge build
```

### Test

```shell
forge test
```

### Format

```shell
forge fmt
```

### Gas Snapshots

```shell
forge snapshot
```

### Local Development

```shell
# Start local node
anvil

# Deploy to local network
forge script script/StakingContractDeploy.s.sol --rpc-url http://localhost:8545 --private-key <private-key> --broadcast
```

### Deploy to Testnet

```shell
# Deploy to Sepolia
forge script script/StakingContractDeploy.s.sol --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast --verify
```

## Smart Contract Architecture

### Reward Calculation

The contract uses a minute-based reward calculation system:
- Rewards are calculated based on the current APR and time elapsed
- Uses high precision arithmetic (1e18) to avoid rounding errors
- APR dynamically adjusts based on total staked amount

### Security Features

- **ReentrancyGuard**: Prevents reentrancy attacks
- **Pausable**: Emergency pause functionality
- **Ownable**: Admin-only functions for contract management
- **Input Validation**: Comprehensive parameter validation
- **Safe Math**: Uses Solidity ^0.8.19 built-in overflow protection

### Events

The contract emits detailed events for all major actions:
- `Staked`: When tokens are staked
- `Withdrawn`: When tokens are withdrawn
- `RewardsClaimed`: When rewards are claimed
- `EmergencyWithdrawn`: When emergency withdrawal occurs
- `RewardRateUpdated`: When APR changes
- `StakingPaused/Unpaused`: When contract is paused/unpaused

## Configuration

Update `foundry.toml` with your network configurations:

```toml
[rpc_endpoints]
sepolia = "${ALCHEMY_URL}"
polygon = "${POLYGON_URL}"

[etherscan]
sepolia = { key = "${ETHERSCAN_API_KEY}" }
```

## License

MIT License
