module TextAnalysis.Types
  ( TextStats(..)
  , FrequencyTable
  ) where

-- | Estrutura que armazena todas as estatísticas calculadas a partir de um texto.
-- Esses dados são produzidos pela função 'basicStats' e utilizados posteriormente para construir os relatórios.

-- lineCount          -> quantidade de linhas do texto.
-- wordCount          -> quantidade total de palavras normalizadas.
-- charCount          -> quantidade de caracteres do texto original.
-- distinctWordCount  -> quantidade de palavras diferentes.
data TextStats = TextStats
  { lineCount :: Int
  , wordCount :: Int
  , charCount :: Int
  , distinctWordCount :: Int
  } deriving (Eq, Show)

-- | Tabela de frequências de palavras normalizadas.
-- Cada elemento da lista possui o formato: ("palavra", quantidade)
type FrequencyTable = [(String, Int)]
