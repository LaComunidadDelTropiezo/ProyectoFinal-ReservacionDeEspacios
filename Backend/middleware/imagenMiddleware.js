const multer = require('multer');
const path = require('path');
const crypto = require('crypto');
const fs = require('fs');

const rutaImagenes = path.join(__dirname, '../images');

if(!fs.existsSync(rutaImagenes)){
    fs.mkdirSync(rutaImagenes, { recursive: true });
}

const almacenamiento = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, rutaImagenes);
    },
    filename: (req, file, cb) => {
        const extension = path.extname(file.originalname);
        const nombre = crypto.randomUUID() + extension;
        cb(null, nombre);
    }
});

const fileFilter = (req, file, cb) => {
    const extensionesPermitidas = [ '.jpg', '.jpeg', '.png', '.webp'];
    const extension = path.extname(file.originalname).toLowerCase();
    if(extensionesPermitidas.includes(extension) && file.mimetype.startsWith('image/')){
        cb(null, true);
    }
    else{
        cb(new Error('Formato de imagen no permitido'));
    }
};

const upload = multer({
    storage: almacenamiento,
    fileFilter: fileFilter,
    limits: { fileSize: 5 * 1024 * 1024 }
});

module.exports = upload;