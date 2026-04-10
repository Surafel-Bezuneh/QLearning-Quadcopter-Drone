%% Hedef konum (x, y, z) koordinatları
hedef_x = 0;
hedef_y = 0;
hedef_z = 20;

onceki_x = x;
onceki_y = y;
onceki_z = z;
%% Engellerin konumları
engel_x = [10, -10]; % Örneğin iki engelin x koordinatları
engel_y = [2.0798, -6.66667]; % Örneğin iki engelin y koordinatları
engel_z = [10, 10]; % Örneğin iki engelin z koordinatları

%% Ödül fonksiyonu
% reward_function adında bir anonim fonksiyon oluşturuyoruz.
% Bu fonksiyon, drone'un hedefe ne kadar yaklaştığını ölçmek için bir ödül hesaplar. 
% Hedefe yaklaştıkça ödül artar.

%% Q-değer tablosu
%q_table adında bir dört boyutlu dizi oluşturuyoruz. 
% Bu dizi, her bir konum ve her bir eylem için bir Q-değerini saklar.
% Başlangıçta tüm Q-değerleri sıfır olarak ayarlanır.

q_table = zeros(41,41, 41, 4); % 3 boyut için sadece bir eleman

% Öğrenme parametreleri
learning_rate = 0.8; % Öğrenme oranı
discount_factor = 0.8; % İndirgeme faktörü
epsilon = 1.0; % Epsilon başlangıç değeri

% Epsilon değerlerini saklamak için bir dizi oluştur
   epsilon_values = zeros(1000, 1); 
    

%% Algoritmayı çalıştır
% 150 bölüm (episode) boyunca bir döngü oluşturuyoruz.
for episode = 1:160
    % Başlangıç durumu
    % Başlangıç konumu (x, y, z) sıfır olarak ayarlanır.
    x = 0;
    y = 0;
    z = 0;
    % Burada yapılacak işlemler
    % Episode'u sonlandırmak için bir flag
    % Her bir bölümde, drone'un hedefe ulaşana kadar bir döngü oluşturulur.
    done = false;

     
    while ~done

       % Eylem seç
       % Epsilon-greedy politikası kullanılarak bir eylem seçilir.
       % Bu bazen rastgele bir eylem seçilirken, bazen de en yüksek Q-değeri olan eylem seçilir.
        action = epsilon_greedy_policy(q_table, epsilon,x,y,z);
        
        % Eylemi gerçekleştir
        [x_next, y_next, z_next] = update_state(x, y, z, action);
        
        % Ödülü al
        % Ödül fonksiyonu kullanılarak, sonraki durum için bir ödül hesaplanır.
        reward = reward_function(x, y, z, hedef_x, hedef_y, hedef_z, engel_x, engel_y, engel_z, onceki_x, onceki_y, onceki_z);
        disp(['Ödül: ', num2str(reward)]);

        % Q-değer tablosunu güncelle
        q_table = update_q_table(q_table, x, y, z, action, reward, x_next, y_next, z_next, learning_rate, discount_factor);


 
     
   
        % Durum güncelleme
        % Drone'un konumu (x, y, z) sonraki durumla güncellenir.
        x = x_next;
        y = y_next;
        z = z_next;
        
       % Episode'u sonlandırma koşulu
       % Eğer drone sınırların dışına çıkarsa, bölüm (episode) sonlandırılır.
        if x > 1 || x < -1 || y > 1 || y < -1 || z > 1 || z < -1
            done = true;
            break;
        end
        % Epsilon değerlerini kaydet
   epsilon = max(0.01, epsilon * 0.995); % Burada epsilon değerini ayarla
     
    end
    epsilon_values(episode) = epsilon;
end

%% Q-değerlerini saklayacağınız dosya adı ve yolu
filename = 'q_values.mat';

% Q-değerlerini saklamak istediğiniz değişkenin adı
q_values = q_table;

% Mat dosyasına kaydetme işlemi
save(filename, 'q_values');

% Mat dosyasını yükleme işlemi
loaded_data = load('q_values.mat');

% Yüklenen Q-değerlerini kullanma
q_values_loaded = loaded_data.q_values;


%% Drone animasyonu (drone_Animation )
drone_Animation(x, y, z, hedef_x, hedef_y, hedef_z);

%  (engelleri konumlandırmak ve çizmek için kod)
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


% Plot ayarları
xlabel('X Ekseni');
ylabel('Y Ekseni');
zlabel('Z Ekseni');
axis equal;
grid on;
view(3);
xlim([-60, 60]);
ylim([-60, 60]);
zlim([-10, 60]);

%% Her bir eylemin Q-değerlerini tek bir grafikte gösterme
figure;
hold on;

for action_index = 1:size(q_table, 4)
    % Eylemin Q-değerlerini al
    q_values = squeeze(q_table(:,:,:, action_index));
    
    % Eylemin Q-değerlerini çiz
    plot(1:length(q_values(:)), q_values(:), 'DisplayName', sprintf('Eylem %d', action_index));
end

hold off;

xlabel('Durum');
ylabel('Q-değerleri');
title('Her Bir Eylemin Q-değerleri');
legend('show');


% Epsilon değerlerini grafikte göster
hold off
figure;
plot(1:1000, epsilon_values, 'DisplayName', 'Epsilon');
xlabel('Episode');
ylabel('Epsilon Değeri');
title('Epsilon Değerleri');
legend('show');

% zaman dizisi oluştur
times = 0:0.05:5; % Zaman aralığını 0.5 adımla 10 saniyeye kadar oluştur
% Ödülleri zamana karşı grafiğe çizme
hold on
figure;
plot(times, reward, 'o', 'LineWidth', 2);
xlabel('Zaman (saniye)');
ylabel('Ödül');
title('Zamana Karşı Ödül');
grid on;

% Drone animasyonu
for i = 1:length(x)
    hold off
    figure;
    plot3(x(i), y(i), z(i), 'bo-'); % Drone pozisyonunu çizin
    plot3(x1, y1, z1, 'b', 'LineWidth', 2); % Birinci kare
    plot3(x2, y2, z2, 'r', 'LineWidth', 2); % İkinci kare
    pause(0.1); % Animasyon hızı
    
end

plot3(x(end), y(end), z(end), 'bx', 'LineWidth', 15); % Final pozisyon