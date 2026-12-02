function [outputMatrix] = f_addTextToMatrix(inputText,inputMatrix,spaceOnMatrix,startingRow,startingCol,isTextFormatted)
% % % % % % % % % % % 
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: A concatenation of two other functions to reduce complexity in code.
%
%   Function Call
%   Inputs:
%     inputText - the string/text that we want to append to the matrix
%     inputMatrix - the matrix we are appending the text to 
%     spaceOnMatrix - the width on the background we have (usually input looks like (width(background) or length(background))
%     startingRow - the row index that the text matrix will be stamped into the input matrix
%     startingCol - the column index that the text matrix will be stamped into the input matrix
%     isTextFormatted - a boolean that toggles the text formatting setting
%
%   Outputs:
%     outputMatrix - the new updated matrix with the text matrix stamped in
%
%   Text and Figure Displays: This function does not display any text or figures, it only calls other functions.
%
% % % % % % % % % % %
titleTextMatrix = f_wordToMatrix(inputText, spaceOnMatrix - (startingCol - 1), isTextFormatted);
outputMatrix = f_appendTextToMatrix(inputMatrix, titleTextMatrix, startingRow, startingCol);
end