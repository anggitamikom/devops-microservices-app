const express = require('express');
const app = express();
const port = 3000;

app.get('/', (req, res) => {
    res.send('<h1>Aplikasi UTS DevOps Sukses Berjalan!</h1>');
});

app.listen(port, () => {
    console.log(`Server web UTS berjalan lancar di port ${port}`);
});