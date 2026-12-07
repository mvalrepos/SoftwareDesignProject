function [gameState, isInventoryCleared] = f_generateClearInventoryScreen(templateMatrix)
% % % % % % % % % % % 
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: A screen that shows up to confirm whether or not the player wants to clear their inventory.
%
%   Function Call
%   Inputs:
%     templateMatrix - menu background matrix (walls and blank tiles) to draw on
%
%   Outputs:
%     gameState - true if the player clicked Yes, false if they clicked No
%     isInventoryCleared - the food's name (same as foodChar)
%
%   Text and Figure Displays: This function does create a new figure, that pops up to query the user whether or not they want to clear their inventory.
%   
% % % % % % % % % % %

% Initialize the scene and need variables
clearInventory_scene = simpleGameEngine('updatedretro_pack.png',16,16,5,[95,115,95]);
spr_blank = 1;
spr_yes = 824;
spr_no = 827;
background = templateMatrix;
% initialize game state as false incase anything happens and this function doesnt execute properly
gameState = false;

startingRowForTitleText = 3;
startingColForTitleText = 2;
startingRowForDetailText = 5;
startingColForDetailText = 3;
pickupPromptRow = 8;
pickupPromptCol = 12;

clickCorrect = false;
clearInventoryText = 'Clear the Inventory';
wantToClearText = 'Are you sure you want to clear the inventory?';

% food name as the title
background = f_addTextToMatrix(clearInventoryText, background, length(background), startingRowForTitleText, startingColForTitleText, false);

background = f_addTextToMatrix(wantToClearText, background, length(background), startingRowForDetailText, startingColForDetailText, true);

% add prompt text
background = f_addTextToMatrix('{ : }', background, length(background), pickupPromptRow, pickupPromptCol, false);
foreground = spr_blank * ones(size(background));
drawScene(clearInventory_scene, background, foreground);
% keep waiting for clicks until the player clicks the yes or no sprite
while ~clickCorrect
    [rowClicked,colClicked] = getMouseInput(clearInventory_scene);
    % find where the yes and no sprites are on the screen
    [yRow,yCol] = find(background == spr_yes);
    [nRow,nCol] = find(background == spr_no);
    if ((yRow == rowClicked) && (yCol == colClicked))
        % clicked yes: pick it up
        isInventoryCleared = true;
        clickCorrect = true;
    elseif ((nRow == rowClicked) && (nCol == colClicked))
        % clicked no: leave it
        isInventoryCleared = false;
        clickCorrect = true;
    else
        % clicked somewhere else, keep waiting
        clickCorrect = false;
    end
end
% screen fade out
f_fadeOut(clearInventory_scene, background, foreground, 0.6);
gameState = true;
%closes the current window
close(clearInventory_scene.my_figure);
end