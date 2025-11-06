import express from "express";
const router = express.Router();

router.get("/", (req, res) => {
    res.json([
        {
            name: "Ethereum",
            symbol: "ETH",
            address:"0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2",
            decimals: 18,
            logo: "https://cryptologos.cc/logos/ethereum-eth-logo.png"
        },
        {
            name: "USD coin",
            symbol: "USDC",
            address: "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48",
            decimal: 18,
            logo: "https://cryptologos.cc/logos/usd-coin-usdc-logo.png"
        },
        {
            name: "Wrapped Bitcoin",
            symbol:  "WBTC",
            address: "0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599",
            decimals: 8,
            logo: "https://cryptologos.cc/logos/wrapped-bitcoin-wbtc-logo.png"
        },
        { 
            name: "Dai Stablecoin", 
            symbol: "DAI", 
            address: "0x6B175474E89094C44Da98b954EedeAC495271d0F", 
            decimals: 18, 
            logo: "https://cryptologos.cc/logos/multi-collateral-dai-dai-logo.png" 
        },
        { 
            name: "Tether", 
            symbol: "USDT", 
            address: "0xdAC17F958D2ee523a2206206994597C13D831ec7", 
            decimals: 6, 
            logo: "https://cryptologos.cc/logos/tether-usdt-logo.png" 
        },
        { 
            name: "Wrapped Bitcoin", 
            symbol: "WBTC", 
            address: "0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599", 
            decimals: 8, 
            logo: "https://cryptologos.cc/logos/wrapped-bitcoin-wbtc-logo.png" 
        },

    // ---- DeFi + Blue Chips ----
        { 
            name: "Uniswap", 
            symbol: "UNI", 
            address: "0x1f9840a85d5aF5bf1D1762F925BDADdC4201F984", 
            decimals: 18, 
            logo: "https://cryptologos.cc/logos/uniswap-uni-logo.png" 
        },
        { 
            name: "Chainlink", 
            symbol: "LINK",
            address: "0x514910771AF9Ca656af840dff83E8264EcF986CA", 
            decimals: 18, 
            logo: "https://cryptologos.cc/logos/chainlink-link-logo.png" 
        },
        { 
            name: "Aave", 
            symbol: "AAVE", 
            address: "0x7Fc66500c84A76Ad7e9c93437bFc5Ac33E2DDaE9", 
            decimals: 18, 
            logo: "https://cryptologos.cc/logos/aave-aave-logo.png" 
        },
        { 
            name: "Compound", 
            symbol: "COMP", 
            address: "0xc00e94Cb662C3520282E6f5717214004A7f26888", 
            decimals: 18, 
            logo: "https://cryptologos.cc/logos/compound-comp-logo.png" 
        },
        { 
            name: "Maker", 
            symbol: "MKR", 
            address: "0x9f8F72aA9304c8B593d555F12eF6589cC3A579A2", 
            decimals: 18, 
            logo: "https://cryptologos.cc/logos/maker-mkr-logo.png" 
        },

    // ---- Others ----
       { 
            name: "Sushi", 
            symbol: "SUSHI", 
            address: "0x6B3595068778DD592e39A122f4f5a5CF09C90fE2", 
            decimals: 18, logo: "https://cryptologos.cc/logos/sushiswap-sushi-logo.png" 
       },
       { 
            name: "PancakeSwap", 
            symbol: "CAKE", 
            address: "0x0e09fabb73bd3ade0a17ecc321fd13a19e81ce82", 
            decimals: 18, 
            logo: "https://cryptologos.cc/logos/pancakeswap-cake-logo.png" 
        },

    ])
})