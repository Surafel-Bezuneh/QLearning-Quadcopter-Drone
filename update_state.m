function [x_next, y_next, z_next] = update_state(x, y, z, action)
    % Eylem uzayını tanımla (her eksen için 3 olasılık)
    % Eylem uzayını x, y ve z yönlerindeki tüm kombinasyonları içerecek şekilde tanımlıyoruz.
    actions = [-1, -1, -1;
               -1, -1,  0;
               -1, -1,  1;
               -1,  0, -1;
               -1,  0,  0;
               -1,  0,  1;
               -1,  1, -1;
               -1,  1,  0;
               -1,  1,  1;
                0, -1, -1;
                0, -1,  0;
                0, -1,  1;
                0,  0, -1;
                0,  0,  0;
                0,  0,  1;
                0,  1, -1;
                0,  1,  0;
                0,  1,  1;
                1, -1, -1;
                1, -1,  0;
                1, -1,  1;
                1,  0, -1;
                1,  0,  0;
                1,  0,  1;
                1,  1, -1;
                1,  1,  0;
                1,  1,  1];

    % Eylem uzayı boyutunu kontrol et
    if action < 1
        error('Action index is too small. It must be between 1 and %d.', size(actions, 1));
    elseif action > size(actions, 1)
        error('Action index is too large. It must be between 1 and %d.', size(actions, 1));
    end
    
    % Eyleme göre x, y ve z'yi güncelle
    x_next = x + actions(action, 1);
    y_next = y + actions(action, 2);
    z_next = z + actions(action, 3);
end
