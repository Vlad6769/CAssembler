function [Labyrinth] = parse_labyrinth(file_path)
	  f = fopen(file_path, "r");

    m = fscanf(f,"%d",1); % citeste nr de linii
    n = fscanf(f,"%d",1); % citeste nr de coloane
    for i=1:m
        for j=1:n
            Labyrinth(i,j)=fscanf(f,"%d",1); % citesc elementele din fisier
        end
    end
    fclose(f);
end
