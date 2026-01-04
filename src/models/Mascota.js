import { DataTypes } from "sequelize";
import sequelize from "../config/database.js";
import Cliente from "./Cliente.js";

const Mascota = sequelize.define(
  "mascotas",
  {
    mascota_id: {
      type: DataTypes.INTEGER,
      primaryKey: true,
      autoIncrement: true,
    },
    nombre: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    raza: {
      type: DataTypes.STRING,
    },
    edad: {
      type: DataTypes.INTEGER,
    },
    imagen_principal: {
      type: DataTypes.TEXT,
    },
    observaciones: {
      type: DataTypes.TEXT,
    },
    yoosee_link: {
      type: DataTypes.STRING(500),
    },
  },
  {
    timestamps: false,
  }
);

// Relaciones
Mascota.belongsTo(Cliente, {
  foreignKey: "cliente_id",
  as: "cliente",
});

Cliente.hasMany(Mascota, {
  foreignKey: "cliente_id",
  as: "mascotas",
});

export default Mascota;
