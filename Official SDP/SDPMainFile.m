clc
clear
close all
% reseed the random number generator so every run of MATLAB gives different levels
rng('shuffle');

% all initial passing in of sprites
spr_blank = 1;
spr_playerDown = 26;
spr_playerUp = 27;
spr_playerRight = 28;
spr_playerLeft = 29;
spr_goal = 658;
spr_Apple = 944;
% swap in real art for the foods other than apple !!!
spr_Banana = 945;
spr_Broccoli = 946;
spr_Rice = 947;
spr_Beans = 976;
spr_Chicken = 977;
spr_Salmon = 978;
spr_Bacon = 979;
spr_Eggs = 912;
spr_Cheese = 913;
spr_Milk = 914;
spr_OJ = 915;
spr_SoyMilk = 943;
spr_Bread = 942;
spr_Donut = 941;

TL_Wall = 625;
TM_Wall = 626;
TR_Wall = 627;
LM_Wall = 657;
MM_Wall = 658;
RM_Wall = 659;
BL_Wall = 689;
BM_Wall = 690;
BR_Wall = 691;

spr_0 = 948;
spr_1 = 949;
spr_2 = 950;
spr_3 = 951;
spr_4 = 952;
spr_5 = 953;
spr_6 = 954;
spr_7 = 955;
spr_8 = 956;
spr_9 = 957;
spr_colon = 958;
spr_period = 959;
spr_percent = 960;
spr_A = 980;
spr_B = 981;
spr_C = 982;
spr_D = 983;
spr_E = 984;
spr_F = 985;
spr_G = 986;
spr_H = 987;
spr_I = 988;
spr_J = 989;
spr_K = 990;
spr_L = 991;
spr_M = 992;
spr_N = 1012;
spr_O = 1013;
spr_P = 1014;
spr_Q = 1015;
spr_R = 1016;
spr_S = 1017;
spr_T = 1018;
spr_U = 1019;
spr_V = 1020;
spr_W = 1021;
spr_X = 1022;
spr_Y = 1023;
spr_Z = 1024;

spr_upArrow = 669;
spr_rightArrow = 670;
spr_downArrow = 671;
spr_leftArrow = 672;
spr_goal1 = 506;
spr_goal2 = 478;
spr_goal3 = 856;
spr_fade1 = 791;
spr_fade2 = 856;
spr_fade3 = 888;
spr_leftEndButton = 193;
spr_rightEndButton = 195;
spr_midButton = 194;

% diet tags every plant-based food gets (vegan foods are also fine for all the other diets here)
plantDiets = ["vegan" "vegetarian" "pescatarian" "halal" "kosher" "glutenfree" "dairyfree"];

