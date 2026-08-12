--Selecione todos os registros da tabela de artistas, ordenando pelo nome em ordem alfabética.
SELECT *
FROM Artist
ORDER BY Name ASC

--Liste todas as músicas com duração maior que 5 minutos.
SELECT *
FROM  Track
WHERE Milliseconds > 300000

--Selecione todas as músicas do gênero Rock.
SELECT *
FROM Track
WHERE GenreId = 1

--Liste os álbuns junto com o nome do artista correspondente.
SELECT al.Title, ar.Name
FROM Artist ar 
INNER JOIN Album al
ON ar.ArtistId = al.ArtistId

--Selecione todas as músicas que pertencem ao álbum “Let There Be Rock”.
SELECT a.Title as 'Titulo do Álbum', t.Name as 'Nome da música'
FROM Track t
INNER JOIN Album a
ON t.AlbumId = a.AlbumId
WHERE a.Title = 'Let There Be Rock'

--Liste os clientes que moram no Brasil.
SELECT *
FROM Customer
WHERE Country like 'Bra_il'

--Exiba o total de músicas por gênero, ordenando do maior para o menor.
SELECT g.Name, COUNT (*) as 'Musicas por genero'
FROM Track t
INNER JOIN Genre g 
ON t.GenreId = g.GenreId 
GROUP BY t.GenreId
ORDER BY COUNT(*) DESC

--Selecione todas as músicas que possuem a palavra “Love” no nome.
SELECT * 
FROM Track
Where Name like '%love%'