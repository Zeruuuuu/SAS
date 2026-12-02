data ATP;
infile datalines dsd truncover;
length best_of 8 tourney_id $ 12 tourney_name $ 30 match_num 8 round $ 8 score $ 40 surface $ 8
       winner_name $ 40 winner_hand $ 1 winner_ioc $ 3 winner_age 8 winner_ht 8
       loser_name $ 40 loser_age 8 loser_ht 8;
input best_of tourney_id tourney_name match_num round score surface winner_name winner_hand winner_ioc
      winner_age winner_ht loser_name loser_age loser_ht;
datalines;
5,1968-580,Australian Chps.,50,R16,4-6 4-6 6-3 6-4 6-4,Grass,Manuel Orantes,L,ESP,18.9486652977,178,Neale Fraser,34.2943189596,
5,1968-580,Australian Chps.,24,R64,6-4 6-1 6-2,Grass,Dick Crealy,R,AUS,23.3347022587,,O Worley,,
5,1968-580,Australian Chps.,58,QF,10-8 3-6 6-2 6-3,Grass,Juan Gisbert,R,ESP,25.7905544148,,Dick Crealy,23.3347022587,
5,1968-580,Australian Chps.,32,R32,4-6 6-8 6-3 7-5 1-0 RET,Grass,Ross Case,R,AUS,16.2162902122,,John Brown,27.5208761123,
5,1968-580,Australian Chps.,55,QF,16-14 6-3 6-3,Grass,Bill Bowrey,R,AUS,24.068446269699997,,Mike Belkin,22.5571526352,
5,1968-580,Australian Chps.,52,R16,17-15 3-6 6-1 6-4,Grass,Phil Dent,R,AUS,17.927446954100002,183,John Fraser,,
5,1968-580,Australian Chps.,61,F,7-5 2-6 9-7 6-4,Grass,Bill Bowrey,R,AUS,24.068446269699997,,Juan Gisbert,25.7905544148,
5,1968-580,Australian Chps.,4,R64,6-4 6-2 6-1,Grass,Allan Stone,R,AUS,22.264202600999997,,Robert Layton,,
5,1968-580,Australian Chps.,53,R16,9-7 6-4 5-7 6-1,Grass,Dick Crealy,R,AUS,23.3347022587,,Terry Addison,22.0205338809,180
5,1968-580,Australian Chps.,32,R32,4-6 6-8 6-3 7-5 1-0 RET,Grass,Ross Case,R,AUS,16.2162902122,,John Brown,27.5208761123,
3,1998-327,Toulouse,14,R32,6-2 6-2,Hard,Roger Federer,R,SUI,17.14,185,Guillaume Raoux,28.62,180
3,1998-327,Toulouse,23,R16,6-1 7-6(5),Hard,Roger Federer,R,SUI,17.14,185,Richard Fromberg,28.42,196
3,1999-496,Marseille,1,R32,7-6(1) 3-6 6-3,Hard,Roger Federer,R,SUI,17.48,185,Carlos Moya,22.43,190
5,2007-540,Wimbledon,86,R64,6-7(4) 6-1 7-6(4) 7-6(4),Grass,Guillermo Canas,R,ARG,29.58,185,Max Mirnyi,29.97,196
5,1972-540,Wimbledon,109,R32,8-6 6-1 6-4,Grass,Francois Jauffret,R,FRA,30.38,180,Erik Van Dillen,21.34,183
5,1980-580,Australian Open,55,R16,7-5 6-2 6-4,Grass,Peter Mcnamara,R,AUS,25.48,185,Brian Gottfried,28.91,183
5,1978-D007,Davis Cup EUR QF: GBR vs AUT,1,RR,7-5 6-2 2-6 9-7,Grass,John Lloyd,R,GBR,23.8,178,Peter Feigl,26.54,183
5,1990-540,Wimbledon,88,R64,6-1 3-6 6-4 6-1,Grass,Derrick Rostagno,R,USA,24.67,185,Jeremy Bates,28.02,180
5,1996-540,Wimbledon,68,R64,6-1 6-4 6-2,Grass,Cedric Pioline,R,FRA,27.03,188,Mark Petchey,25.9,183
5,1984-580,Australian Open,246,R64,7-6 3-6 6-2 6-2,Grass,John Frawley,R,AUS,19.4,173,Matt Anger,21.44,188
5,1991-540,Wimbledon,22,R128,6-3 6-3 6-1,Grass,Kevin Curren,R,USA,33.31,185,Fernando Roese,25.83,190
5,2001-540,Wimbledon,20,R128,6-3 3-6 6-3 6-7(5) 7-5,Grass,Davide Sanguinetti,R,ITA,28.83,188,Albert Portas,27.61,188
5,1977-580,Australian Open,43,R32,7-6 7-6 6-3,Grass,Marty Riessen,R,USA,35.08,185,Erik Van Dillen,25.86,183
5,2014-580,Australian Open,77,R64,7-6(6) 6-4 6-4,Hard,Jo Wilfried Tsonga,R,FRA,28.74,188,Thomaz Bellucci,26.04,188
5,1996-580,Australian Open,93,R64,6-2 7-5 3-6 7-6(5),Hard,Todd Martin,R,USA,25.52,198,Richey Reneberg,30.28,180
5,1979-560,US Open,232,R128,6-1 6-2 7-6,Hard,Guillermo Vilas,L,ARG,27.03,180,Onny Parun,32.37,188
5,1994-D022,Davis Cup WG R1: ISR vs CZE,4,RR,6-4 3-6 6-7(4) 6-1 6-1,Hard,Petr Korda,L,CZE,26.17,190,Amos Mansdorf,28.43,175
;
run;

