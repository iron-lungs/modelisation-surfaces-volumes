%% Forme de Pringles : 

clear all 

% fun/initialization

x = linspace (0,20,20) ; 
y = linspace (0,20,length(x)) ;
a =2 ; 
b = 2 ; 
z = zeros (length(x), length(x)) ;
% z2 = zeros (length(x), length(x)) ;

for k = 1 : length(x)
    for j = 1 : length(x) 
   z(k,j) = ((x(k)^2)/a)-((y(j)^2)/b) ; 
%     z2(k,j) = z(k,j)*z(k,j) ; 
    end 
end 

% Final Plot 
[X,Y] = meshgrid(x,y) ; 
figure
surf(X,Y,z) 

ylabel( 'Y' );
xlabel( 'X' );
zlabel( 'Z' );

title('Pringles');



