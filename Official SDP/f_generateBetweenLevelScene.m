function [] = f_generateBetweenLevelScene(templateMatrix, isLevelComplete)
% % % % % % % % % % % 
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: A screen that shows up to display to the user whether or not their cart is valid before progressing to the next level if it is.
%
%   Function Call
%   Inputs:
%     templateMatrix - menu background matrix (walls and blank tiles) to draw on    
%     isLevelComplete - checks whether or not the player completed the level with an acceptable combination
%
%   Text and Figure Displays: This function does create a new figure, that pops up to show the user their game state (win/lose).
%   
% % % % % % % % % % %

% Initialize the scene and need variables
betweenLevel_scene = simpleGameEngine('updatedretro_pack.png',16,16,5,[95,115,95]);
spr_blank = 1;
background = templateMatrix;
foreground = spr_blank * ones(size(background));

successText = 'Success! Your cart met the requirements!';
failText = 'Oops! Your cart doesnt match the customer needs.';

startingRowForSuccessText = 3;
startingColForSuccessText = 4;
startingRowForFailText = 3;
startingColForFailText = 3;

if (isLevelComplete)
    background = f_addTextToMatrix(successText, background, length(background), startingRowForSuccessText, startingColForSuccessText, true);
else
    background = f_addTextToMatrix(failText, background, length(background), startingRowForFailText, startingColForFailText, true);
end

% screen fade out
drawScene(betweenLevel_scene, background, foreground);
pause(2.8);
f_fadeOut(betweenLevel_scene, background, foreground, 0.6);
%closes the current window
close(betweenLevel_scene.my_figure);
end