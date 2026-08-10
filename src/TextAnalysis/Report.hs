module TextAnalysis.Report
  ( formatStats
  , formatFrequency
  , buildReport
  , buildPrettyReport
  , buildMarkdownReport
  ) where
import TextAnalysis.Types (FrequencyTable, TextStats(..))

-- | Formata as estatísticas básicas para exibição no terminal.
formatStats :: TextStats -> String
formatStats stats =
    unlines
        [ "Linhas: " ++ show (lineCount stats)
        , "Palavras: " ++ show (wordCount stats)
        , "Caracteres: " ++ show (charCount stats)
        , "Palavras distintas: " ++ show (distinctWordCount stats)
        ]

-- | Converte a tabela de frequência em texto.
--
-- Cada linha contém uma palavra e sua quantidade de ocorrências.
formatFrequency :: FrequencyTable -> String
formatFrequency =
    unlines .
    map (\(palavra,qtd) -> palavra ++ ": " ++ show qtd)

-- | Constrói o relatório em formato texto completo.
buildReport :: TextStats -> FrequencyTable -> String
buildReport stats tabela =
    "Relatório\n"
    ++ "==========\n\n"
    ++ formatStats stats
    ++ "\nRanking:\n"
    ++ formatFrequency tabela

-- | Gera um relatório em Markdown.
--
-- Esse formato pode ser aberto diretamente no GitHub, VS Code ou convertido facilmente para PDF.
buildMarkdownReport :: TextStats -> FrequencyTable -> String
buildMarkdownReport stats tabela =
    unlines $
        [ "# Relatório de Análise de Texto"
        , ""
        , "## Estatísticas"
        , ""
        , "- Linhas: " ++ show (lineCount stats)
        , "- Palavras: " ++ show (wordCount stats)
        , "- Caracteres: " ++ show (charCount stats)
        , "- Palavras distintas: " ++ show (distinctWordCount stats)
        , ""
        , "## Ranking das palavras"
        , ""
        , "| Palavra | Frequência |"
        , "|:--------|-----------:|"
        ]
        ++ map linha tabela
  where
    linha (palavra, qtd) =
        "| " ++ palavra ++ " | " ++ show qtd ++ " |"

-- | Gera um relatório formatado para visualização no terminal.
--
-- Adiciona divisórias e alinhamento para tornar a leitura mais agradável.
buildPrettyReport :: TextStats -> FrequencyTable -> String
buildPrettyReport stats tabela =
    unlines
        [ "\nRelatório de Análise de Texto"
        , "============================="
        , ""
        , "Estatísticas"
        , "------------"
        , "Linhas: " ++ show (lineCount stats)
        , "Palavras: " ++ show (wordCount stats)
        , "Caracteres: " ++ show (charCount stats)
        , "Palavras distintas: " ++ show (distinctWordCount stats)
        , ""
        , "Ranking"
        , "------------"
        ]
    ++ unlines (zipWith formatar [1 :: Int ..] tabela)
  where
    formatar pos (palavra, qtd) =
        show pos ++ ". "
        ++ palavra
        ++ replicate (15 - min 15 (length palavra)) ' '
        ++ show qtd