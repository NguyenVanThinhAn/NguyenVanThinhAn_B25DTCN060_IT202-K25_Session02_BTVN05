DROP DATABASE payment_managent;
CREATE DATABASE payment_managent;

USE payment_managent;

CREATE TABLE users(
	id int primary key,
    wallet decimal default 0 check(wallet >= 0)
);

CREATE TABLE payment_history(
	id int primary key,
    fluctuations_type varchar(255) not null,
    value decimal default 0 check(wallet >= 0),
    payDate date default current_timestamp(),
    status bool default false
);

CREATE TABLE users_payment_bridge(
	id int primary key,
    userID int,
    paymentID int,
    foreign key(userID) references users(id),
    foreign key (paymentID) references payment_history(id)
);

-- Các kịch bản rủi ro:
-- wallet về âm tiền hoặc rỗng đã fix bằng default và check
-- fluctuations_type rỗng, đã fix bằng not null
-- value có thể không chính xác, dùng decimal và mặc định 0 nếu rỗng