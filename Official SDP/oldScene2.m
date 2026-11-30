% old scene2, originally in the main file for SDP2

% if scene2
%     new_player_row = player_row;
%     new_player_col = 2;
%     %new_goal_row = goal_row;
%     %new_goal_col = 1;
%
%     background2 = world;
%     foreground2 = spr_blank * ones(size(background1));
%     foreground2(new_player_row,new_player_col) = spr_player;
%     %foreground1(new_goal_row,new_goal_col) = goal_sprite;
%
%     drawScene(game_scene,background2,foreground2)
%     while scene2
%         key = getKeyboardInput(game_scene);
%         old_row = new_player_row;
%         old_col = new_player_col;
%         switch key
%             case 'w'
%                 new_player_row = new_player_row - 1;
%             case 'a'
%                 new_player_col = new_player_col - 1;
%             case 's'
%                 new_player_row = new_player_row + 1;
%             case 'd'
%                 new_player_col = new_player_col + 1;
%             case 'e'
%                 if (new_player_col == goal_col && new_player_row == goal_row)
%                     foreground2(:,:) = spr_A;
%                     drawScene(game_scene, background1, foreground2);
%                     pause(0.5);
%                     foreground2(:,:) = spr_B;
%                     drawScene(game_scene, background1, foreground2);
%                     pause(0.45);
%                     foreground2(:,:) = spr_C;
%                     drawScene(game_scene, background1, foreground2);
%                     pause(0.35);
%                     scene1 = false;
%                     scene2 = true;
%                 end
%             case 'escape'
%                 close all
%                 game = false;
%                 return;
%             otherwise
%                 disp("err wrong key")
%         end
%         foreground2(new_player_row,new_player_col) = spr_player;
%         if(old_row ~= new_player_row || old_col ~= new_player_col)
%             foreground2(old_row,old_col) = spr_blank;
%         end
%         drawScene(game_scene, background2, foreground2);
%     end
% end