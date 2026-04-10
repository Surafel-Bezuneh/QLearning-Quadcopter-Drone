function action = epsilon_greedy_policy(q_table, epsilon,x,y,z)
% Epsilon değeri
epsilon_decay = 0.999;
epsilon = max(0.01, epsilon * epsilon_decay);
 % Epsilon değerinin her bölümde azalma oranı

% Epsilon değerini güncelle (azalt)
       %epsilon = epsilon * epsilon_decay;

% Bu koşul epsilon-greedy stratejisinin bir parçasıdır. 
% Eğer rastgele üretilen bir sayı epsilon değerinden küçükse,...
% yani eylem için rastgele keşif yapılacaksa, bu koşul doğru olur.
    if rand() <   epsilon  %

        % Rastgele keşif kontrolü rastgele bir eylem seçimini gerçekleştirir.q_table içindeki eylemlerin sayısını belirler.. 
        % ve bu eylemler arasından rastgele bir eylem seçer. randi() fonksiyonu,...
        % belirtilen aralıkta rastgele bir tamsayı döndürür. 
        % Eylem, Q-değer tablosunun üçüncü boyutu boyunca (4. boyut) rastgele seçilir.

        action = randi([1,size(q_table, 4)]);  % Düzeltilmiş aralıkla rastgele eylem
    else
     % Bu satır, Q-değer tablosundaki en yüksek Q-değeri ve bu değere karşılık gelen eylemi belirler. 
     % max() fonksiyonu, verilen dizi içindeki en yüksek değeri ve bu değere karşılık gelen dizin numarasını döndürür.
     % Ancak, sadece dizideki değeri değil, aynı zamanda dizideki bu değere karşılık gelen indisleri de bulur. 
     % Burada, ~ kullanarak ilk dönüş değerini yok sayarız (bu durumda maksimum değeri). action değişkeni, 
     % en yüksek Q-değerine sahip olan eylemin dizin numarasını temsil eder.
        [~, action] = max(q_table(x + 11, y + 11, z + 11,:));  % Maksimum Q-değeriyle sömürü
    end  
end
