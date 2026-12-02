function [outputBackground, outputForeground] = f_updateInventory(inputFoodSprite,inputCartSize,inputBackground,inputForeground,startingRow,startingCol,currentSpotOfInventory,inventoryClearing)
% % % % % % % % % % % 
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: Update the inventory on the game screen if a food is picked up.
%
%   Function Call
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
%
%   Text and Figure Displays: This function does not display any text or figures, it only alters sprite on the game matrix.
%
%   Contributors: Gabe Wensinger
%   
% % % % % % % % % % %

% Instantiate our starting values and the values we'll use in the function
rowIndex = startingRow;
colIndex = startingCol;
workingBackgroundMatrix = inputBackground;
workingForegroundMatrix = inputForeground;

% Sprites for the backing of the inventory
spr_leftEndButton = 193;
spr_rightEndButton = 195;
spr_midButton = 194;

% The text before the actual inventory so the user knows what it is
cartWordAppended = 'Cart: ';

% Add the text mentioned above to the matrix and shift the column index the length of the text above
workingBackgroundMatrix = f_addTextToMatrix(cartWordAppended, workingBackgroundMatrix, length(workingBackgroundMatrix), rowIndex, colIndex, false);
colIndex = colIndex + length(cartWordAppended);

% A for loop that creates the background for the cart, given the size of the cart, adds the food sprite, or clears the inventory if needed.
for i = 1:inputCartSize  
    if i == 1 
        % If at the start of the inventory slots, add a rounded edge
        workingBackgroundMatrix(rowIndex,colIndex + (i-1)) = spr_leftEndButton;
    elseif i == inputCartSize 
        % If at the end of the inventory slots, add a rounded edge
        workingBackgroundMatrix(rowIndex,colIndex + (i-1)) = spr_rightEndButton;
    else 
        % Otherwise just do the standard slot
        workingBackgroundMatrix(rowIndex,colIndex + (i-1)) = spr_midButton;
    end
    
    if i == currentSpotOfInventory && ~inventoryClearing
        % Write the input food sprite to the next open slot 
        workingForegroundMatrix(rowIndex,colIndex + (i-1)) = inputFoodSprite;
    end
    
    if inventoryClearing
        % If the inventory is meant to be cleared on this call, rewrite all the slots in the inventory areas to be blank
        workingForegroundMatrix(rowIndex,colIndex + (i-1)) = 1; 
    end
end

% Output both working background and foreground after loop is finished
outputBackground = workingBackgroundMatrix;
outputForeground = workingForegroundMatrix; 

end