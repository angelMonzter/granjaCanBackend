import Joi from "joi";

export const createMascota = Joi.object({
  cliente_id: Joi.number().required(),
  nombre: Joi.string().required(),
  raza: Joi.string().allow(null, ""),
  edad: Joi.number().integer().min(0).allow(null),
  imagen_principal: Joi.string().uri().allow(null, ""),
  observaciones: Joi.string().allow(null, ""),
  yoosee_link: Joi.string().uri().allow(null, ""),
});
