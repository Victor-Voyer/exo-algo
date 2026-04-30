// Exercice 1 — Aplatir un tableau imbriqué (récursif)

const tab = [1, [2, [3, 4]], [5, 6]];
const newTab = [];

function getFlatArray(tab) {
  for (let i = 0; i < tab.length; i++) {
    if (typeof tab[i] === 'number') {
      newTab.push(tab[i]);
    } else {
      getFlatArray(tab[i]);
    }
  }
}

getFlatArray(tab);
console.log(newTab);

// Exercice 2 — Machine à états — feux tricolores

const transitions = {
  ROUGE: "VERT",
  VERT: "ORANGE",
  ORANGE: "ROUGE"
};

const messages = {
  "ROUGE": "Passage interdit",
  "ORANGE": "Préparez-vous à vous arrêter",
  "VERT": "Vous pouvez passer"
}

function nextStat(stat){
  return transitions[stat];
}

function canPass(stat) {
  return stat === "VERT"
}

let stat = "ROUGE";

for(let i = 0; i < 6; i++ ){
  console.log(`${stat} - ${messages[stat]}`);
  stat = nextStat(stat)
}
