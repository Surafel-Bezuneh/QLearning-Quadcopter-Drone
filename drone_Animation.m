function animation = drone_Animation(x,y,z,roll,pitch,yaw)
%% Tasarım parametrelerini tanımlayın
D2R = pi/180; %Dereceyi radyana dönüştürmek için
R2D = 180/pi; %Radyanı dereceye dönüştürmek için
b   = 6;   % Quadcopter'ın tamamen kapladığı alanın uzunluğu (metre)
a   = b/3;   % Quadcopter'ın küçük kare tabanının uzunluğu (b/4)
H   = 0.6;  % Drone'un Z yönündeki yüksekliği (0.06 metre)
H_m = H+H/2; % Motorun Z yönündeki yüksekliği (0.06 + 0.03 = 0.09 metre)
r_p = b/4;   % Pervanenin yarı çapı
%% Dönüşümler
ro = 45*D2R;                   % Quadcopter'ın tabanını döndürme açısı
Ri = [cos(ro) -sin(ro) 0;
      sin(ro) cos(ro)  0;
       0       0       1];     % Baz koordinatlarını döndürmek için rotasyon matrisi 
base_co = [-a/2  a/2 a/2 -a/2; % Baz kordinatları
           -a/2 -a/2 a/2 a/2;
             0    0   0   0];
base = Ri*base_co;             % Temel Koordinatları 45 Derece Döndürmek 

to = linspace(0, 2*pi);
xp = r_p*cos(to);
yp = r_p*sin(to);
zp = zeros(1,length(to));
%% Şekil grafiğini tanımla
 fig1 = figure('pos', [0 50 800 600]);
 hg   = gca;
 view(68,53);
 grid on;
 axis equal;
 xlim([-30 30]); ylim([-30 30]); zlim([0 35]);
 title(' Drone Animasiyon')
 xlabel('X[m]');
 ylabel('Y[m]');
 zlabel('Z[m]');
 hold(gca, 'on');
 
%% Farklı parçaların tasarımı
% taban karesi tasarımı
 drone(1) = patch([base(1,:)],[base(2,:)],[base(3,:)],'r');
 drone(2) = patch([base(1,:)],[base(2,:)],base(3,:)+H,'r');
 alpha(drone(1:2),0.7);
% design 2 parpendiculer legs of quadcopter 
 [xcylinder ,ycylinder, zcylinder] = cylinder([H/2 H/2]);
 drone(3) =  surface(b*zcylinder-b/2,ycylinder,xcylinder+H/2,'facecolor','b');
 drone(4) =  surface(ycylinder,b*zcylinder-b/2,xcylinder+H/2,'facecolor','b') ; 
 alpha(drone(3:4),0.6);
% design 4 cylindrical motors 
 drone(5) = surface(xcylinder+b/2,ycylinder,H_m*zcylinder+H/2,'facecolor','r');
 drone(6) = surface(xcylinder-b/2,ycylinder,H_m*zcylinder+H/2,'facecolor','r');
 drone(7) = surface(xcylinder,ycylinder+b/2,H_m*zcylinder+H/2,'facecolor','r');
 drone(8) = surface(xcylinder,ycylinder-b/2,H_m*zcylinder+H/2,'facecolor','r');
 alpha(drone(5:8),0.7);
% design 4 propellers
 drone(9)  = patch(xp+b/2,yp,zp+(H_m+H/2),'c','LineWidth',0.5);
 drone(10) = patch(xp-b/2,yp,zp+(H_m+H/2),'c','LineWidth',0.5);
 drone(11) = patch(xp,yp+b/2,zp+(H_m+H/2),'p','LineWidth',0.5);
 drone(12) = patch(xp,yp-b/2,zp+(H_m+H/2),'p','LineWidth',0.5);
 alpha(drone(9:12),0.3);

% Son konumu yazdır
son_x = x(end);
son_y = y(end);
son_z = z(end);

fprintf('Drone son konumu:\n');
fprintf('X: %.2f m\n', son_x);
fprintf('Y: %.2f m\n', son_y);
fprintf('Z: %.2f m\n', son_z);
%% Bir grup nesne oluşturma ve ana yüzey ile ilişkilendirme
  combinedobject = hgtransform('parent',hg );
  set(drone,'parent',combinedobject)
%  drawnow
 
 for i = 1:length(x)
  
     ba = plot3(x(1:i),y(1:i),z(1:i), 'b:','LineWidth',1.5);
   
     translation = makehgtform('translate',...
                               [x(i) y(i) z(i)]);
     %set(combinedobject, 'matrix',translation);
     rotation1 = makehgtform('xrotate',(pi/180)*(roll(i)));
     rotation2 = makehgtform('yrotate',(pi/180)*(pitch(i)));
     rotation3 = makehgtform('zrotate',yaw(i));
     %scaling = makehgtform('scale',1-i/20);
     set(combinedobject,'matrix',...
          translation*rotation3*rotation2*rotation1);
      
      %movieVector(i) =  getframe(fig1);
        %delete(b);
     drawnow
   % pause(0.2);
 end

 
