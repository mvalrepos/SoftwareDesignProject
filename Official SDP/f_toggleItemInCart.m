function [cart] = f_toggleItemInCart(cart,foodID,foodData)
% Gabe
% F_TOGGLEITEMINCART Add a food item to the cart, or remove it if already there.
%
%   Inputs:
%     cart     - cart struct with fields items (vector of food IDs) and totalCost
%     foodID   - the ID number of the food item that was picked up
%     foodData - struct array of food info, indexed by foodID (needs .price)
%
%   Outputs:
%     cart     - cart with the item added or removed and totalCost updated

% look for the item in the cart (empty result means it isn't in there)
itemIndex = find(cart.items == foodID,1);

if ~isempty(itemIndex)
    % item is already in the cart, so take it out of the list
    cart.items(itemIndex) = [];
    % subtract its price (round to 2 decimals so cents don't drift)
    cart.totalCost = round(cart.totalCost - foodData(foodID).price,2);
else
    % item is not in the cart, so add it to the end of the list
    cart.items(end+1) = foodID;
    % add its price to the running total
    cart.totalCost = round(cart.totalCost + foodData(foodID).price,2);
end
end