// ...existing code...
import express from "express";
import { ethers } from "ethers";
import dotenv from "dotenv";
import SwapABI from "../abi/SwapToken.json" assert { type: "json" };

dotenv.config();
const router = express.Router();

const CONTRACT_ADDRESS = process.env.CONTRACT_ADDRESS;
const PRIVATE_KEY = process.env.PRIVATE_KEY;
const RPC_URL = process.env.RPC_URL || "http://127.0.0.1:8545";

const provider = new ethers.JsonRpcProvider(RPC_URL);
const wallet = new ethers.Wallet(PRIVATE_KEY, provider);
const contract = new ethers.Contract(CONTRACT_ADDRESS, SwapABI, wallet);

router.post("/", async (req, res) => {
  const { tokenIn, tokenOut, fee, recipient, deadline, amountIn, minOut } = req.body;

  const tx = await contract.swapTokens(
    tokenIn,
    tokenOut,
    fee,
    recipient,
    deadline,
    ethers.parseUnits(amountIn.toString(), 18),
    ethers.parseUnits(minOut.toString(), 18),
    0
  );

  res.json({ success: true, txHash: tx.hash });
});

export default router;