% food database, indexed by food ID (the ID is the number in parentheses)
% sprite = what the food looks like on the shelf and on the detail screen
% nutrients = the 1-3 nutritional impacts the food has
% diets = every diet the food is compatible with (a customer on that diet can only take foods with the tag)
foodData(1)  = struct('name','Apple',    'sprite',spr_Apple,   'price',1.00,'nutrients',["fiber" "vitaminC"],       'diets',plantDiets);
foodData(2)  = struct('name','Banana',   'sprite',spr_Banana,  'price',0.75,'nutrients',["potassium" "carbs"],      'diets',plantDiets);
foodData(3)  = struct('name','Broccoli', 'sprite',spr_Broccoli,'price',2.00,'nutrients',["vitaminC" "fiber"],       'diets',plantDiets);
foodData(4)  = struct('name','Rice',     'sprite',spr_Rice,    'price',1.50,'nutrients',"carbs",                    'diets',plantDiets);
foodData(5)  = struct('name','Beans',    'sprite',spr_Beans,   'price',1.75,'nutrients',["protein" "fiber" "iron"], 'diets',plantDiets);
foodData(6)  = struct('name','Chicken',  'sprite',spr_Chicken, 'price',5.50,'nutrients',"protein",                  'diets',["halal" "kosher" "glutenfree" "dairyfree"]);
foodData(7)  = struct('name','Salmon',   'sprite',spr_Salmon,  'price',7.00,'nutrients',["protein" "omega3"],       'diets',["pescatarian" "halal" "kosher" "glutenfree" "dairyfree"]); % problem displaying 3 in omega3...
foodData(8)  = struct('name','Bacon',    'sprite',spr_Bacon,   'price',4.00,'nutrients',["protein" "fat"],          'diets',["glutenfree" "dairyfree"]);
foodData(9)  = struct('name','Eggs',     'sprite',spr_Eggs,    'price',2.50,'nutrients',["protein" "vitaminD"],     'diets',["vegetarian" "pescatarian" "halal" "kosher" "glutenfree" "dairyfree"]);
foodData(10) = struct('name','Cheese',   'sprite',spr_Cheese,  'price',3.50,'nutrients',["calcium" "protein"],      'diets',["vegetarian" "pescatarian" "halal" "kosher" "glutenfree"]);
foodData(11) = struct('name','Milk',     'sprite',spr_Milk,    'price',3.00,'nutrients',["calcium" "vitaminD"],     'diets',["vegetarian" "pescatarian" "halal" "kosher" "glutenfree"]);
foodData(12) = struct('name','OJ',       'sprite',spr_OJ,      'price',2.50,'nutrients',["vitaminC" "sugar"],       'diets',plantDiets);
foodData(13) = struct('name','Soy Milk', 'sprite',spr_SoyMilk, 'price',3.25,'nutrients',["protein" "calcium"],      'diets',plantDiets);
foodData(14) = struct('name','Bread',    'sprite',spr_Bread,   'price',2.00,'nutrients',["carbs" "fiber"],          'diets',plantDiets(plantDiets ~= "glutenfree"));
foodData(15) = struct('name','Donut',    'sprite',spr_Donut,   'price',1.25,'nutrients',["sugar" "carbs" "fat"],    'diets',["vegetarian" "pescatarian" "halal" "kosher"]);

% player sprites in the order [up right down left] (matches facingDirection 1 to 4)
playerSprites = [spr_playerUp spr_playerRight spr_playerDown spr_playerLeft];

% init game scene
game_scene = simpleGameEngine('updatedretro_pack.png',16,16,5,[75,95,75]);

% large 10 x 20 (could be larger?) array to fit the main game scene (add "bar" at the bottom to contain all the current fruits and button for manual or smth)
world = [TL_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TR_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    BL_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BR_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    BL_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BR_Wall;
    ];

% different sized matrix but practically the same as world, meant to be used for display menus when pickup/interact
menuTemplate = [TL_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TM_Wall TR_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    LM_Wall spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank spr_blank RM_Wall;
    BL_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BM_Wall BR_Wall;
    ];

game = true;
titleScene = true;
scene1 = false;
currentInventory = [];
inventorySpace = 1;

% level progress: each game is levelsPerGame random levels in a row
currentLevel = 1;
levelsPerGame = 5;

% DEBUG MODE: set to true to print one valid cart for each generated level in the command window (for testing)
debugMode = true;

