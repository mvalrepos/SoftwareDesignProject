function [outputMatrix] = f_addTextToMatrix(inputWord,spaceOnMatrix,startingRow,startingCol)
%UNTITLED5 Summary of this function goes here
%   Detailed explanation goes here

titleTextMatrix = f_wordToMatrix(inputWord, spaceOnMatrix - (startingCol - 1),true);
outputMatrix = f_appendWordToMatrix(inputMatrix, titleTextMatrix, startingRow, startingCol);

end