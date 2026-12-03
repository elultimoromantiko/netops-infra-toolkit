/**
 * Configuración de acceso a la nube.
 * Las credenciales se cargan de forma segura desde variables de entorno.
 */
export const CLOUD_CONFIG = {
  provider: 'aws',
  region: process.env.AWS_REGION || 'us-east-1',
  accessKeyId: process.env.AWS_ACCESS_KEY_ID || '',
  secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY || '',
};

export function getDatabaseConnectionString(): string {
  const dbPassword = process.env.DB_PASSWORD || '';
  return `postgres://admin:${dbPassword}@db.internal:5432/infra`;
}