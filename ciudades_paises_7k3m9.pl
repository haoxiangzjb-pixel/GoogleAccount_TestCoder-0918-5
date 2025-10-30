% Hechos sobre ciudades y países

pais(espana, madrid).
pais(francia, paris).
pais(italia, roma).
pais(alemania, berlín).
pais(reino_unido, londres).
pais(portugal, lisboa).
pais(suecia, estocolmo).

ciudad(madrid, espana, 3200000).
ciudad(paris, francia, 2200000).
ciudad(roma, italia, 2800000).
ciudad(berlín, alemania, 3700000).
ciudad(londres, reino_unido, 9000000).
ciudad(lisboa, portugal, 500000).
ciudad(estocolmo, suecia, 900000).

% Otros hechos relacionados
capital(X, Y) :- pais(Y, X).
poblacion_mayor_1m(Ciudad, Pais) :- ciudad(Ciudad, Pais, Poblacion), Poblacion > 1000000.