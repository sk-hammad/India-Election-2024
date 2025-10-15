create database indai_election_24;
use indai_election_24;

create table states
(
		state_id varchar(100) primary key,
        state varchar(100)
);

create table partywise_results
(
	party varchar(100),
    won int,
    party_id int primary key
);

create table statewise_results
(
	constiuency varchar(100),
    const_no int,
    parliament_constiuency varchar(100) primary key,
    leadind_candidate varchar(100),
    trailing_candidate varchar(100) null,
    margin bigint,
    status varchar(100),
    state_id varchar(100),
    state varchar(100),
    foreign key (state_id) references states(state_id)
);

create table constituencywise_details 
(
	s_n int,
    candidate varchar(100),
    party varchar(100),
    EVM_votes  bigint,
    Postal_votes bigint,
    total_votes bigint,
    per_of_votes decimal(5,2),
    constituency_id varchar(100) primary key
);

create table constituencywise_results
(
	s_no int,
	parliament_constituency varchar(100),
	constituency_name varchar(100),
	winning_candidate varchar(100),
	total_votes bigint,
	margin bigint,
	constituency_id varchar(100),
	party_id int,
	foreign key (parliament_constituency) references statewise_results(parliament_constiuency),
    foreign key (constituency_id) references constituencywise_details(constituency_id),
    foreign key (party_id) references partywise_results(party_id)
);