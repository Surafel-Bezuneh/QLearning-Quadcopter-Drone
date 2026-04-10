  
close all
clc
clear all
%% Z ekseninde 50 adımda  1000 cm (10 metre) yükselme
z_1 = linspace(0, 10, 50);

% X ekseninde 10 metre hareket ve aynı yükseklikte devam etme
z_2 = 10 * ones(1, 100);

% Y ekseninde 10 metre hareket ve aynı yükseklikte devam etme
x_2 = 10 * ones(1, 100);
z_3 = 10 * ones(1, 100);

% X ekseninde -10 metre hareket ve aynı yükseklikte devam etme
x_3 = -10 * ones(1, 100);
y_2 = linspace(1, 15, 100); 
% Y ekseninde -10 metre hareket ve aynı yükseklikte devam etme
y_3 = linspace(0, -10, 100);
z_5 = 10 * ones(1, 100);

% Toplam x, y, z vektörlerini birleştir
x = [zeros(1, 50), x_2, x_3];
y = [zeros(1, 50), y_2, y_3];
z = [z_1, z_2, z_3];

% Son konumda Z ekseninde 10 metre yükselme
z_6 = z(end) + ones(size(z(end))) * 10;

% Rota takip
x_4 = linspace(x(end), x(end) + 10, 100);
y_4 = linspace(y(end), y(end) + 10, 100);
z_7 = z_6 * ones(1, 100);

% Tüm koordinatları birleştirme
x = [x, x_4];
y = [y, y_4];
z = [z, z_6, z_7];
yaw = zeros(1, length(x));
roll = zeros(1, length(x));
pitch = zeros(1, length(x));


hold off;
grid on
plot3(x(end), y(end), z(end), 'bx', 'MarkerSize', 15); % Final pozisyon

 %% QuadCopter Animasyonu Fonksiyonu
  drone_Animation(x,y,z,roll,pitch,yaw)
% A harfini belirtilen koordinata ekleyin
xa = 10;
ya = 0;
za = 10;
text(xa, ya, za, 'A', 'FontSize', 16, 'FontWeight', 'bold', 'Color', 'r');

% B harfini belirtilen koordinata ekleyin
xb = 10;
yb = 15;
zb = 10;
text(xb, yb, zb, 'B', 'FontSize', 16, 'FontWeight', 'bold', 'Color', 'r');

% C harfini belirtilen koordinata ekleyin
xc = -10;
yc = -10;
zc = 20;
text(xc, yc, zc, 'C', 'FontSize', 16, 'FontWeight', 'bold', 'Color', 'r');

 % Kareyi oluşturmak için köşe noktalarının koordinatlarını belirleyin
kare_x = [5, 5, -5, -5, 5]; % X koordinatları
kare_y = [5, -5, -5, 5, 5]; % Y koordinatları
kare_z = [10, 10, 10, 10, 10]; % Z koordinatları (belirli bir yükseklikte)

% Birinci kareyi belirli koordinatlara taşıma
x_center = 10;
y_center = 2.0798;
z_center = 10;

% İkinci kareyi belirli koordinatlara taşıma
x_center_2 = -10;
y_center_2 = -6.66667;
z_center_2 = 10;

% İçi boş kareleri çizmek için köşe noktalarını birleştirin
x1 = [0.7 * kare_x + x_center, NaN, 0.7 * kare_x + x_center]; % Birinci kare
y1 = [0.7 * kare_z + y_center, NaN, 0.7 * kare_z + y_center]; % Birinci kare
z1 = [0.7 * kare_y + z_center, NaN, 0.7 * kare_y + z_center]; % Birinci kare

x2 = [0.7 * kare_x + x_center_2, NaN, 0.7 * kare_x + x_center_2]; % İkinci kare
y2 = [0.7 * kare_z + y_center_2, NaN, 0.7 * kare_z + y_center_2]; % İkinci kare
z2 = [0.7 * kare_y + z_center_2, NaN, 0.7 * kare_y + z_center_2]; % İkinci kare

%% Kareleri 3 boyutlu grafikte çiz

plot3(x1, y1, z1, 'b', 'LineWidth', 2); % Birinci kare (renk: mavi, çizgi kalınlığı: 2)
hold on;
plot3(x2, y2, z2, 'r', 'LineWidth', 2); % İkinci kare (renk: kırmızı, çizgi kalınlığı: 2)
xlabel('Y Ekseni');
ylabel('X Ekseni');
zlabel('Z Ekseni');
%title('İki İçi Boş Kare Engeli');
axis equal; % Eksenlerin oranını eşit yapar
grid on;




view(3); % 3 boyutlu görünümü ayarla
xlim([-30, 30]); % X ekseninde sınırları ayarla
ylim([-30, 30]); % Y ekseninde sınırları ayarla
zlim([0, 35]); % Z ekseninde sınırları ayarla

