%% 计算分半信度——permutation

clear;clc;

% ===== 1. 路径设置与参数初始化
data_path = 'E:\inhibition_data\All\behaviour_data\Permutation\cleandata';
mat_files = dir(fullfile(data_path, '*.mat'));
Loops = 10000;  % 置换循环次数

% ========== 核心调整：灵活分半参数 ==========
min_valid_trials = 20;  % 最低有效试次数（≥20才能分半）
inconsistent_marks = [2,4];  % 不一致试次标记

% 结果存储变量（对齐代码一）
std_A = zeros(Loops, 1); std_B = zeros(Loops, 1);
r = zeros(Loops, 1); r1 = zeros(Loops, 1);
stability = [];

% ===== 2. 数据读取与预处理（保留所有≥20试次的被试）
% 用细胞数组存储每个被试的有效试次（兼容不同长度）
Cond1 = cell(length(mat_files), 1);  % 一致试次
Cond2 = cell(length(mat_files), 1);  % 不一致试次
valid_subjects = [];  % 有效被试索引

for sub_idx = 1:length(mat_files)
    % 读取数据
    file_fullpath = fullfile(data_path, mat_files(sub_idx).name);
    sub_data = importdata(file_fullpath);
    
    % 拆分一致/不一致试次 + 剔除NaN
    cons_mask = sub_data(:,1) == 1;
    cons_rt = sub_data(cons_mask, 2);
    cons_rt = cons_rt(~isnan(cons_rt));
    
    incons_mask = ismember(sub_data(:,1), inconsistent_marks);
    incons_rt = sub_data(incons_mask, 2);
    incons_rt = incons_rt(~isnan(incons_rt));
    
    % 判断有效性：任一条件试次<20则剔除，否则保留全部有效试次
    cons_valid = length(cons_rt) >= min_valid_trials;
    incons_valid = length(incons_rt) >= min_valid_trials;
    
    if cons_valid && incons_valid
        Cond1{sub_idx} = cons_rt;
        Cond2{sub_idx} = incons_rt;
        valid_subjects = [valid_subjects, sub_idx];
        fprintf('被试 %d 有效：一致试次=%d，不一致试次=%d\n', ...
            sub_idx, length(cons_rt), length(incons_rt));
    else
        Cond1{sub_idx} = [];
        Cond2{sub_idx} = [];
        fprintf('被试 %d 剔除：一致试次=%d，不一致试次=%d（均需≥%d）\n', ...
            sub_idx, length(cons_rt), length(incons_rt), min_valid_trials);
    end
end

% 过滤有效被试
Cond1 = Cond1(valid_subjects);
Cond2 = Cond2(valid_subjects);
n_valid_sub = length(Cond1);
fprintf('\n最终有效被试总数：%d\n', n_valid_sub);
if n_valid_sub == 0
    error('无有效被试，请检查数据或调整min_valid_trials');
end

% ===== 3. 置换检验计算分半信度（动态1:1分半，保留代码一核心逻辑）
h = waitbar(0,'Pls wait......');
for i=1:Loops
    waitbar(i/Loops,h,[num2str(i/Loops*100),' %']);
    
    % 初始化中位数存储（每个被试动态分半）
    Med1A = zeros(n_valid_sub, 1); Med1B = zeros(n_valid_sub, 1);
    Med2A = zeros(n_valid_sub, 1); Med2B = zeros(n_valid_sub, 1);
    
    for j1=1:n_valid_sub
        % 取出当前被试的所有有效试次
        T1 = Cond1{j1};  % 一致试次（长度不固定）
        T2 = Cond2{j1};  % 不一致试次（长度不固定）
        
        % ========== 核心：动态1:1分半 ==========
        % 步骤1：匹配一致/不一致试次数（取较少的那个）
        n_match = min(length(T1), length(T2));
        % 步骤2：随机抽取匹配的试次数（保证两组试次数量一致）
        T1_rand = T1(randperm(length(T1), n_match));
        T2_rand = T2(randperm(length(T2), n_match));
        % 步骤3：生成随机索引，按1:1分半（奇数试次则前半少1个）
        rand_ind = randperm(n_match);
        n_half = floor(n_match / 2);  % 动态分半数量
        
        % 计算分半中位数（替代代码一的固定50:50）
        Med1A(j1) = median(T1_rand(rand_ind(1:n_half)));
        Med1B(j1) = median(T1_rand(rand_ind(n_half+1:end)));
        Med2A(j1) = median(T2_rand(rand_ind(1:n_half)));
        Med2B(j1) = median(T2_rand(rand_ind(n_half+1:end)));
    end
    
    % 沿用代码一的相关系数计算逻辑
    xa = Med2A - Med1A;
    xb = Med2B - Med1B;
    std_A(i) = std(xa);
    std_B(i) = std(xb);
    
    % 计算相关系数（防除零错误）
    if std_A(i) > 0 && std_B(i) > 0
        r(i) = (sum(xa.*xb)/n_valid_sub - mean(xa)*mean(xb)) / (std_A(i)*std_B(i));
        r(i) = abs(r(i));
        r1(i) = 2*r(i)/(1+r(i));  % Fisher Z转换
    else
        r(i) = 0;
        r1(i) = 0;
    end
end
close(h);

% ===== 4. 结果输出
r1_valid = r1(r1 > 0);
mean_r1 = mean(r1_valid);
ci95 = quantile(r1_valid, [0.025, 0.975]);
mean_r = mean(r(r > 0));

fprintf('\n==================== 分半信度结果 ====================\n');
fprintf('有效被试数：%d\n', n_valid_sub);
fprintf('置换循环次数：%d\n', Loops);
fprintf('平均Fisher Z信度值：%.4f\n', mean_r1);
fprintf('95%%置信区间：[%.4f, %.4f]\n', ci95(1), ci95(2));
fprintf('平均原始相关系数：%.4f\n', mean_r);

stability(:,1) = mean_r1;

% ===== 5. 可选：绘制Z分数分布直方图
figure('Color','white','Position',[100,100,800,600]);  % 设置窗口大小和背景
histogram(r1_valid, 50);  % r1_valid对应原代码的all_z_valid
xlabel('Fisher Z 分数','FontSize',12);
ylabel('频次','FontSize',12);
title(sprintf('分半信度Z分数分布（有效被试n=%d，Z均值=%.4f）', n_valid_sub, mean_r1), 'FontSize',14);
grid on;
% 可选：添加均值线，更直观
hold on;
xline(mean_r1, 'r--', sprintf('均值 = %.4f', mean_r1), 'FontSize',10);
hold off;