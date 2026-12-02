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

% cart limit with no unique rules (each unique rule will add 1)
baseCartLimit = 3;

% every diet a level can use (must match the tags in foodData)
allDiets = ["vegan" "vegetarian" "pescatarian" "halal" "kosher" "glutenfree" "dairyfree"];

% start with every food allowed
eligible = 1:numel(foodData);

% roll chances
chanceDiet = 0.5;
chanceAvoid = 0.5;

avoidable = ["sugar" "fat" "carbs"];

diet = strings(0);
avoid = strings(0);

if rand < chanceDiet % rand generates random value between 0 and 1
    % select random diet
    diet = allDiets(randi(numel(allDiets))); % randi: random value between 1 and input
    hasDiet = false(1, numel(foodData)); % setup list assuming false
    
    for k = 1:numel(foodData) % "for each food"
        hasDiet(k) = ismember(diet, foodData(k).diets); % is this food allowed for the diet
    end
    eligible = eligible(hasDiet(eligible)); % update eligible foods list
end

if rand < chanceAvoid % rand generates random value between 0 and 1
    % select random nutrient to avoid
    avoid = avoidable(randi(3)); % randi: random value between 1 and input
    hasAvoid = false(1, numel(foodData)); % setup list assuming false
    
    for k = 1:numel(foodData)
        hasAvoid(k) = ismember(avoid, foodData(k).nutrients); % do any of the nutrients in this food exist in the avoid list
    end
    eligible = eligible(~hasAvoid(eligible));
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
% randperm: random elements that don't repeat
numNeeds = min(3,numel(covered));
needs = covered(randperm(numel(covered),numNeeds));

% customer struct for easy access to level request and solution
customer = struct('needs',needs,'avoid',avoid,'diets',diet,'maxCartItems',maxCartItems);
end