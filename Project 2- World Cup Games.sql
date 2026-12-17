create database worldcup;
use worldcup;

create table teams (
    team_id int primary key auto_increment,
    name varchar(50) unique not null
);

create table games (
    Game_id int primary key auto_increment,
    Year int not null,
    Round varchar(50),
    winner_id int references teams(team_id),
    opponent_id int references teams(team_id),
    winner_goals int not null,
    opponent_goals int not null
);

insert into teams (name) values
('Germany'),
('Argentina'),
('Brazil'),
('France'),
('Croatia');

insert into games
(year, round, winner_id, opponent_id, winner_goals, opponent_goals)
values
(2014, 'Final', 1, 2, 1, 0),
(2014, 'Semi-Final', 3, 4, 1, 7),
(2018, 'Final', 4, 5, 4, 2),
(2022, 'Final', 2, 4, 3, 3);

-- Q1. Display all teams.
select * from teams;

-- Q2. Display all games with team names.
select g.year,g.round,t1.name as winner, t2.name as opponent, g.winner_goals, g.opponent_goals from games g
inner join teams t1 on g.winner_id = t1.team_id
inner join teams t2 on g.opponent_id = t2.team_id;

-- Q3. Calculate total goals scored.
select (winner_goals+opponent_goals) as Total_scored from games;

-- Q4. Calculate average goals per game.
select avg(winner_goals+opponent_goals) as Total_avg_score from games;

-- Q5. Find the highest-scoring match.
select (winner_goals+opponent_goals) as Total_scored from games
order by Total_scored desc;

-- 

