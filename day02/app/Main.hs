{-# OPTIONS_GHC -Wno-incomplete-patterns #-}
module Main where

import Robot.RobotState
import System.Environment (getArgs)
import System.Exit (die)
import Data.List

main :: IO ()
main = do
  args <- getArgs
  case args of
    (filename : _) -> do
      contents <- readFile filename
      print (calculateDistance Red (prepareStateList contents))
      print (calculateDistance Red (maxDistanceList $ prepareStateList contents))
    [] -> die "Missing filename"


prepareStateList :: String -> [RobotState]
prepareStateList = map getState . filter (`elem` "roygbv")

calculateDistance :: RobotState -> [RobotState] -> Integer
calculateDistance curState (state:rest) = countTransitions curState state + calculateDistance state rest
calculateDistance _ [] = 0


findNextMaxTransition :: RobotState -> [RobotState] -> Integer -> RobotState -> RobotState
findNextMaxTransition curState (nstate:rest) count currMax =
  if count < countTransitions curState nstate
    then findNextMaxTransition curState rest (countTransitions curState nstate) nstate
  else findNextMaxTransition curState rest count currMax
findNextMaxTransition _ [] _ nState = nState


findFirstTransition :: [RobotState] -> RobotState
findFirstTransition states@(firstState:_) = findNextMaxTransition Red states 0 firstState

createNewList :: RobotState -> [RobotState] -> [RobotState]
createNewList seedState states =
  case delete seedState states of
    [] -> []
    rest@(fs:_) -> nextMax : createNewList nextMax rest
      where nextMax = findNextMaxTransition seedState rest 0 fs

maxDistanceList :: [RobotState] -> [RobotState]
maxDistanceList sts = initialTr : createNewList initialTr sts
  where initialTr = findFirstTransition sts
