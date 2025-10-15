select * from states;
select * from partywise_results;
select * from statewise_results;
select * from constituencywise_details;
select * from constituencywise_results;

SET GLOBAL local_infile = 1;
LOAD DATA LOCAL INFILE 'D:\\data analytic\\election 2024\\states.csv'
INTO TABLE states
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'D:\\data analytic\\election 2024\\partywise_results.csv'
INTO TABLE partywise_results
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'D:\\data analytic\\election 2024\\statewise_results.csv'
INTO TABLE statewise_results
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'D:\\data analytic\\election 2024\\constituencywise_details.csv'
INTO TABLE constituencywise_details
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SET FOREIGN_KEY_CHECKS = 0;

LOAD DATA LOCAL INFILE 'D:\\data analytic\\election 2024\\constituencywise_results.csv'
INTO TABLE constituencywise_results
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES