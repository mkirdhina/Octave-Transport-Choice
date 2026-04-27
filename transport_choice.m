clc;
clear;
close all;

% -----------------------------
% FORCE GRAPHICS (IMPORTANT)
% -----------------------------
graphics_toolkit("qt");

% -----------------------------
% 1. TRANSPORT OPTIONS
% -----------------------------
transport = {"Self Drive", "Carpool", "Public Transport", "E Hailing"};
n_transport = length(transport);

% -----------------------------
% 2. NUMBER OF RESPONDENTS
% -----------------------------
num_respondents = input("Enter number of respondents: ");

% Initialize matrices
cost = zeros(num_respondents, n_transport);
journey = zeros(num_respondents, n_transport);
food = zeros(num_respondents, n_transport);
experience = zeros(num_respondents, n_transport);
ranking = zeros(num_respondents, n_transport);

% -----------------------------
% 3. RANKING INPUT
% -----------------------------
disp(" ");
disp("===== RANK EACH TRANSPORT (1 = BEST, 4 = WORST) =====");

for r = 1:num_respondents
    fprintf("\nRespondent %d\n", r);
    used_ranks = [];

    for t = 1:n_transport
        valid = false;

        while ~valid
            rank_input = input(sprintf("Rank %s (1-4): ", transport{t}));

            if ismember(rank_input,1:4) && ~ismember(rank_input, used_ranks)
                ranking(r,t) = rank_input;
                used_ranks(end+1) = rank_input;
                valid = true;
            else
                disp("Invalid input! Choose unique number 1–4.");
            end
        end
    end
end

% -----------------------------
% 4. RATING INPUT (WITH FIX)
% -----------------------------
disp(" ");
disp("===== RATE EACH TRANSPORT (1–5) =====");

for t = 1:n_transport
    fprintf("\n===== %s =====\n", transport{t});

    for r = 1:num_respondents
        fprintf("\nRespondent %d\n", r);

        % COST
        valid = false;
        while ~valid
            temp = input("Cost (1–5): ");
            if ismember(temp,1:5)
                cost(r,t) = temp;
                valid = true;
            else
                disp("Invalid! Enter 1–5 only.");
            end
        end

        % JOURNEY
        valid = false;
        while ~valid
            temp = input("Journey (1–5): ");
            if ismember(temp,1:5)
                journey(r,t) = temp;
                valid = true;
            else
                disp("Invalid! Enter 1–5 only.");
            end
        end

        % FOOD
        valid = false;
        while ~valid
            temp = input("Food (1–5): ");
            if ismember(temp,1:5)
                food(r,t) = temp;
                valid = true;
            else
                disp("Invalid! Enter 1–5 only.");
            end
        end

        % EXPERIENCE
        valid = false;
        while ~valid
            temp = input("Experience (1–5): ");
            if ismember(temp,1:5)
                experience(r,t) = temp;
                valid = true;
            else
                disp("Invalid! Enter 1–5 only.");
            end
        end
    end
end

% -----------------------------
% 5. AVERAGE (FIXED)
% -----------------------------
avg_cost = mean(cost, 1);
avg_journey = mean(journey, 1);
avg_food = mean(food, 1);
avg_experience = mean(experience, 1);

% -----------------------------
% 6. WEIGHTS (BALANCED)
% -----------------------------
weight_cost = 0.3;
weight_journey = 0.2;
weight_food = 0.2;
weight_experience = 0.3;

% -----------------------------
% 7. UTILITY
% -----------------------------
utility = -weight_cost .* avg_cost ...
          + weight_journey .* avg_journey ...
          + weight_food .* avg_food ...
          + weight_experience .* avg_experience;

% -----------------------------
% 8. PROBABILITY
% -----------------------------
exp_utility = exp(utility);
probability = exp_utility / sum(exp_utility);

% -----------------------------
% 9. DISPLAY RESULTS
% -----------------------------
disp(" ");
disp("===== FINAL RESULTS =====");
fprintf("Transport\t\tUtility\t\tProbability\n");

for t = 1:n_transport
    fprintf("%-20s\t%.3f\t\t%.3f\n", transport{t}, utility(t), probability(t));
end

% -----------------------------
% 10. BEST OPTION
% -----------------------------
[~, index] = max(probability);
fprintf("\nMost preferred transport: %s\n", transport{index});

% -----------------------------
% 11. GRAPH (UTILITY)
% -----------------------------
figure(1);
bar(utility);
set(gca,'XTick',1:n_transport);
set(gca,'XTickLabel',transport);
title("Utility");
xlabel("Transport");
ylabel("Value");
grid on;
drawnow;

% -----------------------------
% 12. GRAPH (PROBABILITY)
% -----------------------------
figure(2);
bar(probability);
set(gca,'XTick',1:n_transport);
set(gca,'XTickLabel',transport);
title("Probability");
xlabel("Transport");
ylabel("Value");
grid on;
drawnow;

% -----------------------------
% KEEP WINDOW OPEN
% -----------------------------
disp("Press ENTER to close...");
pause;