proc contents data = ATP varnum;   /* 1b */
run;

proc print data = ATP (obs = 10); /* 3a 3c */
var round score surface match_num winner_name; /* 3b */
where winner_name like "%Federer"; /* 3d */
format round $4. match_num 3.; /* 3e */
run;

data ATP_new;
set ATP; /* 5a */
length older_better $ 3; /* 5e */
keep loser_name loser_age match_num winner_age winner_name winner_ht 
loser_ht score set_num older_better; /* 5c */
where best_of = 5 & surface = "Grass" & winner_age is not null 
& loser_age is not null & winner_ht is not null & loser_ht is not null; /* 5b */
format winner_age loser_age 2.; /* 5d */
if countw(score," ") >= 3 then set_num = countw(score," "); /* 5f */
if winner_age > loser_age then older_better = "Yes";
else older_better = "No";
if set_num in (3,4,5);
run;

proc print data = ATP_new (obs = 5); run;


data ATP_1;
set ATP;
length local_winner $ 5;
length Right_hand $ 5;
if winner_hand = 'R' then Right_hand = 'True'; /* 6a */
else Right_hand = 'False';
if tourney_name = 'Australian Chps.' & winner_ioc = 'AUS' then local_winner = 'True';/* 6b */
else if tourney_name = 'Australian Chps.'& winner_ioc ne 'AUS' then local_winner = 'False';
if winner_age < 25 then do; /* 6c */
winner_group = 'young age';
winner_future = 'bright';
end;


proc print data = ATP_1 (obs = 10);
var winner_group winner_future local_winner Right_hand;
where tourney_name = 'Australian Chps.' & winner_age < 25;
run;



%let A = ATP information; /* 7d */
%let B = player and set information; /* 7d */
title "&A";/* 7a */
title2 "&B";/* 7b */
footnote "ATP players with age and set number";/* 7c */
proc print data = ATP_new (obs =10) label; /* 7e */
var set_num older_better;
label set_num = "Number of sets player win the game" older_better = "Older player win the game";
run;
title; /* 7f */
footnote; /* 7f */

proc freq data = ATP_new order = freq; /* 8a */
tables winner_age;
run;
proc freq data = ATP_new order = freq; /* 8b */
tables winner_age*set_num / nocol norow nopercent;
format winner_age 2.;
run;

proc sql;
create table ATP_sql as /* 12a */
select loser_name, winner_name, score, older_better, set_num
from ATP_new 
where older_better = "Yes" /* 12b */
order by set_num, winner_name desc; /* 12c */
quit; 

proc print data = ATP_sql (obs = 10); run;

proc sort data = ATP out = ATP1; /* 15d */
by tourney_id;
run;

data ATP_sum; 
set ATP1;
by tourney_id;
keep matches accumulated_matches ;
retain matches; /* 15a */
if first.tourney_id = 1 then do; /* 15c */
matches = 0;
accumulated_matches = 0;
end;
matches = matches+1; 
accumulated_matches+matches; /* 15b */
run;
proc print data = ATP_sum (obs = 10); run;

data ATP_mod;
set ATP_new;
Lastname = scan(winner_name,-1); /* 18c */
First_set = substr(score,1,3); /* 18a */
winner_name = propcase(winner_name); /* 18d */
loser_name = lowcase(loser_name); /* 18e */
Namelength = length(winner_name); /* 18b */
if older_better = 'Yes' then Age_name = cats(winner_name, ',', 
round(winner_age,1),',', 'older wins'); /* 18f */
else Age_name = cats(winner_name, ',', round(winner_age,1),
',', 'younger wins');
run;

proc print data = ATP_mod(obs = 10); run;

data ATP;
set ATP;
if countw(score," ") >= 3 then set_num = countw(score," ");
run;

libname pg2 base '.';
proc format library = pg2.hwformats; /* 22c */
value game 3 = 'Quick Game'  /* 22b */
	  	   4 = 'Median Game'
	  	   5 = 'Long Game';
value $field "Grass", "Hard" = "Fast"  /* 22a */
	   		 "Carpet", "Clay" = "Slow";
run;

options fmtsearch = (pg2.hwformats);
proc freq data = ATP;  /* 22d */
tables surface set_num;
format surface $field. set_num game.;
run;




