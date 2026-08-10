module TextAnalysis.Frequency
  ( countFrequencies
  , rankFrequencies
  , topFrequencies
  ) where

import Data.List (sort, sortBy)

import TextAnalysis.Types (FrequencyTable)

-- | Conta quantas vezes cada palavra aparece.
--
-- Primeiro a lista é ordenada alfabeticamente.
-- Em seguida, palavras iguais são agrupadas para determinar sua quantidade de ocorrências.
--
-- O resultado é uma tabela de frequência.
countFrequencies :: [String] -> FrequencyTable
countFrequencies palavras =
    contar (sort palavras)
    where
        contar [] = []

        contar (x:xs) =
            let iguais = takeWhile (== x) xs
                resto  = dropWhile (== x) xs
            in (x, 1 + length iguais) : contar resto

-- | Ordena a tabela de frequência.
--
-- Maior frequência primeiro.
-- Em caso de empate, ordem alfabética.
--
-- Dessa forma o ranking sempre será determinístico.
rankFrequencies :: FrequencyTable -> FrequencyTable
rankFrequencies =
    sortBy compara
    where
        compara (p1,f1) (p2,f2)
            | f1 /= f2  = compare f2 f1
            | otherwise = compare p1 p2

-- | Retorna apenas as N palavras mais frequentes.
--
-- Caso N seja menor ou igual a zero, retorna uma lista vazia.
topFrequencies :: Int -> FrequencyTable -> FrequencyTable
topFrequencies n _
    | n <= 0 = []

topFrequencies n tabela = take n tabela
