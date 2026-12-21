const { exec } = require('child_process');

function calculate(userInput) {
  return eval(userInput);
}

function run(userCommand) {
  exec(userCommand);
}

module.exports = { calculate, run };
