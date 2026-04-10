function reward = reward_function(x, y, z, hedef_x, hedef_y, hedef_z, engel_x, engel_y, engel_z, onceki_x, onceki_y, onceki_z)
    % Hedefe olan mesafe
    hedef_mesafe = sqrt((x - hedef_x).^2 + (y - hedef_y).^2 + (z - hedef_z).^2);
    
    % Engellere olan mesafe (minimum mesafe alınır)
    engel_mesafe = min(sqrt((x - engel_x).^2 + (y - engel_y).^2 + (z - engel_z).^2));
    
    % Hareket değişikliği (drone'un bir adımda ne kadar hareket ettiği)
    hareket_degisikligi = sqrt((x - onceki_x).^2 + (y - onceki_y).^2 + (z - onceki_z).^2);
    
    % Hedefe yaklaşma ödülü ve engelden uzak durma ödülü
    hedef_odulu = 1 - hedef_mesafe / 10;  % Normalize edilmiş hedef ödülü
    engel_odulu = exp(-engel_mesafe / 5); % Engelden uzak durma ödülü (yavaşça azalır)
    
    % Toplam ödül
    reward = hedef_odulu + 0.5 * engel_odulu - 0.1 * hareket_degisikligi; % Hareket değişikliğine ceza
end
