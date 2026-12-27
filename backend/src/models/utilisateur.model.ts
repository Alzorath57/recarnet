import { pool } from "../db.js";

export async function createUser(email: string, passwordHash: string) {
  const result = await pool.query(
    "INSERT INTO utilisateurs(email, mot_de_passe_hash) VALUES ($1, $2) RETURNING id, email, date_creation",
    [email, passwordHash],
  );
  return result.rows[0];
}
