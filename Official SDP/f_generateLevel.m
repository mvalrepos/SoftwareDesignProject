function [customer] = f_generateLevel(foodData)
% Gabe
% F_GENERATELEVEL Randomly generate one customer (a level) that is guaranteed solvable.
%   Rolls for a diet and/or a nutrient to avoid, builds a hidden "solution cart"
%   from foods that follow those rules, then asks for some of the nutrients that
%   cart provides. Because the needs come from a real cart, the level can always
%   be beaten within the cart limit.
%
%   Inputs:
%     foodData - struct array of food info (needs .nutrients and .diets)
%
%   Outputs:
%     customer - struct with fields:
%                  needs        - string array of nutrients the cart must cover
%                  avoid        - string array of nutrients the cart must not contain (may be empty)
%                  diets        - string array of diets every item must follow (may be empty)
%                  maxCartItems - how many items the player can carry
%                  solution     - food IDs of one valid cart (for testing)

% cart limit with no unique rules (each unique rule will add 1)
baseCartLimit = 3;

% every diet a level can use (must match the tags in foodData)
allDiets = ["vegan" "vegetarian" "pescatarian" "halal" "kosher" "glutenfree" "dairyfree"];

% start with every food allowed
eligible = 1:numel(foodData);
chanceDiet = 0.5;

% roll for a diet rule
diet = strings(0);
if rand < chanceDiet
    % pick a random diet
    diet = allDiets(randi(numel(allDiets)));
    % keep only the foods that have that diet tag
    eligible = eligible(arrayfun(@(k) any(foodData(k).diets == diet),eligible));
end

% possible nutrient to avoid (fat, sugar,  carbs)
avoidable = ["sugar" "fat" "carbs"];
chanceAvoid = 0.4;

avoid = strings(0);
if rand < chanceAvoid % rand always returns a number between 0 and 1
    % pick a random nutrient to avoid
    avoid = avoidable(randi(numel(avoidable)));
    % drop every food that contains that nutrient in this temp list
    eligible = eligible(arrayfun(@(k) ~any(foodData(k).nutrients == avoid),eligible));
end

% cart limit: 3 with no unique rules, +1 for each unique rule
uniqueCount = numel(diet) + numel(avoid);
maxCartItems = baseCartLimit + uniqueCount;

% build the hidden solution cart from foods that follow every rule (2 items up to the cart limit)
solutionSize = min(randi([2 maxCartItems]),numel(eligible));
solution = eligible(randperm(numel(eligible),solutionSize));

% every nutrient that cart provides (duplicates removed)
covered = unique([foodData(solution).nutrients]);

% ask for 3 of those nutrients specific nutrients, so the level is always beatable

% random bug, sometimes when starting the game, a crash occurs and error states
% Error using randperm
% K must be less than or equal to N.
needs = covered(randperm(numel(covered),3));

% customer struct for easy access to level request and solution
customer = struct('needs',needs,'avoid',avoid,'diets',diet,'maxCartItems',maxCartItems,'solution',solution);
end