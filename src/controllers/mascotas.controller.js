import Mascota from "../models/Mascota.js";
import { createMascota } from "../validators/mascota.validator.js";

export const create = async (req, res) => {
  try {
    // ✅ Validación con Joi
    const { error, value } = createMascota.validate(req.body, {
      abortEarly: true,
      stripUnknown: true,
    });

    if (error) {
      return res.status(400).json({
        message: "Datos inválidos",
        error: error.details[0].message,
      });
    }

    const mascota = await Mascota.create(value);

    res.status(201).json(mascota);
  } catch (error) {
    console.error("Error creando mascota:", error);
    res.status(500).json({ message: "Error al crear mascota" });
  }
};

export const listByCliente = async (req, res) => {
  try {
    const { id } = req.params;

    // Validación simple del parámetro
    if (isNaN(id)) {
      return res.status(400).json({ message: "ID de cliente inválido" });
    }

    const mascotas = await Mascota.findAll({
      where: { cliente_id: id },
      order: [["fecha_registro", "DESC"]],
    });

    res.json(mascotas);
  } catch (error) {
    console.error("Error listando mascotas:", error);
    res.status(500).json({ message: "Error al obtener mascotas" });
  }
};
