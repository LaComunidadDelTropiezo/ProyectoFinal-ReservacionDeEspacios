//Rutas
const UserModel = require("../models/UserModel.js");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
const fetch = require("node-fetch");
const crypto = require("crypto");
const fs = require('fs');
const { 
    findUserByEmail,
    findUserById,
    findUserByFirstName,
    findUserByFullName,
    findUserByLastName,
    createUser,
    updateImagen
    //findUserByUsername,
    //updateAttempts,
    //saveResetToken
} = require("../models/UserModel.js");

/*
async function validarCaptcha(token){
    const secret = process.env.RECAPTCHA_SECRET;
    const response = await fetch("https://www.google.com/recaptcha/api/siteverify", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: `secret=${secret}&response=${token}`
    });

    const data = await response.json();
    return data.success;
};
*/
// REGISTRO
const register = async (req, res) => {
  const regexEmail = /^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$/i;
  console.log("---------------- Registro ----------------")
  try {
    const { nombre, apellidos, email, password } = req.body;

    console.log(req.body);

    if (!nombre || !apellidos || !email || !password) {
      return res.status(400).json({ msg: "Todos los campos son obligatorios" });
    }

    if (!regexEmail.test(email)) {
      return res.status(400).json({ msg: "El correo no es válido" })
    } 
    
    const existingEmail = await findUserByEmail(email);
    if (existingEmail) {
      return res.status(409).json({ msg: "Este correo ya está registrado" });
    }

    const existingUser = await findUserByFullName(nombre, apellidos);
    if (existingUser) {
      return res.status(409).json({ msg: "Este usuario ya existe" });
    }

    const hashedPassword = await bcrypt.hash(password, 10);

    await createUser(nombre, apellidos, email, hashedPassword);

    res.status(201).json({ msg: "Usuario registrado correctamente" });
  } catch (error) {
    console.error(error);
    res.status(500).json({ msg: "Error al registrar usuario" });
  }
};

// LOGIN
async function login(req, res) {
  const { user, password } = req.body;

  try {
    if (!user && !password) {
      return res
        .status(400)
        .json({ msg: "Debes ingresar usuario y contraseña" });
    }

    const userCorreo = await findUserByEmail(user);
    const userName = await findUserByFirstName(user);

    if (!userCorreo && !userName) {
      return res.status(400).json({ msg: "Credenciales incorrectas" });
    }

    const usuario = userCorreo || userName;

    const validPassword = await bcrypt.compare(password, usuario.password);

    if (!validPassword) {
      return res.status(401).json({
        msg: "Contraseña incorrecta",
      });
    }

    const token = jwt.sign(
      { id: usuario.idUsuarios, email: usuario.email, rol: usuario.rol },
      process.env.JWT_SECRET,
      { expiresIn: "2h" },
    );

    res.json({
      msg: "Login exitoso",
      token,
      usuario: {
        // user: usuario.user,
        nombre: usuario.nombre,
        apellidos: usuario.apellidos,
        email: usuario.email,
        imagen: usuario.imagenPerfil,
        rol: usuario.rol
      }
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ msg: "Error en login" });
  }
}

async function getUsuarioByID(req, res) {
  console.log("---------------- getUsuarioByID ----------------");
  const { id } = req.params;

  try {
    //const usuario = await findUserByUsername(user);
    const usuario = await findUserById(id);

    if (!usuario) {
      return res.status(400).json({ msg: "Usuario no encontrado" });
    }

    res.json({
      msg: "Información encontrada",
      usuario: {
        nombre: usuario.nombre,
        apellidos: usuario.apellidos,
        email: usuario.email,
        imagenPerfil: usuario.imagenPerfil,
      },
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ msg: "Error en buscar información" });
  }
  try {
  } catch (error) {
    console.error(error);
    res.status(500).json({ msg: "Error en buscar información" });
  }
}

async function esUsuario(req, res) {
  console.log("---------------- isUser ----------------");
  try {
    console.log("Acceso al Usuario");
    res.status(200).json({
      message: "El usuario tiene una sesion iniciada",
    });
  } catch (error) {
    console.error("Error: error al comprobar usuario", error);
    res.status(500).json({ mensaje: "Error al comprobar usuario" });
  }
}

async function esAdmin(req, res) {
  try {
    res.status(200).json({
      message: "El usuario es un Administrador",
    });
  } catch (error) {
    console.error("Error: error al comprobar administrador", error);
    res.status(500).json({ mensaje: "Error al comprobar administrador" });
  }
}

async function datosUsuario(req, res) {
  //const { user, password } = req.body;
  const { id } = req.user;

  try {
    //const usuario = await findUserByUsername(user);
    const usuario = await findUserById(id);

    if (!usuario) {
      return res.status(400).json({ msg: "Usuario no encontrado" });
    }

    res.json({
      msg: "Información encontrada",
      usuario: {
        id: usuario.id,
        nombre: usuario.nombre,
        apellidos: usuario.apellidos,
        email: usuario.email,
        imagenPerfil: usuario.imagenPerfil,
      },
    });
  } catch (error) {
    console.error(error);
    res.status(500).json({ msg: "Error en buscar información" });
  }
}

const actualizarImagen = async (req, res) => {
  console.log("** ENTRAR UPDATE **");
  try {
    if (!req.file) {
      return res.status(400).json({ mensaje: "No se recibió ninguna imagen" });
    }

    const { id } = req.user;

    const nombreImagen = req.file.filename;
    const idImagen = await updateImagen(nombreImagen, id);
    res.status(201).json({
      msg: "La imagen se guardo correctamente",
      id: idImagen,
      nombre: nombreImagen,
    });
  } catch (error) {
    console.error("Error al guardar imagen:", error);
    if (req.file) {
      fs.unlink(req.file.path, (err) => {
        if (err) console.error(err);
      });
    }
    res.status(500).json({ mensaje: "Error al guardar la imagen" });
  }
};

module.exports = {
  //validarCaptcha,
  register,
  login,
  esUsuario,
  esAdmin,
  getUsuarioByID,
  datosUsuario,
  actualizarImagen,
};
