import bcrypt from "bcrypt";
import { DatabaseError } from "pg";
import type { Request, Response } from "express";
import { createUser } from "../models/utilisateur.model.js";

const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

export async function registerUser(req: Request, res: Response) {
  const { email, password } = req.body;
  if (
    !email ||
    typeof email !== "string" ||
    !password ||
    typeof password !== "string"
  ) {
    return res.status(400).json({
      status: "error",
      message: "L'email ou le mot de passe est invalide ou manquant",
    });
  }
  const cleanEmail = email.trim().toLowerCase();

  if (!EMAIL_REGEX.test(cleanEmail)) {
    return res.status(400).json({
      status: "error",
      message: "L'email n'a pas un format valide",
    });
  }

  if (password.length < 12) {
    return res.status(400).json({
      status: "error",
      message: "Le mot de passe doit avoir 12 caractères minimum",
    });
  }

  try {
    const hashedPassword = await bcrypt.hash(password, 10);
    const newUser = await createUser(cleanEmail, hashedPassword);
    return res.status(201).json({
      status: "success",
      user: newUser,
    });
  } catch (error) {
    if (error instanceof DatabaseError && error.code === "23505") {
      return res.status(409).json({
        status: "error",
        message: "Cet email est déjà utilisé",
      });
    } else {
      console.error("Erreur lors de l'inscription", error);
      return res.status(500).json({
        status: "error",
        message: "Erreur interne du serveur",
      });
    }
  }
}
