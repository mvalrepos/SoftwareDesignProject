function [cart] = f_toggleItemInCart(cart,foodID)
% % % % % % % % % % % 
% Author: Gabe Wensinger
% Course: ENGR 1181.01 - 4721
% About this Function: Add a food item to the cart, or don't if already
% there
%
% !!! NEED TO ADD REMOVING ITEM FUNCTIONALITY !!!
% 
% Function Call
%   Inputs:
%     cart - cart struct with fields items (vector of food IDs)
%     foodID - the ID number of the food item that was picked up
%
%   Outputs:
%     cart - cart with the item added or removed
%
%   Text and Figure Displays: This function does not display any text or
%   figures.
%   
% % % % % % % % % % %

% look for the item in the cart (empty result means it isn't in there)
% 'any' only returns true/false
if any(cart.items == foodID)
    itemIndex  = find(cart.items == foodID,1);
    % item is already in the cart, so take it out of the list
    cart.items(itemIndex) = [];
else
    % item is not in the cart, so add it to the end of the list
    cart.items(end+1) = foodID;

end
end