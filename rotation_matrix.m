function R = rotation_matrix(yaw, roll, pitch)
    % Dönüş matrislerini oluştur
    R_yaw = [cos(yaw), -sin(yaw), 0;
            sin(yaw), cos(yaw), 0;
            0, 0, 1];
    R_roll = [1, 0, 0;
             0, cos(roll), -sin(roll);
             0, sin(roll), cos(roll)];
    R_pitch = [cos(pitch), 0, sin(pitch);
              0, 1, 0;
              -sin(pitch), 0, cos(pitch)];
    
    % Dönüş matrislerini birleştir
    R = R_yaw * R_roll * R_pitch;
end