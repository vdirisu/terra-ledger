# TerraLedger - Institutional Asset Tokenization Protocol

[![Clarity Version](https://img.shields.io/badge/Clarity-v3-blue)](https://clarity-lang.org/)
[![License](https://img.shields.io/badge/License-ISC-green)](#license)
[![Test Status](https://img.shields.io/badge/Tests-Vitest-brightgreen)](./tests/)

## Overview

TerraLedger is a Bitcoin Layer-2 powered protocol built on Stacks that transforms real-world assets into fractionalized digital shares. The protocol enables transparent dividend distribution, on-chain governance, and compliance-aware participation through a sophisticated tokenization framework.

### Vision

By bridging regulated financial assets with decentralized infrastructure, TerraLedger empowers investors to co-own, govern, and benefit from high-value assets in a programmable, trust-minimized way while maintaining regulatory compliance.

## Key Features

- **Asset Tokenization**: Registration and fractionalized token issuance using the SFT (Semi-Fungible Token) model
- **Dividend Distribution**: Automated dividend accrual and proportional claim tracking for fractional holders
- **Governance System**: Token-holder proposals and weighted voting mechanisms
- **KYC Compliance**: Configurable KYC levels with time-based validity periods
- **Oracle Integration**: Oracle-driven valuations ensuring accurate asset pricing
- **Bitcoin Security**: Built on Stacks for Bitcoin Layer-2 security with strong settlement guarantees

## System Architecture

### High-Level Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Real World    │    │   TerraLedger    │    │   Stacks        │
│   Assets        │◄──►│   Protocol       │◄──►│   Network       │
│                 │    │                  │    │   (Bitcoin L2)  │
└─────────────────┘    └──────────────────┘    └─────────────────┘
         │                       │                       │
         │                       │                       │
    ┌────▼────┐              ┌───▼───┐               ┌───▼───┐
    │ Asset   │              │Token  │               │Bitcoin│
    │Registry │              │Holders│               │Final  │
    │         │              │       │               │Settlement│
    └─────────┘              └───────┘               └───────┘
```

### Contract Architecture

The TerraLedger protocol consists of a single smart contract with modular functionality:

#### Core Data Structures

1. **Asset Registry** (`assets` map)
   - Stores asset metadata, ownership, valuation, and dividend information
   - Tracks asset lifecycle from registration to dividend distribution

2. **Token Management** (`token-balances` map)
   - Manages fractional ownership through 100,000 tokens per asset
   - Enables proportional rights and dividend claims

3. **Governance System** (`proposals` & `votes` maps)
   - Decentralized decision-making for asset-related matters
   - Weighted voting based on token ownership

4. **Compliance Layer** (`kyc-status` map)
   - Multi-level KYC verification with expiry tracking
   - Configurable compliance requirements

5. **Oracle Integration** (`price-feeds` map)
   - External price data integration for asset valuation
   - Timestamp-based validation for price freshness

## Data Flow

### Asset Registration Flow

```
Owner → register-asset() → Asset Created → Tokens Minted → Initial Ownership Assigned
```

### Dividend Distribution Flow

```
Asset Generates Revenue → Dividends Added → Token Holders → claim-dividends() → Proportional Payout
```

### Governance Flow

```
Token Holder → create-proposal() → Voting Period → vote() → Execution (if passed)
```

## Technical Specifications

### Configuration Limits

| Parameter | Value | Description |
|-----------|-------|-------------|
| `MAX-ASSET-VALUE` | 1,000,000,000,000 | Maximum asset value (1 trillion) |
| `MIN-ASSET-VALUE` | 1,000 | Minimum asset value |
| `MAX-DURATION` | 144 blocks | Maximum voting duration (~1 day) |
| `MIN-DURATION` | 12 blocks | Minimum voting duration (~1 hour) |
| `MAX-KYC-LEVEL` | 5 | Maximum KYC verification level |
| `tokens-per-asset` | 100,000 | Fixed token supply per asset |

### Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| 100 | `err-owner-only` | Owner-only operation attempted by non-owner |
| 101 | `err-not-found` | Resource not found |
| 102 | `err-already-listed` | Asset already registered |
| 103 | `err-invalid-amount` | Invalid amount specified |
| 104 | `err-not-authorized` | Insufficient authorization |
| 105 | `err-kyc-required` | KYC verification required |
| 106 | `err-vote-exists` | Vote already cast |
| 107 | `err-vote-ended` | Voting period has ended |
| 108 | `err-price-expired` | Oracle price data expired |

## Core Functions

### Public Functions

#### Asset Management

- `register-asset(metadata-uri, asset-value)` - Register a new real-world asset
- `claim-dividends(asset-id)` - Claim proportional dividend payments

#### Governance

- `create-proposal(asset-id, title, duration, minimum-votes)` - Create governance proposal
- `vote(proposal-id, vote-for, amount)` - Cast weighted vote on proposal

### Read-Only Functions

- `get-asset-info(asset-id)` - Retrieve asset information
- `get-balance(owner, asset-id)` - Get token balance for address
- `get-proposal(proposal-id)` - Get proposal details
- `get-vote(proposal-id, voter)` - Get voting information
- `get-price-feed(asset-id)` - Get oracle price data
- `get-last-claim(asset-id, claimer)` - Get dividend claim history

## Development Setup

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) v2.0+
- Node.js v18+
- npm or yarn

### Installation

```bash
# Clone the repository
git clone https://github.com/vdirisu/terra-ledger.git
cd terra-ledger

# Install dependencies
npm install

# Check contract syntax
clarinet check

# Run tests
npm test

# Run tests with coverage
npm run test:report

# Watch for changes
npm run test:watch
```

### Project Structure

```
terra-ledger/
├── contracts/
│   └── terra-ledger.clar          # Main protocol contract
├── tests/
│   └── terra-ledger.test.ts       # Comprehensive test suite
├── settings/
│   ├── Devnet.toml               # Development configuration
│   ├── Testnet.toml              # Testnet configuration
│   └── Mainnet.toml              # Mainnet configuration
├── Clarinet.toml                 # Clarinet configuration
├── package.json                  # Node.js dependencies
└── vitest.config.js              # Test configuration
```

## Testing

The protocol includes a comprehensive test suite covering:

- Asset registration and management
- Token balance tracking
- Dividend distribution mechanics
- Governance proposal creation and voting
- Input validation and error handling
- Edge cases and security scenarios

```bash
# Run all tests
npm test

# Run tests with detailed output
npm run test:report

# Continuous testing during development
npm run test:watch
```

## Security Considerations

### Access Control

- Contract owner privileges for asset registration
- Token-holder authorization for proposals and voting
- KYC compliance requirements for sensitive operations

### Input Validation

- Comprehensive validation for all user inputs
- Range checks for numerical values
- String length validation for metadata

### Economic Security

- Fixed token supply prevents inflation attacks
- Proportional dividend distribution ensures fairness
- Minimum thresholds prevent spam proposals

## Compliance Features

### KYC Integration

- Multi-level verification system (0-5)
- Time-based expiry for compliance validity
- Configurable requirements per jurisdiction

### Regulatory Considerations

- Transparent on-chain operations for audit trails
- Governance mechanisms for regulatory adaptation
- Oracle integration for compliance monitoring

## Future Enhancements

- **Multi-asset portfolios**: Bundle multiple assets under single governance
- **Automated compliance**: Smart contract-based regulatory enforcement
- **Cross-chain bridges**: Integration with other blockchain networks
- **Advanced governance**: Quadratic voting and delegation mechanisms
- **Insurance integration**: Automated coverage for tokenized assets

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines

- Follow Clarity best practices and naming conventions
- Ensure comprehensive test coverage for new features
- Update documentation for API changes
- Validate all inputs and handle edge cases
- Consider gas optimization in contract design

## License

This project is licensed under the ISC License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Built on [Stacks](https://stacks.co) for Bitcoin Layer-2 security
- Powered by [Clarity](https://clarity-lang.org) smart contract language
- Testing framework provided by [Clarinet](https://github.com/hirosystems/clarinet)
