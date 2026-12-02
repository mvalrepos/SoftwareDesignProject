function [outputMatrix] = f_appendTextToMatrix(inputMatrix,inputTextMatrix,startingRow,startingCol)
% % % % % % % % % % % 
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: Stamp a matrix containing text into a scene matrix, return the scene matrix with the text stamped in, starting from the indexed corner.
%
%   Function Call
%   Inputs:
%     inputMatrix - the matrix we are appending the text to 
%     inputWordMatrix - the text matrix (usually created by f_wordToMatrix)
%     startingRow - the row index that the text matrix will be stamped into the input matrix
%     startingCol - the column index that the text matrix will be stamped into the input matrix
%
%   Outputs:
%     outputMatrix - the new updated matrix with the text matrix stamped in
%
%   Text and Figure Displays: This function does not display any text or figures, it only alters sprites on a matrix.
%   
% % % % % % % % % % %

% matrix we work in (the actual scene we're putting the word in)
workingMatrix = inputMatrix;
% matrix of word we input
textMatrix = inputTextMatrix;

% column index starting at the according column based on input
columnIndex = startingCol;
% row index starting at the according row based on input
rowIndex = startingRow;

% make sure the word actually fits in the scene before we start writing
if startingRow < 1 || startingCol < 1 || ...
        startingRow + height(textMatrix) - 1 > height(workingMatrix) || ...
        startingCol + width(textMatrix) - 1 > width(workingMatrix)
    error('f_appendWordToMatrix:outOfBounds', 'Word does not fit in the scene at the given position.');
end

% loops for however many rows we have in the text matrix
for i = 1:height(textMatrix)
    % nested loop that loops for however many columns we have
    % (width, not length: length returns the larger dimension)
    for j = 1:width(textMatrix)
        % change the value at the row and column we want the word to the sprite of the letter in the word at that point
        workingMatrix(rowIndex,columnIndex) = textMatrix(i,j);
        % move over to the next column
        columnIndex = columnIndex + 1;
    end
    
    % when we've gone all the way through the first row of the word, go to the next and restart from starting column
    rowIndex = rowIndex + 1;
    columnIndex = startingCol;
end
outputMatrix = workingMatrix;
end