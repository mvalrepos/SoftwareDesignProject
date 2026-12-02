function [randomSpriteNum] = f_randomlyPickCharacterSprite()
% % % % % % % % % % % 
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: Creates a random sprite for customer.
%
%   Function Call
%   Outputs:
%     randomSpriteNum - the number of the sprite that is randomly chosen
%
%   Text and Figure Displays: This function does not display any text or figures, it only creates and outputs a value.
%
% % % % % % % % % % %

% add weight to the normal portrait sprites (345 - 352)
randomCharacterSprites = [185, 222, 243, 255, 275, 307, 320, 345, 346, 347, 348, 349, 350, 351, 352];
amountOfRandomCharacterSprites = length(randomCharacterSprites);

randomSpriteNum = randomCharacterSprites(randi(amountOfRandomCharacterSprites));
end