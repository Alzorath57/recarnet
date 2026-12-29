import express from "express";
import { pool } from "./db.js";
import { authRouter } from "./routes/auth.routes.js";

const app = express();
const PORT = Number(process.env.PORT) || 3000;

app.use(express.json());

app.use("/api/auth", authRouter);

app.get("/api/health", async (_req, res) => {
  try {
    await pool.query("SELECT 1");
    res.status(200).json({ status: "ok", database: "ok" });
  } catch (error) {
    console.error("Service indisponible", error);
    res.status(503).json({ status: "error", database: "indisponible" });
  }
});

app.listen(PORT, () => {
  console.log(`Serveur Recarnet démarré sur http://localhost:${PORT}`);
});
