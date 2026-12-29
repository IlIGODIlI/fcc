# freeCodeCamp relational database projects

My solutions to the five required projects of the [Relational Database certification](https://www.freecodecamp.org/learn/relational-database/). They follow the course's instructions, so this is coursework and not an original project.

| Project | Files |
|---|---|
| World Cup database | `worldcup.sql`, `insert_data.sh`, `queries.sh` |
| Salon appointment scheduler | `salon.sql`, `salon.sh` |
| Periodic table database | `periodic_table.sql`, `element.sh` |
| Number guessing game | `number_guess.sql`, `number_guess.sh` |

The first project, a celestial bodies database, is not in this repository.

## Run one

You need PostgreSQL and a role named `freecodecamp`. Each `.sql` file is a dump that **drops and recreates** its database:

```bash
psql -U postgres < periodic_table.sql
bash element.sh He
```

`insert_data.sh` also needs the course's `games.csv`, which isn't included.
