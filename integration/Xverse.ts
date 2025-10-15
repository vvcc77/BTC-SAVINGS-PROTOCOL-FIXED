
import axios from 'axios';
import { z } from 'zod';

const client = axios.create({
  timeout: 5000,
});

const BroadcastSchema = z.object({
  txid: z.string(),
});

export async function broadcastXverse(rawTx: string, endpoint: string) {
  const res = await client.post(`${endpoint}/tx/send`, { rawTx });
  return BroadcastSchema.parse(res.data);
}
