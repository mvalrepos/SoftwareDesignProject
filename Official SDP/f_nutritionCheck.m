function [passed,problems,covered] = f_nutritionCheck(cart,customer,foodData)
% Gabe
% F_NUTRITIONCHECK Check whether the cart meets a customer's needs and diet rules.
%
%   Inputs:
%     cart     - cart struct with fields items (vector of food IDs) and totalCost
%     customer - struct with three string arrays:
%                  customer.needs - nutrients the cart must cover (e.g. ["protein" "fiber"])
%                  customer.avoid - nutrients the cart must NOT contain (e.g. "sugar")
%                  customer.diets - diets every cart item must be compatible with (e.g. "vegan")
%     foodData - struct array of food info, indexed by foodID
%                (needs .name, .nutrients, and .diets)
%
%   Outputs:
%     passed   - true if every need is covered and no rule is broken
%     problems - string array, one entry per problem (empty if passed)
%     covered  - string array of every nutrient the cart currently provides

% collect the nutrient tags from every food in the cart
covered = strings(0);
for i = 1:numel(cart.items)
    covered = [covered, foodData(cart.items(i)).nutrients];
end
% remove duplicates so each nutrient is listed once
covered = unique(covered);

% start with no problems
problems = strings(0);

% every nutrient the customer needs must show up in the cart
for i = 1:numel(customer.needs)
    if ~any(covered == customer.needs(i))
        problems(end+1) = "Needs " + customer.needs(i);
    end
end

% no nutrient the customer wants to avoid can show up in the cart
for i = 1:numel(customer.avoid)
    if any(covered == customer.avoid(i))
        problems(end+1) = "Cannot have " + customer.avoid(i);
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
passed = isempty(problems);
end