function [ M,F ] = Apply_BC_Diamond_obstacle( M,F,nx,ny,h)

    [listeinnenu, listerandu, listeinnenv,listerandv, listeinnenp, listerandp] = Diamond_obst(nx,ny,h);
    
    ku = [listeinnenu, listerandu];
    I = speye(size(M));
    M(ku,:) = I(ku,:);
    F(ku) = 0;
    
    kv = [(nx+1)*ny+listeinnenv, (nx+1)*ny+listerandv];
    I = speye(size(M));
    M(kv,:) = I(kv,:);
    F(kv) = 0;

    
    I = speye(size(M));
    nu = (nx+1)*ny;
    nv = nx*(ny+1);

    
    % taking apart the vector listerandp
    % draw it to understand
    
    %nochmals checken
    % for u
    listerand1u = listerandu(1);
    listerand2u = listerandu(2:2:2/h-1);
    listerand3u = listerandu(3:2:2/h);
    listerand4u = listerandu(2/h:2:2/h+2);
    listerand5u = listerandu(2/h+1:2:2/h+3);
    listerand6u = listerandu(2/h+4:2:4/h+1);
    listerand7u = listerandu(2/h+5:2:4/h+1);
    listerand8u = listerandu(4/h+2);
    
    % for v
    listerand1v = nu+listerandv(1:2);
    listerand2v = nu+listerandv(3:2:2/h-1);
    listerand3v = nu+listerandv(4:2:2/h);
    listerand4v = nu+listerandv(2/h+1);
    listerand5v = nu+listerandv(2/h+2);
    listerand6v = nu+listerandv(2/h+3:2:4/h);
    listerand7v = nu+listerandv(2/h+4:2:4/h+1);
    listerand8v = nu+listerandv(4/h+1:4/h+2);

  k = [listerand1u,listerand2u,listerand3u,listerand4u,listerand5u ...
      listerand6u,listerand7u,listerand8u,listerand1v,listerand2v ...
      listerand3v,listerand4v,listerand5v,listerand6v,listerand7v ...
      listerand8v,listerandp+nu+nv,listeinnenp+nu+nv];
 
    %specify I
        %with u
    I(listerand1u,listerand1u) = 5;
    I(listerand1u,listerand1u+1) = -1;
    I(listerand1u,listerand1u-1) = -1;
    I(listerand1u,listerand1u-(nx+1)) = -1;
    for i = listerand2u
        I(i,i) = 6;
        I(i,i-1) = -1;
        I(i,i-(nx+1)) = -1;
    end
    for i = listerand3u
        I(i,i) = 6;
        I(i,i+1) = -1;
        I(i,i-(nx+1)) = -1;
    end
    for i = listerand4u
        I(i,i) = 5;
        I(i,i-1) = -1;
        I(i,i-(nx+1)) = -1;
        I(i,i+(nx+1)) = -1;
    end
    for i = listerand5u
        I(i,i) = 5;
        I(i,i+1) = -1;
        I(i,i-(nx+1)) = -1;
        I(i,i+(nx+1)) = -1;
    end
    for i = listerand6u
        I(i,i) = 6;
        I(i,i-1) = -1;
        I(i,i+(nx+1)) = -1;
    end
    for i = listerand7u
        I(i,i) = 6;
        I(i,i+1) = -1;
        I(i,i+(nx+1)) = -1;
    end
    I(listerand8u,listerand8u) = 5;
    I(listerand8u,listerand8u+1) = -1;
    I(listerand8u,listerand8u-1) = -1;
    I(listerand8u,listerand8u-(nx+1)) = -1;
        %with v
    for i = listerand1v
        I(i,i) = 5;
        I(i,i-1) = -1;
        I(i,i+1) = -1;
        I(i,i-(nx+1)) = -1;
    end
    for i = listerand2v
        I(i,i) = 6;
        I(i,i-1) = -1;
        I(i,i-(nx+1)) = -1;
    end
    for i = listerand3v
        I(i,i) = 6;
        I(i,i+1) = -1;
        I(i,i-(nx+1)) = -1;
    end
    I(listerand4v,listerand4v) = 5;
    I(listerand4v,listerand4v+(nx+1)) = -1;
    I(listerand4v,listerand4v-1) = -1;
    I(listerand4v,listerand4v-(nx+1)) = -1;
    I(listerand5v,listerand5v) = 5;
    I(listerand5v,listerand5v+(nx+1)) = -1;
    I(listerand5v,listerand5v+1) = -1;
    I(listerand5v,listerand5v-(nx+1)) = -1;    
    for i = listerand6v
        I(i,i) = 6;
        I(i,i-1) = -1;
        I(i,i+(nx+1)) = -1;
    end
    for i = listerand7v
        I(i,i) = 6;
        I(i,i+1) = -1;
        I(i,i+(nx+1)) = -1;
    end
    for i = listerand8v
        I(i,i) = 5;
        I(i,i+1) = -1;
        I(i,i-1) = -1;
        I(i,i+(nx+1)) = -1;
    end
        
    
   M(k,:) = I(k,:);

   F(k) = 0;

    
    
    
    
end

