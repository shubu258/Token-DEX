import express from "express";
import {assert, ethers} from "ethers";
import {provider} from "../config/provider.js";
import dotenv from "dotenv";
import SwapABI from "../abi/SwapToken.json" assert {type: "json"};

dotenv.config();
const router = express.Router();
const CONTRACT_ADDRESS = process.env.CONTRACT_ADDRESS;
const contract = new ethers.Contract(CONTRACT_ADDRESS, SwapABI, provider);

router.post("/out", async (req, res) => {
    const { tokenIn, tokenOut, fee, amountIn } = req.body;
    const amountOut = await contract.getAmountOut(
        tokenIn,
        tokenOut,
        fee,
        ethers.parseUnits(amountIn.toString(), 18)
    );
    res.json({ estimatedOut: Number(amountOut) / 1e18 });
});

router.post("/out", async (req, res) => {
    const {tokenIn, tokenOut, fee, amountOut} = req.body;
    const amountIn = await contract.getAmountIn(
        tokenIn,
        tokenOut,
        fee,
        ethers.parseUnits(amountOut.toString(),18)
    );
    res.json({ estimatedOut: Number(amountOut) / 1e18});
});