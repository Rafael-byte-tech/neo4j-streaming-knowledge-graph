// Criar Constraints
CREATE CONSTRAINT user_id_unique IF NOT EXISTS FOR (u:User) REQUIRE u.id IS UNIQUE;
CREATE CONSTRAINT movie_id_unique IF NOT EXISTS FOR (m:Movie) REQUIRE m.id IS UNIQUE;
CREATE CONSTRAINT series_id_unique IF NOT EXISTS FOR (s:Series) REQUIRE s.id IS UNIQUE;
CREATE CONSTRAINT genre_name_unique IF NOT EXISTS FOR (g:Genre) REQUIRE g.name IS UNIQUE;
CREATE CONSTRAINT actor_name_unique IF NOT EXISTS FOR (a:Actor) REQUIRE a.name IS UNIQUE;
CREATE CONSTRAINT director_name_unique IF NOT EXISTS FOR (d:Director) REQUIRE d.name IS UNIQUE;

// Criar Usuários
CREATE
(u1:User {id: 'U1', name: 'Ana Silva'}),
(u2:User {id: 'U2', name: 'Carlos Santos'}),
(u3:User {id: 'U3', name: 'Marina Oliveira'}),
(u4:User {id: 'U4', name: 'João Pereira'}),
(u5:User {id: 'U5', name: 'Fernanda Lima'}),
(u6:User {id: 'U6', name: 'Ricardo Alves'}),
(u7:User {id: 'U7', name: 'Juliana Costa'}),
(u8:User {id: 'U8', name: 'Pedro Rocha'}),
(u9:User {id: 'U9', name: 'Luciana Nunes'}),
(u10:User {id: 'U10', name: 'Roberto Ferreira'});

// Criar Gêneros
CREATE
(g1:Genre {name: 'Ação'}),
(g2:Genre {name: 'Comédia'}),
(g3:Genre {name: 'Drama'}),
(g4:Genre {name: 'Ficção Científica'}),
(g5:Genre {name: 'Terror'});

// Criar Filmes
CREATE
(m1:Movie {id: 'M1', title: 'Matrix Resurrections', year: 2021}),
(m2:Movie {id: 'M2', title: 'Missão Impossível 7', year: 2023}),
(m3:Movie {id: 'M3', title: 'O Poderoso Chefão', year: 1972}),
(m4:Movie {id: 'M4', title: 'Interestelar', year: 2014}),
(m5:Movie {id: 'M5', title: 'Corra!', year: 2017});

// Criar Séries
CREATE
(s1:Series {id: 'S1', title: 'Stranger Things', year: 2016}),
(s2:Series {id: 'S2', title: 'The Crown', year: 2016}),
(s3:Series {id: 'S3', title: 'Breaking Bad', year: 2008}),
(s4:Series {id: 'S4', title: 'Black Mirror', year: 2011}),
(s5:Series {id: 'S5', title: 'Friends', year: 1994});

// Criar Atores
CREATE
(a1:Actor {name: 'Keanu Reeves'}),
(a2:Actor {name: 'Tom Cruise'}),
(a3:Actor {name: 'Marlon Brando'}),
(a4:Actor {name: 'Matthew McConaughey'}),
(a5:Actor {name: 'Daniel Kaluuya'}),
(a6:Actor {name: 'Millie Bobby Brown'}),
(a7:Actor {name: 'Olivia Colman'}),
(a8:Actor {name: 'Bryan Cranston'}),
(a9:Actor {name: 'Jon Hamm'}),
(a10:Actor {name: 'Jennifer Aniston'});

// Criar Diretores
CREATE
(d1:Director {name: 'Lana Wachowski'}),
(d2:Director {name: 'Christopher McQuarrie'}),
(d3:Director {name: 'Francis Ford Coppola'}),
(d4:Director {name: 'Christopher Nolan'}),
(d5:Director {name: 'Jordan Peele'}),
(d6:Director {name: 'The Duffer Brothers'}),
(d7:Director {name: 'Peter Morgan'}),
(d8:Director {name: 'Vince Gilligan'}),
(d9:Director {name: 'Charlie Brooker'}),
(d10:Director {name: 'David Crane'});

// Relacionamentos - Gêneros
MATCH (m1:Movie {id: 'M1'}), (g4:Genre {name: 'Ficção Científica'}) CREATE (m1)-[:IN_GENRE]->(g4);
MATCH (m2:Movie {id: 'M2'}), (g1:Genre {name: 'Ação'}) CREATE (m2)-[:IN_GENRE]->(g1);
MATCH (m3:Movie {id: 'M3'}), (g3:Genre {name: 'Drama'}) CREATE (m3)-[:IN_GENRE]->(g3);
MATCH (m4:Movie {id: 'M4'}), (g4:Genre {name: 'Ficção Científica'}) CREATE (m4)-[:IN_GENRE]->(g4);
MATCH (m5:Movie {id: 'M5'}), (g5:Genre {name: 'Terror'}) CREATE (m5)-[:IN_GENRE]->(g5);

MATCH (s1:Series {id: 'S1'}), (g5:Genre {name: 'Terror'}) CREATE (s1)-[:IN_GENRE]->(g5);
MATCH (s2:Series {id: 'S2'}), (g3:Genre {name: 'Drama'}) CREATE (s2)-[:IN_GENRE]->(g3);
MATCH (s3:Series {id: 'S3'}), (g3:Genre {name: 'Drama'}) CREATE (s3)-[:IN_GENRE]->(g3);
MATCH (s4:Series {id: 'S4'}), (g4:Genre {name: 'Ficção Científica'}) CREATE (s4)-[:IN_GENRE]->(g4);
MATCH (s5:Series {id: 'S5'}), (g2:Genre {name: 'Comédia'}) CREATE (s5)-[:IN_GENRE]->(g2);

