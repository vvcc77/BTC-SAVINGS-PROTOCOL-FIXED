
import axios from 'axios';
import { z } from 'zod';

const baseURL = 'https://api.chipipay.io/v1';
const client = axios.create({
  baseURL,
  timeout: 8000,
});

const PaymentSchema = z.object({
  id: z.string(),
  status: z.enum(['pending', 'confirmed', 'failed']),
  amount: z.number(),
});

export async function createPayment(token: string, sats: number) {
  const res = await client.post(
    '/payments',
    { sats },
    { headers: { Authorization: `Bearer ${token}` } }
  );
  return PaymentSchema.parse(res.data);
}
