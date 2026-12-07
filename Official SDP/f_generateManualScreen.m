function [screenClosed] = f_generateManualScreen(amountOfRows,amountOfColumns)
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: Create the manual screen for the game.
%
%   Function Call
%   Inputs:
%     amountOfRows - amount of rows in the matrix that makes up the manual display window
%     amountOfColumns - amount of columns in the matrix that makes up the manual display window
%
%   Outputs:
%     screenClosed - returns true when this screen closes so that the game window resumes properly
%
%   Text and Figure Displays: This function creates a new figure called manual_scene, which shows the instructions and manual to the player.
%   
% % % % % % % % % % %

% initialize the manual scene and needed values/matrix
manual_scene = simpleGameEngine('updatedretro_pack.png',16,16,5,[25,25,55]);
spr_blank = 1;
spr_leftEndButton = 193;
spr_rightEndButton = 195;
spr_midButton = 194;
background = f_createBasicScene(amountOfRows, amountOfColumns);
foreground = spr_blank * ones(size(background));
spaceFromEdge = 1;

% initialize the output variable to be false until the condition to close the screen is fulfilled
screenClosed = false;

% Title Text
manualTitleTextRow = 3;
manualTitleTextCol = 3;
titleText = 'Manual';

background = f_addTextToMatrix(titleText, background, length(background) - spaceFromEdge, manualTitleTextRow, manualTitleTextCol, false);

% How to play Text - how to play will always be indexed in relation to the title text
howToPlayTextRow = manualTitleTextRow + 2;
howToPlayTextCol = manualTitleTextRow + 1;
howToPlayText = 'How To Play: Create a cart of items that fulfills the needs of the customer. Make sure to check the needs and restrictions of the customer.';

background = f_addTextToMatrix(howToPlayText, background, (length(background) - spaceFromEdge), howToPlayTextRow, howToPlayTextCol, true);
foreground = spr_blank * ones(size(background));

% Button Description Texts - indexed in relation to how to play text
movementDescriptionRow = 11;
movementDescriptionCol = howToPlayTextCol;
cButtonDescriptionRow = movementDescriptionRow + 2;
cButtonDescriptionCol = howToPlayTextCol;
eButtonDescriptionRow = movementDescriptionRow + 4;
eButtonDescriptionCol = howToPlayTextCol;
mButtonDescriptionRow = movementDescriptionRow + 6;
mButtonDescriptionCol = howToPlayTextCol;
xButtonDescriptionRow = movementDescriptionRow + 8;
xButtonDescriptionCol = howToPlayTextCol;
fButtonDescriptionRow = movementDescriptionRow + 10;
fButtonDescriptionCol = howToPlayTextCol;

eButtonDescriptionText = 'Press E when facing a food to interact';
cButtonDescriptionText = 'Press C to submit your cart at the counter';
wasdMovementDescription = 'Press WASD or Arrow Keys to move around';
mButtonDescriptionText = 'Press M to view the manual at any time';
xButtonDescriptionText = 'Press X to view the customer order';
fButtonDescriptionText = 'Press R to clear the inventory';

background = f_addTextToMatrix(eButtonDescriptionText, background, (length(background) - spaceFromEdge), eButtonDescriptionRow, eButtonDescriptionCol, false);

background = f_addTextToMatrix(cButtonDescriptionText, background, (length(background) - spaceFromEdge), cButtonDescriptionRow, cButtonDescriptionCol, false);

background = f_addTextToMatrix(wasdMovementDescription, background, (length(background) - spaceFromEdge), movementDescriptionRow, movementDescriptionCol, false);

background = f_addTextToMatrix(mButtonDescriptionText, background, (length(background) - spaceFromEdge), mButtonDescriptionRow, mButtonDescriptionCol, false);

background = f_addTextToMatrix(xButtonDescriptionText, background, (length(background) - spaceFromEdge), xButtonDescriptionRow, xButtonDescriptionCol, false);

background = f_addTextToMatrix(fButtonDescriptionText, background, (length(background) - spaceFromEdge), fButtonDescriptionRow, fButtonDescriptionCol, false);

% % Restrictions Text
% 
% restrictionsRow = xButtonDescriptionRow + 3;
% restrictionsCol = howToPlayTextCol;
% 
% restrictionsText = 'Click the button below to view the possible restrictions';
% 
% background = f_addTextToMatrix(restrictionsText, background, (length(background) - spaceFromEdge), restrictionsRow, restrictionsCol, true);
% 
% % Restrictions Button
% 
% restrictionButtonRow = restrictionsRow + 5;
% restrictionButtonCol = howToPlayTextCol + 16;
% restrictionButtonText = 'Restrictions';
% 
% [background, foreground] = f_addButtonToMatrix(restrictionButtonText,background,foreground,(width(background) - spaceFromEdge),restrictionButtonRow,restrictionButtonCol);

% Click to close manual text

clickToCloseRow = (height(background) - 2);
clickToCloseCol = (length(background) - 9);
clickToCloseText = '<: Close';

background = f_addTextToMatrix(clickToCloseText, background, (length(background) - spaceFromEdge), clickToCloseRow, clickToCloseCol, false);

drawScene(manual_scene, background, foreground);

% Wait for the player to click to go to the previous/next screen
while ~screenClosed
    % rowClicked = 1;
    % colClicked = 1;
    [rowClicked, colClicked] = getMouseInput(manual_scene);

    % if (background(rowClicked,colClicked) == spr_rightEndButton) || (background(rowClicked,colClicked) == spr_midButton) || (background(rowClicked,colClicked) == spr_leftEndButton)
    %     % if restrictions button were clicked, open a new scene that contains details about restrictions
    % else
        % screen fade out
        f_fadeOut(manual_scene, background, foreground, 0.4);
        %closes the current window
        screenClosed = true;
        close(manual_scene.my_figure);
    % end
end
end