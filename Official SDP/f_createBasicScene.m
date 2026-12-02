function [createdMatrix] = f_createBasicScene(amountOfRows,amountOfColumns)
% Creates a matrix that is a scene with only walls and blank space anywhere there 
% is not a wall.
%
% Inputs:
%   amountOfRows - the amount of rows you want the matrix to have
%   amountOfColumns - the amount of columns you want the matrix to have
%
% Outputs:
%   createdMatrix - the desired matrix with the desired amount of rows and columns
%

spr_blank = 1;
TL_Wall = 625;
TM_Wall = 626;
TR_Wall = 627;
LM_Wall = 657;
RM_Wall = 659;
BL_Wall = 689;
BM_Wall = 690;
BR_Wall = 691;

workingMatrix = ones(amountOfRows,amountOfColumns);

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

createdMatrix = workingMatrix;

end