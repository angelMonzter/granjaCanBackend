import { Router } from "express";
import { create, listByCliente } from "../controllers/mascotas.controller.js";
import auth from "../middlewares/auth.middleware.js";

const router = Router();

router.post("/", auth, create);
router.get("/cliente/:id", auth, listByCliente);

export default router;
