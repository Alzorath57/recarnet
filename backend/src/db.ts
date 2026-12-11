import pg from "pg";

const { Pool } = pg;

// On vérifie la variable d'environnement avant de créer le pool
if (!process.env.DATABASE_URL) {
  throw new Error("La variable d'environnement DATABASE_URL est manquante");
}

// On crée le pool
export const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
});
