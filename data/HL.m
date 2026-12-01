clc;
clear;
close all;
data = readtable("HLTable(R).csv");
head(data)
data.Properties.VariableNames
size(data)
summary(data)

[x_corr,p_corr] = corr( ...
    data.hl_wrc_plus, ...
    data.sonraki_sezon_wrc_plus);

fprintf('Korelasyon: %.4f\n',x_corr);
fprintf('P-value: %.4f\n',p_corr);

model1 = fitlm(data, ...
    'sonraki_sezon_wrc_plus ~ hl_wrc_plus');

disp(model1);

figure;

scatter(data.hl_wrc_plus, ...
    data.sonraki_sezon_wrc_plus,40,'filled');

hold on;

x = linspace(min(data.hl_wrc_plus), ...
    max(data.hl_wrc_plus),100)';

y = predict(model1, ...
    table(x,'VariableNames',{'hl_wrc_plus'}));

plot(x,y,'r','LineWidth',2);

xlabel('High Leverage wRC+');
ylabel('Next Season wRC+');

title('High Leverage wRC+ Regression');

grid on;
hold off;

B = 1000;

player_ids = unique(data.oyuncu_id);

n_players = length(player_ids);

bootstrap_coefficients = zeros(B,1);

rng(42);

for i = 1:B

    sampled_ids = player_ids( ...
        randi(n_players,n_players,1));

    boot_data = data([],:);

    for j = 1:n_players

        player_rows = data( ...
            data.oyuncu_id == sampled_ids(j),:);

        boot_data = [boot_data; player_rows];

    end

    boot_model = fitlm(boot_data, ...
        'sonraki_sezon_wrc_plus ~ hl_wrc_plus');

    bootstrap_coefficients(i) = ...
        boot_model.Coefficients.Estimate(2);

end

confidence_interval = prctile( ...
    bootstrap_coefficients,[2.5 97.5]);

disp('Bootstrap %95 Güven Aralığı:');
disp(confidence_interval);
fprintf('Ortalama katsayi: %.4f\n', ...
    mean(bootstrap_coefficients));

rng(42);

player_ids = unique(data.oyuncu_id);

n = length(player_ids);

shuffled_ids = player_ids(randperm(n));

split_point = floor(0.80*n);

train_ids = shuffled_ids(1:split_point);
test_ids = shuffled_ids(split_point+1:end);

train_data = data(ismember(data.oyuncu_id,train_ids),:);

test_data = data(ismember(data.oyuncu_id,test_ids),:);

model1 = fitlm(train_data, ...
    'sonraki_sezon_wrc_plus ~ hl_wrc_plus');

model2 = fitlm(train_data, ...
    'sonraki_sezon_wrc_plus ~ genel_wrc_plus');

model3 = fitlm(train_data, ...
    'sonraki_sezon_wrc_plus ~ hl_wrc_plus + genel_wrc_plus');

actual = test_data.sonraki_sezon_wrc_plus;

pred1 = predict(model1,test_data);
pred2 = predict(model2,test_data);
pred3 = predict(model3,test_data);

rmse = [
    sqrt(mean((actual-pred1).^2))
    sqrt(mean((actual-pred2).^2))
    sqrt(mean((actual-pred3).^2))
    ];

mae = [
    mean(abs(actual-pred1))
    mean(abs(actual-pred2))
    mean(abs(actual-pred3))
    ];

results = table( ...
    ["HL wRC+";"Genel wRC+";"HL + Genel wRC+"], ...
    rmse,mae, ...
    'VariableNames',{'Model','RMSE','MAE'});

disp(results);

writetable(results,'model_comparison.csv');

writematrix(bootstrap_coefficients, ...
    'bootstrap_coefficients.csv');

saveas(gcf,'regression_plot.png');