// Relacionamentos - Direção
MATCH (d1:Director {name: 'Lana Wachowski'}), (m1:Movie {id: 'M1'}) CREATE (d1)-[:DIRECTED]->(m1);
MATCH (d2:Director {name: 'Christopher McQuarrie'}), (m2:Movie {id: 'M2'}) CREATE (d2)-[:DIRECTED]->(m2);
MATCH (d3:Director {name: 'Francis Ford Coppola'}), (m3:Movie {id: 'M3'}) CREATE (d3)-[:DIRECTED]->(m3);
MATCH (d4:Director {name: 'Christopher Nolan'}), (m4:Movie {id: 'M4'}) CREATE (d4)-[:DIRECTED]->(m4);
MATCH (d5:Director {name: 'Jordan Peele'}), (m5:Movie {id: 'M5'}) CREATE (d5)-[:DIRECTED]->(m5);

MATCH (d6:Director {name: 'The Duffer Brothers'}), (s1:Series {id: 'S1'}) CREATE (d6)-[:DIRECTED]->(s1);
MATCH (d7:Director {name: 'Peter Morgan'}), (s2:Series {id: 'S2'}) CREATE (d7)-[:DIRECTED]->(s2);
MATCH (d8:Director {name: 'Vince Gilligan'}), (s3:Series {id: 'S3'}) CREATE (d8)-[:DIRECTED]->(s3);
MATCH (d9:Director {name: 'Charlie Brooker'}), (s4:Series {id: 'S4'}) CREATE (d9)-[:DIRECTED]->(s4);
MATCH (d10:Director {name: 'David Crane'}), (s5:Series {id: 'S5'}) CREATE (d10)-[:DIRECTED]->(s5);

// Relacionamentos - Atuação
MATCH (a1:Actor {name: 'Keanu Reeves'}), (m1:Movie {id: 'M1'}) CREATE (a1)-[:ACTED_IN]->(m1);
MATCH (a2:Actor {name: 'Tom Cruise'}), (m2:Movie {id: 'M2'}) CREATE (a2)-[:ACTED_IN]->(m2);
MATCH (a3:Actor {name: 'Marlon Brando'}), (m3:Movie {id: 'M3'}) CREATE (a3)-[:ACTED_IN]->(m3);
MATCH (a4:Actor {name: 'Matthew McConaughey'}), (m4:Movie {id: 'M4'}) CREATE (a4)-[:ACTED_IN]->(m4);
MATCH (a5:Actor {name: 'Daniel Kaluuya'}), (m5:Movie {id: 'M5'}) CREATE (a5)-[:ACTED_IN]->(m5);

MATCH (a6:Actor {name: 'Millie Bobby Brown'}), (s1:Series {id: 'S1'}) CREATE (a6)-[:ACTED_IN]->(s1);
MATCH (a7:Actor {name: 'Olivia Colman'}), (s2:Series {id: 'S2'}) CREATE (a7)-[:ACTED_IN]->(s2);
MATCH (a8:Actor {name: 'Bryan Cranston'}), (s3:Series {id: 'S3'}) CREATE (a8)-[:ACTED_IN]->(s3);
MATCH (a9:Actor {name: 'Jon Hamm'}), (s4:Series {id: 'S4'}) CREATE (a9)-[:ACTED_IN]->(s4);
MATCH (a10:Actor {name: 'Jennifer Aniston'}), (s5:Series {id: 'S5'}) CREATE (a10)-[:ACTED_IN]->(s5);

// Relacionamentos - Visualizações
MATCH (u1:User {id: 'U1'}), (m1:Movie {id: 'M1'}) CREATE (u1)-[:WATCHED {rating: 4.5}]->(m1);
MATCH (u2:User {id: 'U2'}), (s1:Series {id: 'S1'}) CREATE (u2)-[:WATCHED {rating: 5.0}]->(s1);
MATCH (u3:User {id: 'U3'}), (m2:Movie {id: 'M2'}) CREATE (u3)-[:WATCHED {rating: 4.0}]->(m2);
MATCH (u4:User {id: 'U4'}), (s2:Series {id: 'S2'}) CREATE (u4)-[:WATCHED {rating: 4.8}]->(s2);
MATCH (u5:User {id: 'U5'}), (m3:Movie {id: 'M3'}) CREATE (u5)-[:WATCHED {rating: 5.0}]->(m3);
MATCH (u6:User {id: 'U6'}), (s3:Series {id: 'S3'}) CREATE (u6)-[:WATCHED {rating: 4.7}]->(s3);
MATCH (u7:User {id: 'U7'}), (m4:Movie {id: 'M4'}) CREATE (u7)-[:WATCHED {rating: 4.9}]->(m4);
MATCH (u8:User {id: 'U8'}), (s4:Series {id: 'S4'}) CREATE (u8)-[:WATCHED {rating: 4.2}]->(s4);
MATCH (u9:User {id: 'U9'}), (m5:Movie {id: 'M5'}) CREATE (u9)-[:WATCHED {rating: 4.1}]->(m5);
MATCH (u10:User {id: 'U10'}), (s5:Series {id: 'S5'}) CREATE (u10)-[:WATCHED {rating: 4.6}]->(s5);