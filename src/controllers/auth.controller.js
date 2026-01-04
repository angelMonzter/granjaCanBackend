import bcrypt from "bcryptjs";
import jwt from "jsonwebtoken";
import Usuario from "../models/Usuario.js";

export const login = async (req, res) => {
  try {
    const { correo, password } = req.body;

    const user = await Usuario.findOne({ where: { correo } });
    if (!user) {
      return res.status(404).json({ message: "Usuario no encontrado" });
    }

    const ok = await bcrypt.compare(password, user.password);
    if (!ok) {
      return res.status(401).json({ message: "Credenciales inválidas" });
    }

    const token = jwt.sign(
      { id: user.usuario_id, tipo: user.tipo_usuario },
      process.env.JWT_SECRET,
      { expiresIn: "8h" }
    );

    // 🔒 Nunca regreses la contraseña
    const { password: _, ...userSafe } = user.toJSON();

    res.json({
      token,
      user: userSafe,
    });
  } catch (error) {
    console.error("Login error:", error);
    res.status(500).json({ message: "Error interno del servidor" });
  }
};
