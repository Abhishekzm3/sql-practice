-- pre defined values status -- Native ENUM type

CREATE TYPE availability_status AS ENUM ('AVAILABLE', 'WAITING', 'NOT_AVAILABLE');

CREATE TABLE doctors (
    id     SERIAL PRIMARY KEY,
    name   VARCHAR(50) NOT NULL,
    status availability_status NOT NULL DEFAULT 'AVAILABLE'
);

insert into doctors(name, status)
values
('pankaj','WAITING'),
('raj','AVAILABLE'),
('kumar','NOT_AVAILABLE'),
('sham','AVAILABLE'),
('kapil','WAITING');

TRUNCATE TABLE doctors RESTART IDENTITY;
-- then run your INSERT one time


select * from doctors;