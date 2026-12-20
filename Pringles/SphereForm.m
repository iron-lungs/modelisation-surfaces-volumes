%% Sphère : 
clear all

Initialization

theta=[0:.01:2*pi];
phi=[-0.5*pi:.05:0.5*pi];
[THETA,PHI]=meshgrid(theta,phi);

x=cos(PHI).*cos(THETA);
y=cos(PHI).*sin(THETA);
z=sin(PHI);

mesh(x,y,z)

% r=2;
% 
% theta=0:0.001:20*pi;
% psy=0:0.001:20*pi;
% 
% x=r*cos(theta).*sin(psy);
% y=r*sin(theta).*sin(psy);
% z=r*cos(psy);
% 
% plot3(x,y,z,'r')
% grid;


% % x = linspace (0,200,500) ; 
% % y = linspace (0,200,length(x)) ;
% % 
% % a = 50 ; 
% % b = 50 ; 
% % c = 50 ; 
% % R2 = 100 ; 
% % 
% % z = zeros (length(x), length(x)) ;
% % z2 = zeros (length(x), length(x)) ;
% % 
% % for k = 1 : length(x) 
% %     for j = 1 : length(x) 
% %         
% %     z(k,j) = R2 -((x(k)-a)^2)-((y(j)-b)^2) ;
% %     
% %     z2(k,j) = (z(k,j)-c)^2  ; 
% %         
% %     end 
% % end 



% Final Plot 
[X,Y] = meshgrid(x,y) ; 
figure
mesh(X,Y,z2) 

ylabel( 'Y' );
xlabel( 'X' );
zlabel( 'Z' );

title('sphère');
        
        
        
        
        