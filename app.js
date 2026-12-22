const express = require('express');
const { exec } = require('child_process');
const app = express();

app.get('/greet', (req, res) => {
  res.send('<h1>Hello ' + req.query.name + '</h1>');
});

function ping(host) {
  exec('ping -c 1 ' + host);
}
app.get('/ping', (req, res) => {
  ping(req.query.host);
  res.send('ok');
});

app.listen(3000);
