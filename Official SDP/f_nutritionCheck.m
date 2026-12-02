function [passed,problems,covered] = f_nutritionCheck(cart,customer,foodData)
% % % % % % % % % % %
% Author: Gabe Wensinger
% Course: ENGR 1181.01 - 4721
% About this Function: Check whether the cart meets a customer's needs and
%   diet rules.
%
%   Function Call
%   Inputs:
%     cart - struct with the field items, a vector of the food IDs currently
%              in the cart
%     customer - struct with three string arrays:
%                  needs - nutrients the cart must cover (e.g. ["protein" "fiber"])
%                  avoid - nutrients the cart must NOT contain (e.g. "sugar")
%                  diets - diets every cart item must be compatible with (e.g. "vegan")
%     foodData - struct array of food info, indexed by food ID (uses the
%              fields name, nutrients, and diets)
%
%   Outputs:
%     passed - true if every need is covered and no rule is broken
%     problems - string array with one entry per problem (empty if passed)
%     covered - string array of every nutrient the cart currently provides
%
%   Text and Figure Displays: This function does not create any figures or
%   display any text. The calling script prints the problems.
%
% % % % % % % % % % %

% collect the nutrient tags from every food in the cart
covered = strings(0);
for i = 1:numel(cart.items)
    % cannot do covered(end+1) because each food has multiple nutrient
    % elements.
    covered = [covered, foodData(cart.items(i)).nutrients];
end

% unique only takes each unique element once (also sorts by abc - shouldn't matter)
covered = unique(covered);

problems = strings(0);

% every nutrient the customer needs must show up in the cart
for i = 1:numel(customer.needs)
    if ~any(covered == customer.needs(i))
        problems(end+1) = "I still need " + customer.needs(i);
    end
end

% no nutrient the customer wants to avoid can show up in the cart
for i = 1:numel(customer.avoid)
    if any(covered == customer.avoid(i))
        problems(end+1) = "I want to avoid " + customer.avoid(i);
    end
end

% every food in the cart must be compatible with every diet the customer follows
for i = 1:numel(cart.items)
    for j = 1:numel(customer.diets)
        if ~any(foodData(cart.items(i)).diets == customer.diets(j))
            problems(end+1) = foodData(cart.items(i)).name + " is not " + customer.diets(j);
        end
    end
end

% the customer is satisfied only if nothing was flagged
passed = numel(problems) == 0;
end