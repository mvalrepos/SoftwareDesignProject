function [facingDirection] = f_updateFacingDirectionFromKey(currentFacing,key)
% % % % % % % % % % % 
% Author: Gabe Wensinger
% Course: ENGR 1181.01 - 4721
% About this Function: Update which way the player faces based on the key pressed.
%
%   Function Call
%   Inputs:
%     currentFacing - the direction the player was facing before this key press
%     key - the key pressed ('w', 'a', 's', or 'd')
%
%   Outputs:
%     facingDirection - the new direction (unchanged for any other key)
%
%   Text and Figure Displays: This function does not display any text or figures, it only alters sprite on the game matrix.
%   
% % % % % % % % % % %

%   Directions: 1 = up, 2 = right, 3 = down, 4 = left

% start with the old direction so unrelated keys (like 'e') don't change it
facingDirection = currentFacing;

% turn to match the movement key that was pressed
switch key
    case 'w'
        facingDirection = 1; % up
    case 'd'
        facingDirection = 2; % right
    case 's'
        facingDirection = 3; % down
    case 'a'
        facingDirection = 4; % left
end
end