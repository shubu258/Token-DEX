// ...existing code...
import express from "express";
import { ethers } from "ethers";
import { provider } from "../config/provider.js";
import dotenv from "dotenv";
import SwapABI from "../abi/SwapToken.json" assert { type: "json" };

dotenv.config();
const router = express.Router();
const CONTRACT_ADDRESS = process.env.CONTRACT_ADDRESS;
const PRIVATE_KEY = process.env.PRIVATE_KEY;

const wallet = new ethers.Wallet(PRIVATE_KEY, provider);
const contract = new ethers.Contract(CONTRACT_ADDRESS, SwapABI, wallet);

router.post("/pause", async (req, res) => {
  try {
    const tx = await contract.pause();
    await tx.wait();
    res.json({ success: true, message: "Contract paused", txHash: tx.hash });
  } catch (error) {
    console.error("pause error:", error);
    res.status(500).json({ error: error.message });
  }
});

router.post("/unpause", async (req, res) => {
  try {
    const tx = await contract.unpause();
    await tx.wait();
    res.json({ success: true, message: "Contract unpaused", txHash: tx.hash });
  } catch (error) {
    console.error("unpause error:", error);
    res.status(500).json({ error: error.message });
  }
});

export default router;
