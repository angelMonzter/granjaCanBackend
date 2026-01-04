import cors from "cors";
import "dotenv/config";
import express from "express";
import sequelize from "./config/database.js";

import authRoutes from "./routes/auth.routes.js";
import mascotasRoutes from "./routes/mascotas.routes.js";

const app = express();

app.use(cors());
app.use(express.json());

app.use("/api/auth", authRoutes);
app.use("/api/mascotas", mascotasRoutes);

try {
  await sequelize.authenticate();
  console.log("DB conectada");

  app.listen(4000, () => {
    console.log("Servidor en puerto 4000");
  });
} catch (error) {
  console.error("Error al conectar DB:", error);
}
