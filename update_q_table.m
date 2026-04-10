function q_table = update_q_table(q_table, x, y, z, action, reward, x_next, y_next, z_next, alpha, gamma)
  % Q-değer tablosunu güncelle
        % Bellman denklemi kullanılarak Q-değerleri güncellenir. 
        % Yeni Q-değeri, eski Q-değeri ve yeni ödül arasındaki farkın bir kısmı ile güncellenir.

    [~, max_next_action] = max(q_table(x_next + 11, y_next + 11, z_next + 11, :));
    q_table(x + 11, y + 11, z + 11, action) = ...
        (1 - alpha) * q_table(x + 11, y + 11, z + 11, action) + ...
        alpha * (reward + gamma * q_table(x_next + 11, y_next + 11, z_next + 11, max_next_action));
end