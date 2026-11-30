function [facingDirection] = f_updateFacingDirectionFromKey(currentFacing,key)
% Gabe
% F_UPDATEFACINGDIRECTIONFROMKEY Update which way the player faces based on the key pressed.
%   Directions: 1 = up, 2 = right, 3 = down, 4 = left
%
%   Inputs:
%     currentFacing - the direction the player was facing before this key press
%     key           - the key pressed ('w', 'a', 's', or 'd')
%
%   Outputs:
%     facingDirection - the new direction (unchanged for any other key)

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