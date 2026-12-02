function [outputMatrix] = f_wordToMatrix(inputString,availableSize,textFormatted)
% % % % % % % % % % % 
% Author: Marceline Valdez
% Course: ENGR 1181.01 - 4721
% About this Function: Creates and outputs a matrix with a given string appended into it using game sprites.
%                      Also able to format the text so that it does not go past a certain point and auto indents to the left.
%
%   Function Call
%   Inputs:
%     inputString - the string/text that we want to append to the matrix
%     availableSize - the length on the background we have (usually input looks like (length(background))
%     textFormatted - a boolean that toggles the text formatting setting
%
%   Outputs:
%     outputMatrix - the matrix created with the text and the available size
%
%   Text and Figure Displays: This function does not display any text or figures, it only creates and outputs a matrix.
%
% % % % % % % % % % %

% string that we input in all lowercase
newString = lower(inputString);

% matrix we make changes to
workingMatrix = [];

%indexes for loop
columnIndex = 1;
rowIndex = 1;

% translation of string into array with values matching the sprite identities of whatever letter it is
translationArray = ones(1,length(newString));

% initialize format setting to be false
formatLimit = false;

% all the sprites we need
spr_space = 1;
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
spr_hyphen = 1011; % change the symbol before N to be a hyphen
spr_questionMark = 822;
spr_colon = 958;
spr_period = 959;
spr_comma = 960; % change percent symbol to comma in sprite sheet
spr_yes = 824;
spr_no = 827;
spr_leftclick = 510;
spr_exclamationPoint = 820;
randomCharacterSprites = [185, 222, 243, 255, 275, 307, 320, 345, 346, 347, 348, 349, 350, 351, 352];
amountOfRandomCharacterSprites = length(randomCharacterSprites);

% for the entire length of the string
for i = 1:length(newString)
    % change the translation array to an array of numbers corresponding to their sprite value
    switch newString(i)
        case 'a'
            translationArray(1,i) = spr_A;
        case 'b'
            translationArray(1,i) = spr_B;
        case 'c'
            translationArray(1,i) = spr_C;
        case 'd'
            translationArray(1,i) = spr_D;
        case 'e'
            translationArray(1,i) = spr_E;
        case 'f'
            translationArray(1,i) = spr_F;
        case 'g'
            translationArray(1,i) = spr_G;
        case 'h'
            translationArray(1,i) = spr_H;
        case 'i'
            translationArray(1,i) = spr_I;
        case 'j'
            translationArray(1,i) = spr_J;
        case 'k'
            translationArray(1,i) = spr_K;
        case 'l'
            translationArray(1,i) = spr_L;
        case 'm'
            translationArray(1,i) = spr_M;
        case 'n'
            translationArray(1,i) = spr_N;
        case 'o'
            translationArray(1,i) = spr_O;
        case 'p'
            translationArray(1,i) = spr_P;
        case 'q'
            translationArray(1,i) = spr_Q;
        case 'r'
            translationArray(1,i) = spr_R;
        case 's'
            translationArray(1,i) = spr_S;
        case 't'
            translationArray(1,i) = spr_T;
        case 'u'
            translationArray(1,i) = spr_U;
        case 'v'
            translationArray(1,i) = spr_V;
        case 'w'
            translationArray(1,i) = spr_W;
        case 'x'
            translationArray(1,i) = spr_X;
        case 'y'
            translationArray(1,i) = spr_Y;
        case 'z'
            translationArray(1,i) = spr_Z;
        case ' '
            translationArray(1,i) = spr_space;
        case ':'
            translationArray(1,i) = spr_colon;
        case '.'
            translationArray(1,i) = spr_period;
        case '{'
            translationArray(1,i) = spr_yes;
        case '}'
            translationArray(1,i) = spr_no;
        case '<'
            translationArray(1,i) = spr_leftclick;
        case '!'
            translationArray(1,i) = spr_exclamationPoint;
        case '?'
            translationArray(1,i) = spr_questionMark;
        case ','
            translationArray(1,i) = spr_comma;
        case '0'
            translationArray(1,i) = spr_0;
        case '1'
            translationArray(1,i) = spr_1;
        case '2'
            translationArray(1,i) = spr_2;
        case '3'
            translationArray(1,i) = spr_3;
        case '4'
            translationArray(1,i) = spr_4;
        case '5'
            translationArray(1,i) = spr_5;
        case '6'
            translationArray(1,i) = spr_6;
        case '7'
            translationArray(1,i) = spr_7;
        case '8'
            translationArray(1,i) = spr_8;
        case '9'
            translationArray(1,i) = spr_9;
        case '-'
            translationArray(1,i) = spr_hyphen;
        case '~'
            % this is the only unique case in which if the character is a ~, randomly output from a selection of sprites
            translationArray(1,i) = randomCharacterSprites(randi(amountOfRandomCharacterSprites));
        otherwise
            % this is a random sprite so it's easier to catch when a character isn't supported
            translationArray(1,i) = 856; 
    end
end

% loop that appends the newly created array to a matrix that fits the available size
for j = 1:length(translationArray)
    % indexes letter by letter in the translationArray
    if (columnIndex <= availableSize)
        if textFormatted
            % if we need to format the text, set format limit to false and create two new variables to measure the length of the word that would be cut off
            formatLimit = false;
            lettersLeft = 0;
            endOfWord = 1;
            % loop that works to create a separate array that is the word that would be cut without formatting
            for k = (j:length(translationArray))
                if translationArray(1,k) == 1
                    % if the next character is a space, exit the loop, word ends
                    break
                else
                    % append the current character to an array called lettersLeft that is the letters left in the current word
                    lettersLeft(1,endOfWord) = translationArray(1,k);
                    endOfWord = endOfWord + 1;
                end
                if (length(lettersLeft) >= (availableSize - (columnIndex)))
                    % if the letters left in the current word results in the word being cut off, set format limit to true 
                    formatLimit = true;
                    break
                end
            end
        end
        if formatLimit
            % if the word needs to be formatted, move to the next row and reset column index
            rowIndex = rowIndex + 1;
            columnIndex = 1;
            formatLimit = false;
        end
        if (columnIndex == availableSize)
            % catch all for when we aren't formatting or when formatting doesn't matter
            rowIndex = rowIndex + 1;
            columnIndex = 1;
        end
        % append the current letter to the row and column index in our working matrix from our translation array, move one over by columnIndex++
        workingMatrix(rowIndex,columnIndex) = translationArray(1,j);
        columnIndex = columnIndex + 1;
    end
end

% fill all empty spaces with 1's, 0 is not associated with a sprite, and output
workingMatrix(workingMatrix == 0) = 1;
outputMatrix = workingMatrix;
end
