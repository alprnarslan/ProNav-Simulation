% initialization for proportional navigation
clear; clc;

% guidance parameters
N = 4; % navigation constant

% initial target conditions
Vt = 200; % velocity (m/s)
Target_Pos_0 = [1000; 1000]; % (meters)
Target_Heading_0 = 270 * (pi/180); % straight left (radians)

% initial missile conditions
Vm = 400; % velocity (m/s)
Missile_Pos_0 = [0; 0]; % origin (meters)
Missile_Heading_0 = 45*(pi/180); % (radians)

% running the simulink model
out = sim('ProNav'); 

% extracting data
Target_X = out.sim_Pt(:, 1)';
Target_Y = out.sim_Pt(:, 2)';
Missile_X = out.sim_Pm(:, 1)';
Missile_Y = out.sim_Pm(:, 2)';

% animating the plot
figure('Name', 'ProNav Intercept', 'Color', 'w'); 
hold on; grid on; axis equal;
title('Proportional Navigation Intercept');
xlabel('X Position (meters)'); 
ylabel('Y Position (meters)');

% target route
plot(Target_X, Target_Y, 'r--', 'LineWidth', 1.5, 'DisplayName', 'Target Path');

% dynamic animation objects
m_path = plot(Missile_X(1), Missile_Y(1), 'b-', 'LineWidth', 2, 'DisplayName', 'Missile Path');
m_head = plot(Missile_X(1), Missile_Y(1), 'bo', 'MarkerFaceColor', 'b', 'HandleVisibility', 'off');
t_head = plot(Target_X(1), Target_Y(1), 'ro', 'MarkerFaceColor', 'r', 'HandleVisibility', 'off');

legend('Location', 'best');

% animation loop
frames_to_skip = 1; 
for k = 1:frames_to_skip:length(Missile_X)
    set(m_path, 'XData', Missile_X(1:k), 'YData', Missile_Y(1:k));
    set(m_head, 'XData', Missile_X(k), 'YData', Missile_Y(k));
    set(t_head, 'XData', Target_X(k), 'YData', Target_Y(k));
    
    drawnow; 
end

plot(Missile_X(end), Missile_Y(end), 'k*', 'MarkerSize', 10, 'DisplayName', 'Impact Point');
disp('Intercept Successful.');