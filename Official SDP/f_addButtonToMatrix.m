function [outputBackground,outputForeground] = f_addButtonToMatrix(inputButtonWord,inputBackground,inputForeground,spaceOnMatrix,startingRow,startingCol)
% % % % % % % % % % % 
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: Create a button and it's label into scene layers.
%                      Adds left/middle/right button sprites to the background matrix across the width of inputButtonWord, then writes the word into the foreground matrix at the same position. Returns both updated matrices.
%   Function Call
%   Inputs:
%     inputButtonWord - the label for the button; its length sets the button's width
%     inputBackground - background layer matrix (the button sprites go here)
%     inputForeground - foreground layer matrix (the label goes here)
%     spaceOnMatrix - checks whether or not there's enough space on the matrix for the button
%     startingRow - row in the scene where the button goes
%     startingCol - column in the scene where the button's left end goes
%
%   Outputs:
%     outputBackground - background matrix with the button sprites added
%     outputForeground - foreground matrix with the label added
%
%   Text and Figure Displays: This function does not display any text or figures, it only alters sprite on the game matrix.
%
%   Contributors: Gabe Wensinger
%   
% % % % % % % % % % %

% initialize needed variables and sprite numbers
rowButtonIndex = startingRow;
colButtonIndex = startingCol;
workingButtonMatrix = inputBackground;
spr_leftEndButton = 193;
spr_rightEndButton = 195;
spr_midButton = 194;
spaceOnMatrix = width(workingButtonMatrix);
% function here that adds the button sprites in the same space as the words
for i = 1:length(inputButtonWord)
    if i == 1
        % append a left end piece instead
        workingButtonMatrix(rowButtonIndex,colButtonIndex + (i-1)) = spr_leftEndButton;
    elseif i == length(inputButtonWord)
        % append a right end piece instead
        workingButtonMatrix(rowButtonIndex,colButtonIndex + (i-1)) = spr_rightEndButton;
    else
        % append a middle piece
        workingButtonMatrix(rowButtonIndex,colButtonIndex + (i-1)) = spr_midButton;
    end
end
% output both matrices
outputBackground = workingButtonMatrix;
outputForeground = f_addTextToMatrix(inputButtonWord, inputForeground,spaceOnMatrix - startingRow, startingRow, startingCol, false);
end