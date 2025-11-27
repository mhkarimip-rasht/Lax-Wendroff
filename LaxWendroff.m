%---------------------------------------------------------------
%    Raveshe Lax-wendroff:
%     u_t(x,t) + u_x(x,t) = 0,                    xmin < x < xmax,    0 < t < tend
%     u(x, 0) = sin(2*pi*x),                      xmin < x < xmax
%     Halle daqiq b ezaye currant number 1 b dast mi ayad
%     Halle Tahlili:     u(x,t)= f(x-t)=exp(-10*(x-t-0.2)^2)
%---------------------------------------------------------------
clear all;                                            % pak kardane moteqayyerha
clc ;                                                 % pak kardane safe
xmin=0; xmax=2;                                       % damaneye x
J = 100;                                              % tedad taqsime bazeye x
dx = (xmax-xmin) / J;                                 % andazeye mesh
tend = 1.5;                                           % zamane payan
Nt =75;                                             % tedad taqsime bazeye t
dt = tend/Nt;                   
c = 1;                                                % sabet dar moadeleye moj
mu = dt/dx; 
if mu > 1.0                                           % sharte paydari
   error('mu should < 1.0!')
end

% Mohasebeye sharayete avvalie---------------------------------------------------------------

x = xmin : dx : xmax;            
f = sin(2*pi*x);                                      % b surate f(1:J+1)  zakhire mishavad

%  baraye estefade az adade tolid shode dar loop lazemast matrise zeros ra tarif konim 
u = zeros(J+1,Nt);   
% Halle adadi baraye har gereh---------------------------------------------------------------

u(1,:) = 0;
u(J+1,:) = 0;
for n = 1:Nt
    t = n*dt;                                          % zamane jari
    if n==1                                            % game avval zamani
       for j=2:26                                     % gerehaye dakheli 
      u(j,n) = f(j) - 0.5*mu*(f(j+1)-f(j-1)) + 0.5*mu^2*(f(j+1)-2*f(j)+f(j-1));
       end      
                                                      % u dar xmax
    else 
       for j=2:J                                      % gerehaye dakheli
        u(j,n) = u(j,n-1) - 0.5*mu*(u(j+1,n-1)-u(j-1,n-1)) +0.5*mu^2*(u(j+1,n-1)-2*u(j,n-1)+u(j-1,n-1));
       end
      
    end
    
    % Halle daqiq baraye har gereh---------------------------------------------------------------
uexact = zeros(201,150);  
I=200;
Mt=150;
dtx=tend/Mt;
uexact(1,:) = 0;
uexact(201,:) = 0;
for m = 1:Mt
    tx = m*dtx;                                          % zamane jari
    if m==1                                            % game avval zamani
       for i=2:26                                      % gerehaye dakheli 
       uexact(i,m) = f(i-1);
       end      
                                                      % u dar xmax
    else 
       for i=2:I                                     % gerehaye dakheli
         uexact(i,m) = uexact(i-1,m-1);
         
       end
      
    end
end
    

     % Halle tahlili
    for j=1:J+1
        xj = xmin + (j-1)*dx;
        u_ex(j,n)=exp(-10*(xj-t-0.2)^2);
    end
    
    % ERROR
      for j=1:J+1
       error(j,n)=sqrt((abs(u_ex(j,n)-u(j,n)))^2);
      end
 
end
        % Rasme U(x,t) baraye hameye makanha  dar chand zamane khas---------------------------------------------------------------

figure;
n=1;
plot(x,u(:,n),'*r'); 
hold on
n=70;
plot(x,u(:,n),'*g');
hold on
n=140;
hold on
plot(x,u(:,n),'*b');
axis ( [0 2 -0.5 1.5] )
ylabel('U(x,t)')
xlabel('x')
