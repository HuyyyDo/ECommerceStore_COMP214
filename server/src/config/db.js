import mongoose from 'mongoose';
import dns from 'node:dns';

export const connectDB = async () => {
  const uri = process.env.MONGODB_URI;
  if (!uri) throw new Error('MONGODB_URI not set');

  const fallbackDnsServers = (process.env.DNS_SERVERS || '8.8.8.8,1.1.1.1')
    .split(',')
    .map((s) => s.trim())
    .filter(Boolean);

  mongoose.set('strictQuery', true);

  try {
    await mongoose.connect(uri, { dbName: process.env.MONGODB_DB || 'htksa_ecommerce' });
    console.log('MongoDB connected');
  } catch (err) {
    if (err?.code === 'ECONNREFUSED' && err?.syscall === 'querySrv') {
      console.warn(`Primary DNS SRV lookup failed. Retrying with DNS servers: ${fallbackDnsServers.join(', ')}`);
      dns.setServers(fallbackDnsServers);
      await mongoose.connect(uri, { dbName: process.env.MONGODB_DB || 'htksa_ecommerce' });
      console.log('MongoDB connected (DNS fallback)');
      return;
    }
    throw err;
  }
};
