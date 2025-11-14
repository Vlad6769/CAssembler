function [Adj] = get_adjacency_matrix (Labyrinth)
	[m, n]=size(Labyrinth);
    Adj = sparse(m*n+2, m*n+2); % ca sa nu ocupe prea multa memorie

% sursa bitget - "https://octave.sourceforge.io/octave/function/bitget.html"

% bit = 1 => blocat
% bit = 0 => nu e blocat
% LOSE se afla in V sau E
% WIN se afla in N sau S

    for i = 1:m
        for j = 1:n
            poz = (i-1)*n+j; % calculam pozitia in matrice cu aceasta formula
            if (bitget(Labyrinth(i,j),1)==0)
            % verific bit-ul 1 al numarului resp si verific
                % daca are drum spre V (cel nesemnificativ)
                if (j==1)
                    Adj(poz,m*n+2) = 1; % pun 1 pe LOSE daca sunt pe prima
                                        % coloana si in V nu e blocat
                else
                    Adj(poz,poz-1) = 1;
                end
            end
            if (bitget(Labyrinth(i,j),2)==0)
            % verific bitul 2 al numarului resp si verific
                % daca are drum spre E
                if (j==n)
                    Adj(poz,m*n+2) = 1; % pun 1 pe LOSE daca sunt pe ultima
                                        % coloana si in E nu e blocat
                else
                    Adj(poz,poz+1) = 1;
                end
            end
            if (bitget(Labyrinth(i,j),3)==0)
            % verific bitul 3 al numarului resp si verific
                % daca are drum spre S
                if (i==m)
                    Adj(poz,m*n+1) = 1; % pun 1 pe WIN daca sunt pe ultima linie
                                        % si in S nu e blocat
                else
                    Adj(poz,poz+n) = 1;
                end
            end
            if (bitget(Labyrinth(i,j),4)==0)
            % verific bitul 4 al numarului resp si verific
                % daca are drum spre N
                if (i==1)
                    Adj(poz,m*n+1) = 1; % pun 1 pe WIN daca sunt pe prima linie
                                        % si in N nu e blocat
                else
                    Adj(poz,poz-n) = 1;
                end
            end
        end
    end
    Adj(m*n+1,m*n+1) = 1; % setam poz liniei si coloanei WIN 1
    Adj(m*n+2,m*n+2) = 1; % setam poz liniei si coloanei LOSE 1
end
