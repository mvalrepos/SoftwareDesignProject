function [targetRow,targetCol] = f_getFacingTile(playerRow,playerCol,facingDirection)
% Gabe
% F_GETFACINGTILE Get the tile directly in front of the player.
%   Directions: 1 = up, 2 = right, 3 = down, 4 = left
%
%   Inputs:
%     playerRow       - the player's current row
%     playerCol       - the player's current column
%     facingDirection - the direction the player is facing (1 to 4)
%
%   Outputs:
%     targetRow       - row of the tile in front of the player
%     targetCol       - column of the tile in front of the player

% how far to shift [row col] for each direction, in the order up, right, down, left
offsets = [-1 0; ...
           0 1 ; ...
           1 0 ; ...
           0 -1];

% pick the offset for the current direction and apply it to the player's position
targetRow = playerRow + offsets(facingDirection,1);
targetCol = playerCol + offsets(facingDirection,2);
end