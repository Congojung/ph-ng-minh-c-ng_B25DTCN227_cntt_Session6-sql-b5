-- loi
-- where room_id not in (select room_id from bookings)
-- neu trong bookings co 1 gia tri null
-- thi so sanh se tro thanh unknown
-- dan den khong tra ve dong nao
-- dung cach 1 sua subquery
select room_id, room_name
from rooms
where room_id not in (
    select room_id 
    from bookings
    where room_id is not null
);
-- dung cach 2 
select r.room_id, r.room_name
from rooms r
left join bookings b
on r.room_id = b.room_id
where b.room_id is null;
