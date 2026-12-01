function [outputBackground, outputForeground] = f_fadeOut(game_scene, inputBackground, inputForeground, totalTime)
% Gabe
% top-to-bottom wipe that speeds up as it goes
% always uses the same fade sprites as the main file
%
% Inputs:
%   game_scene       - the game window to draw the fade in (input only, not returned)
%   inputBackground  - background matrix as it looks before the fade
%   inputForeground  - foreground matrix as it looks before the fade
%   totalTime        - how long the whole fade takes, in seconds
%
% Outputs:
%   outputBackground - background after the fade (every row is spr_fade2)
%   outputForeground - foreground after the fade (every tile is spr_fade3)

% work on copies so the originals passed in are never touched
workingBackground = inputBackground;
workingForeground = inputForeground;
spr_fade2 = 856;   % same value as spr_fade2 in the main file
spr_fade3 = 888;   % same value as spr_fade3 in the main file
% this makes the last pause <weight>% faster than the first pause and
nRows = height(workingForeground);           % scalar
weights = linspace(1, 0.3, nRows);           % array
% method used for adjustable transition time (why totalTime input is for)
% evenly dispersed in each pause between
delays = totalTime * weights / sum(weights); % scalar * array
for i = 1:nRows
    workingBackground(i,:) = spr_fade2;
    if i > 1
        workingForeground(i-1,:) = spr_fade3;
    end
    drawScene(game_scene, workingBackground, workingForeground);
    pause(delays(i));
end
workingForeground(:,:) = spr_fade3;
drawScene(game_scene, workingBackground, workingForeground);
pause(0.1);
% output
outputBackground = workingBackground;
outputForeground = workingForeground;
end