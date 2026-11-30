function [cart] = f_toggleItemInCart(cart,foodID)
% Gabe
% F_TOGGLEITEMINCART Add a food item to the cart, or remove it if already there.
%
%   Inputs:
%     cart     - cart struct with fields items (vector of food IDs) and totalCost
%     foodID   - the ID number of the food item that was picked up
%
%   Outputs:
%     cart     - cart with the item added or removed and totalCost updated

% look for the item in the cart (empty result means it isn't in there)
if any(cart.items == foodID)
    itemIndex  = find(cart.items == foodID,1);
    % item is already in the cart, so take it out of the list
    cart.items(itemIndex) = [];
    disp("!!!");
else
    % item is not in the cart, so add it to the end of the list
    cart.items(end+1) = foodID;

end
end