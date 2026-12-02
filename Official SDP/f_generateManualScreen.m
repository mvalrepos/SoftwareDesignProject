function [screenClosed] = f_generateManualScreen(amountOfRows,amountOfColumns)
% Shows the manual for the game to the player, opens a separate game window
% that displays the info of the game as well as a prompt to close the menu with a click.
%
% Inputs:
%   amountOfRows - the amount of rows you want the manual to have
%   amountOfColumns - the amount of columns you want the manual to have
%
% Outputs:
%
%
%   Requires f_addWordToMatrix and f_fadeOut

manual_scene = simpleGameEngine('updatedretro_pack.png',16,16,5,[25,25,55]);

spr_blank = 1;
spr_leftEndButton = 193;
spr_rightEndButton = 195;
spr_midButton = 194;
background = f_createBasicScene(amountOfRows, amountOfColumns);
spaceFromEdge = 1;

screenClosed = false;

% Title Text
manualTitleTextRow = 3;
manualTitleTextCol = 3;
titleText = 'Manual';

background = f_addWordToMatrix(titleText, background, length(background) - spaceFromEdge, manualTitleTextRow, manualTitleTextCol, false);
foreground = spr_blank * ones(size(background));

% How to play Text - how to play will always be indexed in relation to the title text
howToPlayTextRow = manualTitleTextRow + 2;
howToPlayTextCol = manualTitleTextRow + 1;
howToPlayText = 'How To Play: Create a cart of items that fufills the needs of the customer. Make sure to check the needs and restrictions of the customer.';

background = f_addWordToMatrix(howToPlayText, background, (length(background) - spaceFromEdge), howToPlayTextRow, howToPlayTextCol, true);
foreground = spr_blank * ones(size(background));

% Button Description Texts
eButtonDescriptionRow = 11;
eButtonDescriptionCol = howToPlayTextCol;
cButtonDescriptionRow = eButtonDescriptionRow + 2;
cButtonDescriptionCol = howToPlayTextCol;
movementDescriptionRow = eButtonDescriptionRow + 4;
movementDescriptionCol = howToPlayTextCol;
mButtonDescriptionRow = eButtonDescriptionRow + 6;
mButtonDescriptionCol = howToPlayTextCol;

eButtonDescriptionText = 'Press E when facing a food to interact';
cButtonDescriptionText = 'Press C to submit your cart';
wasdMovementDescription = 'Press WASD or Arrow Keys to move around';
mButtonDescriptionText = 'Press M to view the manual at any time';

background = f_addWordToMatrix(eButtonDescriptionText, background, (length(background) - spaceFromEdge), eButtonDescriptionRow, eButtonDescriptionCol, false);

background = f_addWordToMatrix(cButtonDescriptionText, background, (length(background) - spaceFromEdge), cButtonDescriptionRow, cButtonDescriptionCol, false);

background = f_addWordToMatrix(wasdMovementDescription, background, (length(background) - spaceFromEdge), movementDescriptionRow, movementDescriptionCol, false);

background = f_addWordToMatrix(mButtonDescriptionText, background, (length(background) - spaceFromEdge), mButtonDescriptionRow, mButtonDescriptionCol, false);

% Restrictions Text

restrictionsRow = mButtonDescriptionRow + 2;
restrictionsCol = howToPlayTextCol;

restrictionsText = 'Click the button below to view the possible restrictions';

background = f_addWordToMatrix(restrictionsText, background, (length(background) - spaceFromEdge), restrictionsRow, restrictionsCol, true);

% Restrictions

restrictionButtonRow = restrictionsRow + 3;
restrictionButtonCol = howToPlayTextCol + 16;
restrictionButtonText = 'Restrictions';

[background, foreground] = f_addButtonToMatrix(restrictionButtonText,background,foreground,(length(background) - spaceFromEdge),restrictionButtonRow,restrictionButtonCol);

% Click to close manual text

clickToCloseRow = (height(background) - 2);
clickToCloseCol = (length(background) - 9);
clickToCloseText = '<: Close';

background = f_addWordToMatrix(clickToCloseText, background, (length(background) - spaceFromEdge), clickToCloseRow, clickToCloseCol, false);

drawScene(manual_scene, background, foreground);

% Wait for the player to click to go to the previous/next screen
while ~screenClosed
    [rowClicked, colClicked] = getMouseInput(manual_scene);

    if (background(rowClicked,colClicked) == spr_rightEndButton) || (background(rowClicked,colClicked) == spr_midButton) || (background(rowClicked,colClicked) == spr_leftEndButton)
        
    else
        % screen fade out
        f_fadeOut(manual_scene, background, foreground, 0.4);
        %closes the current window
        screenClosed = true;
        close(manual_scene.my_figure);
    end
end
end