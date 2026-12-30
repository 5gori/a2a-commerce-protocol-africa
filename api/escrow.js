// Serverless API route for Vercel (api/escrow.js)
export default function handler(req, res) {
  if (req.method === 'POST') {
    const { payer, payee, amountKes, task } = req.body || {};
    const id = Math.random().toString(36).slice(2, 14);
    res.status(200).json({
      success: true,
      escrow: {
        id,
        payer: payer || 'agent-a',
        payee: payee || 'agent-b',
        amountKes: amountKes || 5000,
        status: 'OPEN',
        message: 'Stealth escrow created. Funds locked until proof-of-work.'
      }
    });
  } else {
    res.status(200).json({ message: 'A2A Commerce Protocol Africa API - The Visa for AI Agents' });
  }
}
