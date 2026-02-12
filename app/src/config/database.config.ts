import { registerAs } from '@nestjs/config';

export default registerAs('database', () => ({
  type: 'postgres',
  host: process.env.DATABASE_HOST || 'localhost',
  port: Number(process.env.DATABASE_PORT) || 5432,
  username: process.env.DATABASE_USER || 'nestjs',
  password: process.env.DATABASE_PASSWORD || 'nestjs123',
  database: process.env.DATABASE_NAME || 'cloud_native_db',
  entities: [__dirname + '/../**/*.entity{.ts,.js}'],
  synchronize: process.env.NODE_ENV !== 'production', // Auto-sync en dev seulement
  logging: process.env.NODE_ENV === 'development',
}));
