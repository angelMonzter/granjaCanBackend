import { DataTypes } from "sequelize";
import sequelize from "../config/database.js";
import Usuario from "./Usuario.js";

const Cliente = sequelize.define(
  "clientes",
  {
    cliente_id: {
      type: DataTypes.INTEGER,
      primaryKey: true,
      autoIncrement: true,
    },
    nombre: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    telefono: {
      type: DataTypes.STRING,
    },
    direccion: {
      type: DataTypes.TEXT,
    },
  },
  {
    timestamps: false,
  }
);

// Relaciones
Cliente.belongsTo(Usuario, {
  foreignKey: "usuario_id",
  as: "usuario",
});

Usuario.hasOne(Cliente, {
  foreignKey: "usuario_id",
  as: "cliente",
});

export default Cliente;
