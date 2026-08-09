function scr_dialogo_get(_nome) {
    switch (_nome) {
        case "intro":
            return [
                "Você está viajando, há muito tempo na estrada, fugindo da seca, da fome e da miséria.",
                "Enfim, depois de muito caminhar por vales desérticos esquecidos por Deus, encontra uma cidade: não tão grande, não tão pequena, mas do tamanho certo para recomeçar.",
                "Ao dar os primeiros passos pelas ruelas, você investiga o próprio bolso para contar as moedas:",
				"— “Não é o bastante!”",
				"Então, ao caminhar mais alguns metros, você nota uma figura de aparência intimidadora sentada em um banco diante de uma mesa.",
				"Você se aproxima com receio.",
				"A figura, de olhos penetrantes, examina você com curiosidade, e, antes que você tente dizer qualquer coisa, ela propõe uma aposta."

            ];
			
		case "goodending":
			return [
				"Parabéns, jamais deve-se confiar em estranhos, ainda mais aqueles que te convidam para apostas!"
			];

        default:
            show_debug_message("scr_dialogo_get: diálogo '" + string(_nome) + "' não encontrado.");
            return ["..."];
    }
}