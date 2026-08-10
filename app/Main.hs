module Main (main) where

import System.Environment (getArgs)
import System.Exit (die)

import TextAnalysis.Frequency
  ( countFrequencies
  , rankFrequencies
  , topFrequencies
  )
import TextAnalysis.Normalize (normalizeText, normalizeWord)
import TextAnalysis.Report (buildPrettyReport, buildMarkdownReport)
import TextAnalysis.Statistics (basicStats)

import Data.List (isSuffixOf)

-- | Estrutura utilizada para armazenar todas as opções informadas pelo usuário na linha de comando.
--
-- Exemplo:
--
-- cabal run analisador-texto -- dados/exemplo.txt
--     --top 20
--     --ignore ignoradas.txt
--     --output relatorio.md
data Options = Options
  { inputFile  :: FilePath
  , topN       :: Int
  , ignoreFile :: Maybe FilePath
  , outputFile :: Maybe FilePath
  }

defaultTopN :: Int
defaultTopN = 10

-- | Interpreta os argumentos fornecidos na linha de comando.
--
-- A função percorre todos os parâmetros recebidos, validando cada opção e preenchendo a estrutura Options.
parseArgs :: [String] -> Either String Options
parseArgs [] =
    Left "Uso: cabal run analisador-texto -- CAMINHO_DO_ARQUIVO [--top N] [--ignore ARQUIVO] [--output ARQUIVO]"

parseArgs (path:args) =
    go (Options path defaultTopN Nothing Nothing) args
  where
    go opts [] = Right opts

    go opts ("--top":n:xs) =
        case reads n of
            [(k,"")] | k > 0 ->
                go (opts { topN = k }) xs
            _ ->
                Left "O valor de --top deve ser um número inteiro positivo."

    go opts ("--ignore":arq:xs) =
        go (opts { ignoreFile = Just arq }) xs

    go opts ("--output":arq:xs) =
        go (opts { outputFile = Just arq }) xs

    go _ _ =
        Left "Uso: cabal run analisador-texto -- CAMINHO_DO_ARQUIVO [--top N] [--ignore ARQUIVO] [--output ARQUIVO]"

-- | Função principal da aplicação.
--
-- 1. Lê os argumentos da linha de comando.
-- 2. Carrega o arquivo de entrada.
-- 3. Lê as palavras ignoradas (caso exista arquivo).
-- 4. Normaliza o texto.
-- 5. Calcula as estatísticas.
-- 6. Conta e ordena as frequências.
-- 7. Gera o relatório.
-- 8. Exibe no terminal ou salva em arquivo.
main :: IO ()
main = do
    args <- getArgs
    options <- either die pure (parseArgs args)

    content <- readFile (inputFile options)

    ignored <-
        case ignoreFile options of
            Nothing ->
                pure []

            Just arq -> do
                txt <- readFile arq
                pure $
                    filter (not . null) $
                    map normalizeWord (lines txt)

    let stats = basicStats content

        palavras =
            filter (`notElem` ignored)
            (normalizeText content)

        ranking =
            topFrequencies (topN options)
            . rankFrequencies
            . countFrequencies
            $ palavras

        report = buildPrettyReport stats ranking
        
    -- Caso o usuário tenha informado --output, o relatório é salvo no arquivo indicado.
    case outputFile options of
        Nothing ->
            putStrLn report

        Just arq -> do
            let conteudo =
                    if ".md" `isSuffixOf` arq
                    then buildMarkdownReport stats ranking
                    else report

            writeFile arq conteudo
            putStrLn conteudo
            putStrLn ("Relatório salvo em: " ++ arq)