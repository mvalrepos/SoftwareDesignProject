function [screenClosed] = f_generateParameterScreen(amountOfRows,amountOfColumns, inputNeeds, inputAvoid, inputDiet, cartLimit, nameString, characterSprite)
% % % % % % % % % % % 
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: Generate a display screen to show the player the parameters for the current level.
%
%   Function Call
%   Inputs:
%     amountOfRows - amount of rows in the matrix that makes up the parameter display window
%     amountOfColumns - amount of columns in the matrix that makes up the parameter display window
%     inputNeeds - the current needs of the customer 
%     inputAvoid - the current avoids of the customer
%     inputDiet - the current dietary restrictions of the customer
%     cartLimit - amount of the maximum items allowed in the cart
%     nameString - the name of the generated customer
%     characterSprite - the sprite of the generated customer
%
%   Outputs:
%     screenClosed - returns true when this screen closes so that the game window resumes properly
%
%   Text and Figure Displays: This function creates a new figure called parameters_scene, which shows the parameters to the player.
%
% % % % % % % % % % %

% Initialize the scene
parameters_scene = simpleGameEngine('updatedretro_pack.png',16,16,5,[25,25,55]);

% Initialize key variables and set the background to be a basic scene
spr_blank = 1;
background = f_createBasicScene(amountOfRows, amountOfColumns);
foreground = spr_blank * ones(size(background));
spaceFromEdge = 1;

% Initialize the output variable to be false until the condition to close the screen is fulfilled
screenClosed = false;

% Add a randomly generated character to the parameter screen
characterSpriteRow = 3;
characterSpriteCol = 3;
background(characterSpriteRow, characterSpriteCol) = characterSprite;

% Write the title text to the matrix
introTextRow = 3;
introTextCol = 5;
% pick a random name and a random sprite using the ~ character
introText = convertStringsToChars(strcat("Hello! I am ", nameString,'.'));

background = f_addTextToMatrix(introText, background, length(background) - spaceFromEdge, introTextRow, introTextCol, false);

% Write the needs text to the matrix based on input
needsTextRow = introTextRow + 2;
needsTextCol = introTextCol + 1;
needsText = convertStringsToChars(strcat("I need ", strjoin(inputNeeds," and "), "."));

background = f_addTextToMatrix(needsText, background, (length(background) - spaceFromEdge), needsTextRow, needsTextCol, true);

% Write the avoids text to the matrix based on the inputs
avoidTextRow = introTextRow + 5;
avoidTextCol = introTextCol + 1;
if (isempty(inputAvoid)) 
    % If there are no avoids generated set text to show that to the player
    avoidText = 'I do not need to avoid any foods.';
else
    avoidText = convertStringsToChars(strcat("I am trying to avoid ", strjoin(inputAvoid,", "), "."));
end
background = f_addTextToMatrix(avoidText, background, (length(background) - spaceFromEdge), avoidTextRow, avoidTextCol, true);

% Write the dietary restrictions text to the matrix based on the inputs 
dietTextRow = introTextRow + 8;
dietTextCol = introTextCol + 1;
if (isempty(inputDiet)) 
    % If there are no diets generated set text to show that to the player
    dietText = 'I do not have any dietary restrictions.';
else
    dietText = convertStringsToChars(strcat(("I am "), strjoin(inputDiet), ", so please avoid foods not in my diet."));
end
background = f_addTextToMatrix(dietText, background, (length(background) - spaceFromEdge), dietTextRow, dietTextCol, true);

% Write the maximum cart details to the matrix based on the max amount of allowed items
maxCartItemsRow = introTextRow + 11;
maxCartItemsCol = introTextCol + 1;
maxCartItemsText = convertStringsToChars(strcat("I can only take home ", int2str(cartLimit), " items."));

background = f_addTextToMatrix(maxCartItemsText, background, (length(background) - spaceFromEdge), maxCartItemsRow, maxCartItemsCol, true);

% Click to close screen text indexed in a position from the bottom
clickToCloseRow = (height(background) - 2);
clickToCloseCol = (length(background) - 9);
clickToCloseText = '<: Close';

background = f_addTextToMatrix(clickToCloseText, background, (length(background) - spaceFromEdge), clickToCloseRow, clickToCloseCol, false);

drawScene(parameters_scene, background, foreground);

% Wait for the player to click to go to the previous/next screen
while ~screenClosed
    getMouseInput(parameters_scene);
    % screen fade out
    f_fadeOut(parameters_scene, background, foreground, 0.4);
    % close the current window
    screenClosed = true;
    close(parameters_scene.my_figure);
end
end