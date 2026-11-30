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

% ----- settings you can tweak -----
% chance that a level has a diet rule / an avoid rule
chanceDiet = 0.6;
chanceAvoid = 0.4;
% cart limit with no unique rules (each unique rule adds 1)
baseCartLimit = 3;
% every diet a level can use (must match the tags in foodData)
allDiets = ["vegan" "vegetarian" "pescatarian" "halal" "kosher" "glutenfree" "dairyfree"];
% nutrients a customer can ask you to avoid
avoidable = ["sugar" "fat" "carbs"];

% start with every food allowed
eligible = 1:numel(foodData);

% roll for a diet rule
diet = strings(0);
if rand < chanceDiet
    % pick a random diet
    diet = allDiets(randi(numel(allDiets)));
    % keep only the foods that have that diet tag
    eligible = eligible(arrayfun(@(k) any(foodData(k).diets == diet),eligible));
end

% roll for an avoid rule
avoid = strings(0);
if rand < chanceAvoid
    % pick a random nutrient to avoid
    avoid = avoidable(randi(numel(avoidable)));
    % drop every food that contains that nutrient
    eligible = eligible(arrayfun(@(k) ~any(foodData(k).nutrients == avoid),eligible));
end

% cart limit: 3 with no unique rules, +1 for each unique rule (diet or avoid)
uniqueCount = numel(diet) + numel(avoid);
maxCartItems = baseCartLimit + uniqueCount;

% build the hidden solution cart from foods that follow every rule (2 items up to the cart limit)
solutionSize = min(randi([2 maxCartItems]),numel(eligible));
solution = eligible(randperm(numel(eligible),solutionSize));

% every nutrient that cart provides (duplicates removed)
covered = unique([foodData(solution).nutrients]);

% ask for 2-3 of those nutrients, so the level is always beatable
numNeeds = min(randi([2 3]),numel(covered));
needs = covered(randperm(numel(covered),numNeeds));

% package everything into the customer struct
customer = struct('needs',needs,'avoid',avoid,'diets',diet,'maxCartItems',maxCartItems,'solution',solution);
end