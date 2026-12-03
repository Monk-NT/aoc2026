module Robot.RobotState where

data RobotState 
  = Red
  | Orange
  | Yellow
  | Green
  | Blue
  | Violet
  | Error deriving (Show, Eq)

getState :: Char -> RobotState
getState 'r' = Red
getState 'o' = Orange
getState 'y' = Yellow
getState 'g' = Green
getState 'b' = Blue
getState 'v' = Violet
getState _   = Error

nextState :: RobotState -> RobotState
nextState Red = Orange
nextState Orange = Yellow
nextState Yellow = Green
nextState Green = Blue
nextState Blue = Violet
nextState Violet = Red
nextState Error = Error

countTransitions :: RobotState -> RobotState -> Integer
countTransitions currentState finalState = 
    if nextState currentState == finalState 
      then 1
    else  1 + countTransitions (nextState currentState) finalState


