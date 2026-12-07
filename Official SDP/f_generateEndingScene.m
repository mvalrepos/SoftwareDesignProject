function [] = f_generateEndingScene(templateMatrix)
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
ending_scene = simpleGameEngine('updatedretro_pack.png',16,16,5,[95,115,95]);
spr_blank = 1;
background = templateMatrix;
foreground = spr_blank * ones(size(background));

gameCompleteText = 'You Win!';

startingRowForGameCompleteText = 3;
startingColForGameCompleteText = 4;

background = f_addTextToMatrix(gameCompleteText, background, length(background), startingRowForGameCompleteText, startingColForGameCompleteText, true);

% screen fade out
drawScene(ending_scene, background, foreground);
pause(2.8);
f_fadeOut(ending_scene, background, foreground, 0.6);
%closes the current window
close(ending_scene.my_figure);
end