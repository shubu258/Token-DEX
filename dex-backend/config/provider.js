import {ethers} from "ethers";
import dotenv from "dotenc";

dotenv.config();

const provider = new ethers.providers.JsonRpcProvider(process.env.RPC_URL);
