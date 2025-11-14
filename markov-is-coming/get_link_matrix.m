function [Link] = get_link_matrix (Labyrinth)
	% Labyrinth -> the matrix of all encodings
  
  % Link -> the link matrix associated to the given labyrinth
  
  % TODO: get_link_matrix implementation

  % sursa bitget - "https://octave.sourceforge.io/octave/function/bitget.html"
  
  [m, n]=size(Labyrinth);
    Link = sparse(m*n+2, m*n+2);

    for i = 1:m
        for j = 1:n
          cnt=0;
            poz = (i-1)*n+j; % calculam pozitia in matrice
            if (bitget(Labyrinth(i,j),1)==0)
            % verific in V daca nu e blocat si pun 1
                if (j==1) % daca e prima coloana pun 1 pe LOSE
                    Link(poz,m*n+2) = 1;
                    cnt+=1;
                else
                    Link(poz,poz-1) = 1;
                    cnt+=1;
                end
                % numar cate cai sunt
            end
            if (bitget(Labyrinth(i,j),2)==0)
            % verific daca in E nu e blocat si pun 1
                if (j==n) % daca e ultima coloana pun 1 pe LOSE
                    Link(poz,m*n+2) = 1;
                    cnt+=1;
                else
                    Link(poz,poz+1) = 1;
                    cnt+=1;
                end
                % numar cate cai sunt
            end
            if (bitget(Labyrinth(i,j),3)==0)
            % verific daca in S nu e blocat si pun 1
                if (i==m) % daca e ultima linie pun 1 pe WIN
                    Link(poz,m*n+1) = 1;
                    cnt+=1;
                else
                    Link(poz,poz+n) = 1;
                    cnt+=1;
                end
                % numar cate cai sunt
            end
            if (bitget(Labyrinth(i,j),4)==0)
            % verific daca in N nu e blocat si pun 1
                if (i==1) % daca e prima linie pun 1 pe WIN
                    Link(poz,m*n+1) = 1;
                    cnt+=1;
                else
                    Link(poz,poz-n) = 1;
                    cnt+=1;
                end
                % numar cate cai sunt
            end
          for k=1:m*n+2
          % setez sansa pt fiecare poz de pe fiecare rand sa ajunga la WIN
          % (probabilitatile de tranzitie)
            if(Link(poz,k)==1)
              Link(poz,k)=1/cnt;
            end
          end
        end
      end
    Link(m*n+1,m*n+1) = 1;
    Link(m*n+2,m*n+2) = 1;
end
