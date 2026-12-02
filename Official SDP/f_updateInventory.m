function [outputBackground, outputForeground] = f_updateInventory(inputFoodSprite,inputCartSize,inputBackground,inputForeground,startingRow,startingCol,currentSpotOfInventory,inventoryClearing)
%F_UPDATEINVENTORY Update the inventory on the game screen if a food is picked up.
%   detailing here
%
%   Inputs:
%     inputFoodSprite - the sprite of the food that is being added to the inventory
%     inputBackground - the background that the inventory will be added to (has background sprites)
%     inputForeground - the foreground that the inventory will be added to (has food sprites)
%     startingRow - the row where the inventory starts (in case we need to change location) (row 12)
%     startingCol - the column where the inventory starts (in case we need to change location) (col 2)
%     currentSpotOfInventory - the current slot where the food needs to be put (the next available open slot)
%     inventoryClearing - is the inventory being cleared on this call?
%
%   Outputs:
%     outputBackground - the new updated background matrix with the updated inventory values
%     outputForeground - the updated foreground matrix with the updated inventory values

rowIndex = startingRow;
colIndex = startingCol;
workingBackgroundMatrix = inputBackground;
workingForegroundMatrix = inputForeground;

% just using button sprites for ease of use, may change later
spr_leftEndButton = 193;
spr_rightEndButton = 195;
spr_midButton = 194;

cartWordAppended = 'Cart: ';

workingBackgroundMatrix = f_addWordToMatrix(cartWordAppended, workingBackgroundMatrix, length(workingBackgroundMatrix), rowIndex, colIndex, false);

colIndex = colIndex + length(cartWordAppended);

for i = 1:inputCartSize  
    if i == 1
        % append a left end piece instead
        workingBackgroundMatrix(rowIndex,colIndex + (i-1)) = spr_leftEndButton;
    elseif i == inputCartSize
        % append a right end piece instead
        workingBackgroundMatrix(rowIndex,colIndex + (i-1)) = spr_rightEndButton;
    else
        % append a middle piece
        workingBackgroundMatrix(rowIndex,colIndex + (i-1)) = spr_midButton;
    end
    
    if i == currentSpotOfInventory && ~inventoryClearing
        % add food sprite to slot 
        workingForegroundMatrix(rowIndex,colIndex + (i-1)) = inputFoodSprite;
    end
    
    if inventoryClearing
        workingForegroundMatrix(rowIndex,colIndex + (i-1)) = 1; %blank sprite
    end
end

outputBackground = workingBackgroundMatrix;
outputForeground = workingForegroundMatrix; 

end