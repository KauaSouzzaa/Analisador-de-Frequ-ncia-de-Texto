module TextAnalysis.Normalize
  ( normalizeChar
  , normalizeWord
  , normalizeText
  ) where

import Data.Char (isAlphaNum, isSpace, toLower)

-- | Normaliza um único caractere.
--
-- Letras e números são convertidos para minúsculas.
-- Espaços são preservados.
-- Qualquer sinal de pontuação é substituído por espaço, facilitando posteriormente a separação das palavras.
normalizeChar :: Char -> Char
normalizeChar c
    | isAlphaNum c = toLower c
    | isSpace c    = ' '
    | otherwise    = ' '

-- | Normaliza apenas uma palavra.
--
-- Utilizada principalmente para tratar as palavras do arquivo de palavras ignoradas.
-- Remove caracteres que não sejam letras ou números e converte tudo para minúsculas.
normalizeWord :: String -> String
normalizeWord = filter isAlphaNum . map toLower

-- | Normaliza um texto completo e retorna a lista de palavras normalizadas.
--
-- A lista resultante não deve conter palavras vazias.
-- O resultado é uma lista pronta para ser utilizada na contagem de frequências.
normalizeText :: String -> [String]
normalizeText = filter (not . null) . words . map normalizeChar
