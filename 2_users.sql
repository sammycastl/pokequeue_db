create login PokeQueueApp with PASSWORD = 'Password123@';
create user PokeQueueUser for login PokeQueueApp; 

GRANT select on SCHEMA :: pokequeue to PokeQueueUser;
GRANT insert on SCHEMA :: pokequeue to PokeQueueUser;
GRANT update on SCHEMA :: pokequeue to PokeQueueUser;
GRANT delete on SCHEMA :: pokequeue to PokeQueueUser;
GRANT execute on SCHEMA :: pokequeue to PokeQueueUser;