									--ANALYSIS 1	
select top 5 c.name, count(t.title) as no_of_titles
from credits as c
join titles as t
on c.id=t.id
where c.role='ACTOR'
group by c.name
order by no_of_titles desc

--2 List titles and the number of people credited in each.
select t.title, count(c.name) as no_of_people
from titles as t
left join credits as c
on t.id=c.id
group by t.title
order by no_of_people desc

--3 Find all titles with both an IMDb score above 7 and a TMDB score above 7.
select *
from titles
where imdb_score>7 and tmdb_score>7

--5 Show the average runtime by title type.
select type, avg(runtime) as avg_runtime
from titles
group by type

--6 List titles where the word “love” appears in the title.
select title
from titles
where title like '%love%'

--7 Find top 5 directors by number of titles directed.
select top 5 c.name, count(t.title) as no_of_titles
from credits as c
join titles as t
on c.id=t.id
where c.role='DIRECTOR'
group by c.name
order by no_of_titles desc

--8 Show the most recent title each person acted in.
select c.name, t.title, max(t.release_year) as recent
from credits as c
join titles as t
on c.id=t.id
where c.role='ACTOR'
group by c.name, t.title

										-- Analysis-2
--1 List the top 5 actors who played in the most titles.
select top 5 c.name, count(t.title) as no_of_titles
from credits as c
join titles as t
on c.id=t.id
where c.role='ACTOR'
group by c.name
order by no_of_titles desc

--2 List titles and the number of people credited in each.
select t.title, count(c.name) as no_of_people
from titles as t
left join credits as c
on t.id=c.id
group by t.title
order by no_of_people desc

--3 Find all titles with both an IMDb score above 7 and a TMDB score above 7.
select *
from titles
where imdb_score>7 and tmdb_score>7

--5 Show the average runtime by title type.
select type, avg(runtime) as avg_runtime
from titles
group by type

--6 List titles where the word “love” appears in the title.
select title
from titles
where title like '%love%'

--7 Find top 5 directors by number of titles directed.
select top 5 c.name, count(t.title) as no_of_titles
from credits as c
join titles as t
on c.id=t.id
where c.role='DIRECTOR'
group by c.name
order by no_of_titles desc

--8 Show the most recent title each person acted in.
select c.name, t.title, max(t.release_year) as recent
from credits as c
join titles as t
on c.id=t.id
where c.role='ACTOR'
group by c.name, t.title


										--ANALYSIS 3
--1 Find titles with IMDb scores higher than the average IMDb score of all titles.
select *
from titles
where imdb_score > (
	select avg(imdb_score)
	from titles
	)

--2 List the top 5 most common roles from the credits table using a CTE.
with counts as (
select role, count(id) as role_count
from credits
group by role
)
select top 1 *
from counts
order by role_count desc

--3 Find the top 3 longest movies by runtime using a subquery.
select title, runtime
from  (  
	select top 3 *
	from titles
	where type = 'movie'
	order by runtime desc
	) as Top_3

--4 Show titles and their IMDb score ranks (1 = highest) using a CTE.
with ranking as (
	select title, rank() over (order by imdb_score desc) as imdb_rank
	from titles
	)
select top 5 title, imdb_rank
from ranking

--5 List all people who acted in titles released in 2020.
select *
from credits
where role = 'actor' and id in (
	select id 
	from titles
	where release_year = 2020
	)

--6 Get average IMDb score per type and show only types with average score > 7 using a CTE.
with types_avg as (
	select type, avg(imdb_score) as avg_imdb_score
	from titles
	group by type
	having avg(imdb_score) > 6
	)
select type, avg_imdb_score
from types_avg

--7 Find titles that have more than 3 people credited.
select title
from titles
where id in (
	select id
	from credits
	group by id
	having count(person_id)>3
	)

select t.id, t.title, count(c.person_id) as person_count
from titles t
left join credits c on t.id = c.id
group by t.id, t.title
having count(c.person_id) > 3

--8 List each actor and the number of unique titles they appeared in using CTE.
with actor_titles as (
    select name, id
    from credits
    where role = 'ACTOR'
	)
select name, count(distinct id) as unique_titles
from actor_titles
group by name
order by unique_titles desc



