function [isPickedUp, whatItemPickedUp, spriteIdPickedUp] = f_generateDetailScreen(templateMatrix,spriteNumOfFood,foodChar,nutrientList)
% Show a food's detail screen and ask the player to pick it up.
% opens a separate game window built from templateMatrix, draws the food's
% name, its sprite, and its nutrition info, then waits for the player to
% click yes or no sprite on the "Pick Up?" prompt. The screen fades out and the
% window closes once the player has chosen.
%
% Inputs:
%   templateMatrix   - menu background matrix (walls and blank tiles) to draw on
%   spriteNumOfFood  - sprite number of the food, drawn on the detail screen
%   foodChar         - name of the food as text (e.g. 'Apple'), shown as the title
%   nutrientList     - string array of the food's nutrient tags (1-3 entries,
%                      e.g. ["fiber" "vitaminC"]), one is drawn per row
%
% Outputs:
%   isPickedUp        - true if the player clicked Yes, false if they clicked No
%   whatItemPickedUp  - the food's name (same as foodChar)
%   spriteIdPickedUp  - spriteNumOfFood if picked up, otherwise 1 (blank)
%
%   Requires f_addWordToMatrix and f_fadeOut
detail_scene = simpleGameEngine('updatedretro_pack.png',16,16,5,[95,115,95]);
spr_blank = 1;
spr_yes = 824;
spr_no = 827;
background = templateMatrix;
startingRowForTitleText = 3;
% "broccoli", 8 letters, doesn't touch detail text
startingColForTitleText = 2;
startingRowForDetailText = 3;
% "potassium" 9 letters, still fits inside the right wall
startingColForDetailText = 11;
pickupPromptRow = 8;
pickupPromptCol = 5;
foodRow = 5;
foodCol = 4;
clickCorrect = false;
spriteIdPickedUp = 1;
% correlate this to the item that the user picks up
whatItemPickedUp = foodChar;
% food name as the title
background = f_addWordToMatrix(whatItemPickedUp, background, length(background), startingRowForTitleText, startingColForTitleText, false);
% food sprite
background(foodRow,foodCol) = spriteNumOfFood;
% write each of the food's nutrients on its own row, starting at the first detail row
for k = 1:numel(nutrientList)
    % convert the string to a char vector, which is what f_addWordToMatrix takes
    nutrientWord = char(nutrientList(k));
    % one row down for each nutrient after the first
    background = f_addWordToMatrix(nutrientWord, background, length(background), startingRowForDetailText + (k-1), startingColForDetailText, false);
end
% prompt text
background = f_addWordToMatrix('Pick Up? {:}', background, length(background), pickupPromptRow, pickupPromptCol, false);
foreground = spr_blank * ones(size(background));
drawScene(detail_scene, background, foreground);
% keep waiting for clicks until the player clicks the yes or no sprite
while ~clickCorrect
    [rowClicked,colClicked] = getMouseInput(detail_scene);
    % find where the yes and no sprites are on the screen
    [yRow,yCol] = find(background == spr_yes);
    [nRow,nCol] = find(background == spr_no);
    if ((yRow == rowClicked) && (yCol == colClicked))
        % clicked yes: pick it up
        isPickedUp = true;
        clickCorrect = true;
        spriteIdPickedUp = spriteNumOfFood;
    elseif ((nRow == rowClicked) && (nCol == colClicked))
        % clicked no: leave it
        isPickedUp = false;
        clickCorrect = true;
    else
        % clicked somewhere else, keep waiting
        clickCorrect = false;
    end
end
% screen fade out
f_fadeOut(detail_scene, background, foreground, 0.6);
%closes the current window
close(detail_scene.my_figure);
end