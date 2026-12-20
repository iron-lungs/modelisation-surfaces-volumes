%% Forme de Pomme : 

clear all 

% fun/initialization

x = linspace (-100,100,20) ; 
y = linspace (-100,100,length(x)) ;
cz =2 ;

for k1 = 1 : length(x)
    for j1 = 1 : length(x) 
        
a(k1,j1) = x(k1)^2 + y(j1)^2 ; 
    end
end

%z = zeros (length(x), length(x)) ;
% z2 = zeros (length(x), length(x)) ;

for k = 1 : length(x)
    for j = 1 : length(x) 
        z(k,j) = sqrt(cz)*a(k,j)^(1/4)+1i*sqrt(cz*a(k,j)) ; 
%   z(k,j) = sqrt(cz)*sqrt(sqrt(((x(k))^2)+((y(j))^2))-((x(k))^2)+((y(j))^2)); 
%     z2(k,j) = z(k,j)*z(k,j) ; 
    end 
end 

z2 = abs(z) ; 

% Final Plot 
[X,Y] = meshgrid(x,y) ; 
figure
surf(X,Y,z2) 

ylabel( 'Y' );
xlabel( 'X' );
zlabel( 'Z' );

title('Pomme');