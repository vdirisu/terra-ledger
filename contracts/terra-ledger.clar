;; Title: TerraLedger - Institutional Asset Tokenization Protocol
;;
;; Overview:
;; TerraLedger is a Bitcoin L2-powered protocol that transforms real-world
;; assets into fractionalized digital shares. It enables transparent dividend
;; distribution, on-chain governance, and compliance-aware participation.
;;
;; Vision:
;; By bridging regulated financial assets with decentralized infrastructure,
;; TerraLedger empowers investors to co-own, govern, and benefit from high-value
;; assets in a programmable, trust-minimized way.
;;
;; Key Features:
;; - Asset registration and fractionalized token issuance (SFT model).
;; - Dividend accrual and claim tracking for fractional holders.
;; - Governance system for token-holder proposals and voting.
;; - Configurable KYC levels with time-based validity.
;; - Oracle-driven valuations to ensure accurate asset pricing.
;;
;; Built on Stacks for Bitcoin Layer-2 security, ensuring strong settlement
;; guarantees with regulatory-conscious flexibility.

;; Constants

;; Administrative
(define-constant contract-owner tx-sender)

;; Error codes
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-listed (err u102))
(define-constant err-invalid-amount (err u103))
(define-constant err-not-authorized (err u104))
(define-constant err-kyc-required (err u105))
(define-constant err-vote-exists (err u106))
(define-constant err-vote-ended (err u107))
(define-constant err-price-expired (err u108))
(define-constant err-invalid-uri (err u110))
(define-constant err-invalid-value (err u111))
(define-constant err-invalid-duration (err u112))
(define-constant err-invalid-kyc-level (err u113))
(define-constant err-invalid-expiry (err u114))
(define-constant err-invalid-votes (err u115))
(define-constant err-invalid-address (err u116))
(define-constant err-invalid-title (err u117))

;; Configuration limits
(define-constant MAX-ASSET-VALUE u1000000000000) ;; 1 trillion
(define-constant MIN-ASSET-VALUE u1000) ;; 1 thousand
(define-constant MAX-DURATION u144) ;; ~1 day in blocks
(define-constant MIN-DURATION u12) ;; ~1 hour in blocks
(define-constant MAX-KYC-LEVEL u5)
(define-constant MAX-EXPIRY u52560) ;; ~1 year in blocks

;; Token supply per asset
(define-constant tokens-per-asset u100000)

;; Data Maps

;; Asset registry
(define-map assets
  { asset-id: uint }
  {
    owner: principal,
    metadata-uri: (string-ascii 256),
    asset-value: uint,
    is-locked: bool,
    creation-height: uint,
    last-price-update: uint,
    total-dividends: uint,
  }
)

;; Token balances
(define-map token-balances
  {
    owner: principal,
    asset-id: uint,
  }
  { balance: uint }
)

;; KYC compliance
(define-map kyc-status
  { address: principal }
  {
    is-approved: bool,
    level: uint,
    expiry: uint,
  }
)

;; Governance proposals
(define-map proposals
  { proposal-id: uint }
  {
    title: (string-ascii 256),
    asset-id: uint,
    start-height: uint,
    end-height: uint,