function q = cinematica_inversa(x, y, L1, L2, g)
    n=length(x);
    Lsquare = L1^2 + L2^2;
    d=(L1+L2)^2;
    q = zeros(2,n);
    
    for k=1:n       
        psquare = x(k)^2 + y(k)^2;
    
	    q(2,k) = (-1)^g*acos((psquare-Lsquare)/(2*L1*L2));
    
        a=L1+L2*cos(q(2,k));
        b=L2*sin(q(2,k));
    
        c1=(a*x(k)+b*y(k))/d;
	    s1=(a*y(k)-b*x(k))/d;
    
	    q(1,k) = atan2(s1,c1);
    end

    
end

