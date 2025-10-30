Algoritmo "Sinais_Alien_Matriz"

Var
   sinais: vetor[1..5,1..5] de inteiro
   i: inteiro
   j: inteiro
   total: inteiro
   qtde_linha: inteiro

Inicio
   Escreval("Digite os sinais (0 = silêncio, 1 = sinal):")
   total <- 0

   // Leitura da matriz e análise inicial
   Para i de 1 ate 5 faca
      qtde_linha <- 0
      Para j de 1 ate 5 faca
         Leia(sinais[i,j])
         total <- total + sinais[i,j]
         qtde_linha <- qtde_linha + sinais[i,j]
      FimPara

      Se (qtde_linha > 3) entao
         Escreval("Atividade intensa na linha ", i)
      FimSe
   FimPara

   // Exibição do total geral
   Escreval("")
   Escreval("Total de sinais detectados: ", total)

   // Exibição da matriz completa
   Escreval("")
   Escreval("------- MATRIZ DE SINAIS DETECTADOS------")
   Para i de 1 ate 5 faca
      Para j de 1 ate 5 faca
         Escreva(sinais[i,j], " ")
      FimPara
      Escreval("")
   FimPara

   // Relatório por linha
   Escreval("")
   Escreval("------- RELATÓRIO POR LINHA --------")
   Para i de 1 ate 5 faca
      qtde_linha <- 0
      Para j de 1 ate 5 faca
         qtde_linha <- qtde_linha + sinais[i,j]
      FimPara
      Escreval("Linha ", i, ": ", qtde_linha, " sinais")
   FimPara

   // Relatório final com análises conclusivas
   Escreval("")
   Escreval("------- RELATÓRIO FINAL ------")
   Escreval("Total de sinais detectados: ", total)

   Se (total = 0) entao
      Escreval("Nenhum sinal detectado. Tudo está silencioso.")
   Senao
      Se (total < 10) entao
         Escreval("Atividade fraca.")
      Senao
         Se (total <= 20) entao
            Escreval("Atividade moderada.")
         Senao
            Escreval("Atividade alienígena intensa!")
         fimSe
      fimse
   fimse


Fimalgoritmo