while game
    if titleScene
        % all title scene stuff initialized
        titleBackground = menuTemplate;
        titleForeground = spr_blank * ones(size(titleBackground));

        startOfTitleTextRow = 3;
        startOfTitleTextCol = 3;
        startOfStartButtonRow = 6;
        startOfStartButtonCol = 3;
        startOfExitButtonRow = 8;
        startOfExitButtonCol = 3;

        titleBackground = f_addWordToMatrix('Meal  Marathoner', titleBackground, length(titleBackground), startOfTitleTextRow, startOfTitleTextCol);
        [titleBackground, titleForeground] = f_addButtonToMatrix('Start',titleBackground,titleForeground,length(titleBackground),startOfStartButtonRow,startOfStartButtonCol);
        [titleBackground, titleForeground] = f_addButtonToMatrix('Exit',titleBackground,titleForeground,length(titleBackground),startOfExitButtonRow,startOfExitButtonCol);
        drawScene(game_scene, titleBackground, titleForeground);
        
        % interact loop for title scene
        while titleScene
            [rowClicked,colClicked] = getMouseInput(game_scene);

            % if the place clicked has the same background as one of the buttons
            if ((titleBackground(rowClicked,colClicked) == spr_rightEndButton) || (titleBackground(rowClicked,colClicked) == spr_midButton) || (titleBackground(rowClicked,colClicked) == spr_leftEndButton))
                disp("you have clicked a button")
                % TODO: how to differentiate which button is pressed?
                % create different sprites of different colored button backgrounds and differentiate based on that
                % create the same sprites but with different numbers associated with them to differentiate based on that
                % use some other method (probably more complex) like identifying what's in the foreground

                % screen fade transition
                [titleBackground, titleForeground] = f_fadeOut(game_scene, titleBackground, titleForeground, 1.0);

                % a new game always starts at level 1
                currentLevel = 1;

                % change scenes
                titleScene = false;
                scene1 = true;
            else
                % nothing should happen if you click anywhere else (easter egg potential?)
                disp("bruh click one of the buttons not here")
            end

        end

    elseif scene1
        
        % initialize stuff for scene 1
        player_row = 8;
        player_col = 16;

        % reset the cart for this level (items holds food IDs, totalCost is the running price)
        cart = struct('items',[],'totalCost',0);
        % start the player facing down (1 = up, 2 = right, 3 = down, 4 = left)
        facingDirection = 3;
        % clear the inventory display list for the new level
        currentInventory = [];
        inventorySpace = 1;

        % generate a brand new random customer for this level (needs, avoid, diets, cart limit)
        customer = f_generateLevel(foodData);
        maxCartItems = customer.maxCartItems;
        % becomes true when the player passes checkout
        levelComplete = false;

        % show the customer's request in the command window until it's drawn on screen
        disp("---------- LEVEL " + currentLevel + " of " + levelsPerGame + " ----------")
        disp("Needs:      " + strjoin(customer.needs," + "))
        if ~isempty(customer.avoid)
            disp("Avoid:      " + strjoin(customer.avoid,", "))
        end
        if ~isempty(customer.diets)
            disp("Diet:       " + strjoin(customer.diets,", "))
        end
        disp("Cart limit: " + maxCartItems + " items")
        % testing helper: print one cart that beats this level
        if debugMode
            solutionNames = string({foodData(customer.solution).name});
            disp("[debug] one valid cart: " + strjoin(solutionNames,", "))
        end

        background1 = world;
        startingRowForTitleText = 3;
        startingColForTitleText = 3;

        %create a matrix for the words we want to write into the scene that is sized to the matrix we want to insert it into (-1 for the edges)
        %insert our word into the background at starting at the requested row and column of matrix
        background1 = f_addWordToMatrix('Press E to Start', background1, length(background1), startingRowForTitleText, startingColForTitleText);
        foreground1 = spr_blank * ones(size(background1));

        % create the inventory to be empty initially
        startingRowForInventory = 12;
        startingColForInventory = 2;
        [background1, foreground1] = f_updateInventory(spr_blank, maxCartItems, background1, foreground1, startingRowForInventory, startingColForInventory, inventorySpace, true);

        % invisible map of which tile holds which food ID (0 = no food there)
        foodMatrix = zeros(size(background1));
        % shelves: foods 1-8 on row 4, foods 9-15 on row 6, every other column starting at column 3
        for i = 1:numel(foodData)
            if i <= 8
                shelfRow = 4;
                shelfCol = 1 + 2*i;
            else
                shelfRow = 6;
                shelfCol = 1 + 2*(i-8);
            end
            % draw the food's sprite on the background
            background1(shelfRow,shelfCol) = foodData(i).sprite;
            % remember which food ID lives on that tile
            foodMatrix(shelfRow,shelfCol) = i;
        end

        % draw the player using the sprite for the direction they're facing
        foreground1(player_row,player_col) = playerSprites(facingDirection);
        drawScene(game_scene, background1, foreground1);

        while scene1 && ~levelComplete
            key = getKeyboardInput(game_scene);
            old_row = player_row;
            old_col = player_col;
            % default the new position to the old one so row/col are always defined
            row = player_row;
            col = player_col;

            if (key ~= "e" && key ~= "c")
                % movement key: try to move the player
                [row, col, game] = f_playerMovement(key,player_row,player_col,background1);
                % turn to face the key pressed, even if a wall or shelf blocked the move
                facingDirection = f_updateFacingDirectionFromKey(facingDirection,key);

            elseif (key == "e")
                % interact key: look at the tile directly in front of the player
                [targetRow,targetCol] = f_getFacingTile(player_row,player_col,facingDirection);
                foodID = foodMatrix(targetRow,targetCol);

                if foodID > 0
                    % there is food in front of us, so fade out and show its detail screen

                    % screen transition fade
                    f_fadeOut(game_scene, background1, foreground1, 1.0);

                    [pickedUp, itemPickedUp, spriteOfPickedUp] = f_generateDetailScreen(menuTemplate, foodData(foodID).sprite, foodData(foodID).name, foodData(foodID).nutrients);
                    if pickedUp
                        disp("yes you picked up the " + itemPickedUp)
                        % keep the sprite around for drawing an inventory bar later
                        currentInventory(1,inventorySpace) = spriteOfPickedUp;
                        % add to the cart, but skip it if it's already in there (toggle would remove it)
                        if ~any(cart.items == foodID)
                            if numel(cart.items) < maxCartItems
                                cart = f_toggleItemInCart(cart,foodID,foodData);
                                % show what's in the cart now
                                disp("cart (" + numel(cart.items) + "/" + maxCartItems + "): " + strjoin(string({foodData(cart.items).name}),", "))
                                % redraw inventory to correlate with what is picked up
                                [background1, foreground1] = f_updateInventory(foodData(foodID).sprite, maxCartItems, background1, foreground1, startingRowForInventory, startingColForInventory, inventorySpace, false);
                                inventorySpace = inventorySpace + 1;
                            else
                                % cart is full
                                disp("your cart is full")
                            end
                        end
                    else
                        disp("no you did not pick up the " + itemPickedUp)
                    end
                else
                    % the tile in front of us has no food
                    disp("nothing to pick up in front of you")
                end

            elseif (key == "c")
                % checkout key (temporary for testing until there is a Checkout button)
                [passed,problems,covered] = f_nutritionCheck(cart,customer,foodData);
                if passed
                    % customer is happy, so finish this level
                    disp("Order accepted!")
                    levelComplete = true;
                    currentLevel = currentLevel + 1;
                    [background1, foreground1] = f_updateInventory(spr_blank, maxCartItems, background1, foreground1, startingRowForInventory, startingColForInventory, inventorySpace, true);
                    % after the last level, go back to the title screen
                    if currentLevel > levelsPerGame
                        disp("You beat every level!")
                        scene1 = false;
                        titleScene = true;
                    end
                else
                    % print each problem on its own line
                    disp(problems)
                end

            else % a catch all in case something funky happens for testing purposes
                disp("dude what")
                disp(key)
            end

            % commit the new position
            player_row = row;
            player_col = col;
            % draw the player with the sprite for the current facing direction
            foreground1(player_row,player_col) = playerSprites(facingDirection);
            % if the player moved, erase the sprite from the old tile
            if(old_row ~= player_row || old_col ~= player_col)
                foreground1(old_row,old_col) = spr_blank;
            end
            % f_playerMovement sets game to false when the player quits
            if game == false
                close all
                return;
            end
            drawScene(game_scene, background1, foreground1);
        end
    end

    
end