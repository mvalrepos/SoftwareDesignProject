function [createdMatrix] = f_createBasicScene(amountOfRows,amountOfColumns)
% % % % % % % % % % %
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: Creates a matrix that uses a predetermined template of only walls on the corresponding edges and blank space everywhere else.
%
%   Function Call
%   Inputs:
%     amountOfRows - the amount of rows you want the matrix to have
%     amountOfColumns - the amount of columns you want the matrix to have
%
%   Outputs:
%     createdMatrix - the desired matrix with the desired amount of rows and columns
%
%   Text and Figure Displays: This function does not create or display any text or scenes, it only creates a matrix based on input parameters.
%
% % % % % % % % % % %

% initialize all needed sprites
spr_blank = 1;
TL_Wall = 625;
TM_Wall = 626;
TR_Wall = 627;
LM_Wall = 657;
RM_Wall = 659;
BL_Wall = 689;
BM_Wall = 690;
BR_Wall = 691;

% create a matrix that will be edited and output filled with blank sprites
workingMatrix = ones(amountOfRows,amountOfColumns);

% nested for loop that goes one by one through the matrix 
% as the loops travel through the matrix, change the value to correspond to its place on the matrix
% e.g. bottom of the matrix and not in the corners becomes bottom middle walls.
for i = 1:height(workingMatrix)
    for j = 1:length(workingMatrix)
        if (i == 1 && j == 1) 
            workingMatrix(i,j) = TL_Wall;
        elseif (i == height(workingMatrix) && j == 1)
            workingMatrix(i,j) = BL_Wall;
        elseif (i == 1 && j == length(workingMatrix))
            workingMatrix(i,j) = TR_Wall;
        elseif (i == height(workingMatrix) && j == length(workingMatrix))
            workingMatrix(i,j) = BR_Wall;
        elseif (i == 1)
            workingMatrix(i,j) = TM_Wall;
        elseif (i == height(workingMatrix))
            workingMatrix(i,j) = BM_Wall;
        elseif (j == 1)
            workingMatrix(i,j) = LM_Wall;
        elseif (j == length(workingMatrix))
            workingMatrix(i,j) = RM_Wall;
        else
            workingMatrix(i,j) = spr_blank;
        end
    end
end

% output the matrix after the nested for loops
createdMatrix = workingMatrix;
end