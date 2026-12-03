const express = require('express');
const router = express.Router();

const{
    findHistorialById,
    postHistorial,
    getAllHistorial,
    findHistorialById
} = require("../Controllers/Historial.Controller.js");