function [outputPlayerRow,outputPlayerCol,gameState] = f_playerMovement(keyInput,inputPlayerRow,inputPlayerCol, backgroundMatrix)
% % % % % % % % % % %
% Author: Gabe Wensinger
% Course: ENGR 1181.01 - 4721
% About this Function: Move the player one tile based on a key press, with
%   wall collision.
%
%   Function Call
%   Inputs:
%     keyInput - the key the player just pressed ('w', 'a', 's', 'd', or
%                  'escape')
%     inputPlayerRow - the player's current row in the scene matrix
%     inputPlayerCol - the player's current column in the scene matrix
%     backgroundMatrix - the scene's background sprite matrix (walls,
%                  floors, food sprites) used to check for collisions.
%
%   Outputs:
%     outputPlayerRow - the player's row after the move (unchanged if the
%                  move is blocked or the key is not a movement key)
%     outputPlayerCol - the player's column after the move (unchanged if
%                  the move is blocked or the key is not a movement key)
%     gameState - true to keep the game running, false if Escape was pressed
%
%   Text and Figure Displays: This function does not create any figures. It
%   displays "error - wrong key" in the command window if an unrecognized key
%   is pressed, and closes all open figures when Escape is pressed.
%
%   Contributors: Marceline Valdez
%
% % % % % % % % % % %

% sprite numbers that block movement (hardcoded same as the main script)
blockedSprites = [625 626 627 ...  % TL_Wall TM_Wall TR_Wall
                  657 658 659 ...  % LM_Wall MM_Wall RM_Wall
                  689 690 691 ...  % BL_Wall BM_Wall BR_Wall
                  944 945 946 947 976 977 978 979 912 913 914 915 943 942 941 ... % food sprites
                  129]; % misc sprites 

% defaults so the outputs are always defined, even for non-movement keys
outputPlayerRow = inputPlayerRow;
outputPlayerCol = inputPlayerCol;
gameState = true;

% the tile the player is trying to move into (starts as the current tile)
targetRow = inputPlayerRow;
targetCol = inputPlayerCol;

% switch = similar to if statement, based on expected values for a single
% variable
switch keyInput
    case 'w'
        targetRow = targetRow - 1;
    case 'a'
        targetCol = targetCol - 1;
    case 's'
        targetRow = targetRow + 1;
    case 'd'
        targetCol = targetCol + 1;
    case 'uparrow'
        targetRow = targetRow - 1;
    case 'leftarrow'
        targetCol = targetCol - 1;
    case 'downarrow'
        targetRow = targetRow + 1;
    case 'rightarrow'
        targetCol = targetCol + 1;
    case 'escape'
        % return early: the position outputs keep their unchanged defaults
        close all
        gameState = false;
        return;
    otherwise
        disp("error - wrong key")
end

% collision check
targetSprites = backgroundMatrix(targetRow,targetCol);
% ismember: function that checks if value(s) is inside an array
if ~ismember(targetSprites, blockedSprites)
    outputPlayerRow = targetRow;
    outputPlayerCol = targetCol;
end
% otherwise the move is blocked and nothing changes
end