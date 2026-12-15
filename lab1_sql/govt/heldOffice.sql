create table heldOffice(pid int references person, oid int references office, ystart int, yend int);

insert into heldOffice values(1, 1, 2017, 2027); -- Macron PR
insert into heldOffice values(2, 2, 2017, 2020); -- Philippe PM
insert into heldOffice values(3, 3, 2019, 2020); -- Borne transition écologique
insert into heldOffice values(3, 2, 2022, 2024); -- Borne PM
insert into heldOffice values(3, 5, 2024, 2025); -- Borne éducation
insert into heldOffice values(4, 4, 2022, 2025); -- Lecornu PM
insert into heldOffice values(5, 2, 2024, 2024); -- Attal PM
insert into heldOffice values(5, 5, 2024, 2024); -- Attal éducation
insert into heldOffice values(6, 5, 2014, 2014); -- Hamon éducation
insert into heldOffice values(7, 1, 2012, 2016); -- Hollande PR
insert into heldOffice values(8, 3, 2017, 2018); -- Hulot écologie
insert into heldOffice values(9, 1, 2007, 2012); -- Sarkozy PR

