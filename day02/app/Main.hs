module Main where

import Robot.RobotState
import System.Environment (getArgs)
import System.Exit (die)

main :: IO ()
main = do
  args <- getArgs
  case args of
    (filename : _) -> do
      contents <- readFile filename
      print (calculateDistance Red (prepareStateList contents))
    [] -> die "Missing filename"


prepareStateList :: String -> [RobotState]
prepareStateList = map getState . filter (`elem` "roygbv")

calculateDistance :: RobotState -> [RobotState] -> Integer
calculateDistance curState (state:rest) = countTransitions curState state + calculateDistance state rest
calculateDistance _ [] = 0

