use indai_election_24;

select * from constituencywise_results;

select s.state,count(*) as total_seats  from constituencywise_results cr
join statewise_results sr on sr.parliament_constiuency = cr.parliament_constituency
join states s on s.state_id = sr.state_id
group by 1
order by 2 desc;

select sum(won) as total_seast_by_NDA from partywise_results
where party in ('Bharatiya Janata Party - BJP', 
                'Telugu Desam - TDP', 
				'Janata Dal  (United) - JD(U)',
                'Shiv Sena - SHS', 
                'AJSU Party - AJSUP', 
                'Apna Dal (Soneylal) - ADAL', 
                'Asom Gana Parishad - AGP',
                'Hindustani Awam Morcha (Secular) - HAMS', 
                'Janasena Party - JnP', 
				'Janata Dal  (Secular) - JD(S)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV', 
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD', 
                'Sikkim Krantikari Morcha - SKM'
);

-- Seats Won by NDA Allianz Parties
select party, won from partywise_results
where party in (
		'Bharatiya Janata Party - BJP', 
                'Telugu Desam - TDP', 
				'Janata Dal  (United) - JD(U)',
                'Shiv Sena - SHS', 
                'AJSU Party - AJSUP', 
                'Apna Dal (Soneylal) - ADAL', 
                'Asom Gana Parishad - AGP',
                'Hindustani Awam Morcha (Secular) - HAMS', 
                'Janasena Party - JnP', 
				'Janata Dal  (Secular) - JD(S)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV', 
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD', 
                'Sikkim Krantikari Morcha - SKM'
)
order by 2 desc;

-- Total Seats Won by I.N.D.I.A. Allianz
select sum(won) as total_seats from partywise_results
where party in (
				'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
);

-- Seats Won by I.N.D.I.A. Allianz Parties
select party, won from partywise_results
where party in (
		'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
)
order by 2 desc;

-- Add new column field in table partywise_results to get the Party Allianz as NDA, I.N.D.I.A and OTHER
alter table partywise_results
add column party_alliances varchar(100);

select * from partywise_results;
SET SQL_SAFE_UPDATES = 0;

update partywise_results
set party_alliances = 'NDA'
where party in (
				'Bharatiya Janata Party - BJP', 
                'Telugu Desam - TDP', 
				'Janata Dal  (United) - JD(U)',
                'Shiv Sena - SHS', 
                'AJSU Party - AJSUP', 
                'Apna Dal (Soneylal) - ADAL', 
                'Asom Gana Parishad - AGP',
                'Hindustani Awam Morcha (Secular) - HAMS', 
                'Janasena Party - JnP', 
				'Janata Dal  (Secular) - JD(S)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV', 
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD', 
                'Sikkim Krantikari Morcha - SKM'
);

update partywise_results
set party_alliances = 'INDIA'
where party in (
			'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
);

SET SQL_SAFE_UPDATES = 1;

-- Which party alliance (NDA, I.N.D.I.A, or OTHER) won the most seats across all states?
select * from partywise_results pr
join constituencywise_results cr on cr.party_id = pr.party_id;

select pr.party_alliances, count(cr.constituency_id) as total_seats from partywise_results pr
join constituencywise_results cr on cr.party_id = pr.party_id
group by 1
order by 2 desc;

-- Winning candidate's name, their party name, total votes, and the margin of victory for a specific state and constituency?
select * from constituencywise_results;
SELECT 
	s.state,
	cr.winning_candidate,
    sr.parliament_constituency,
    pr.party, 
    pr.party_alliances,
    cr.total_votes, 
    cr.margin 
FROM constituencywise_results cr
JOIN partywise_results pr ON pr.party_id = cr.party_id
JOIN statewise_results sr ON sr.parliament_constituency = cr.parliament_constituency
JOIN states s ON s.state_id = sr.state_id
where s.state like '%Bihar%' and cr.constituency_name like '%Samastipur%';

-- What is the distribution of EVM votes versus postal votes for candidates in a specific constituency?
select *  from constituencywise_details;
select cd.candidate, 
	cd.party, 
    cd.EVM_votes,
    cd.Postal_votes,
    cd.total_votes,
    cr.constituency_name
from constituencywise_details cd
join constituencywise_results cr on cr.constituency_id = cd.constituency_id
where cr.constituency_name like '%Patna%';

-- Which parties won the most seats in s State, and how many seats did each party win?
select pr.party, 
		count(cr.constituency_id) as seats_won
from constituencywise_results cr
join partywise_results pr on pr.party_id = cr.party_id
join statewise_results sr on sr.parliament_constituency = cr.parliament_constituency
join states s on s.state_id = sr.state_id
where s.state like '%Uttar Pradesh%'
group by 1
order by 2 desc;

-- What is the total number of seats won by each party alliance (NDA, I.N.D.I.A, and OTHER) in each state for the India Elections 2024
select * from constituencywise_results;
select s.state,
		sum(case when pr.party_alliances = 'NDA' then 1 else 0 end) as NDA_seats_won,
        sum(case when pr.party_alliances = 'INDIA' then 1 else 0 end) as INDIA_seats_won,
        sum(case when pr.party_alliances = 'OTHER' then 1 else 0 end) as OTHER_seats_won
from constituencywise_results cr
join partywise_results pr on pr.party_id = cr.party_id
join statewise_results sr on sr.parliament_constituency = cr.parliament_constituency
join states s on s.state_id = sr.state_id
group by 1
order by 1;

-- Which candidate received the highest number of EVM votes in each constituency (Top 10)?
select * from constituencywise_results;
select * from constituencywise_details;
select cr.constituency_name,
		cd.candidate,
		cd.constituency_id,
		cd.EVM_votes -- Cleaned up the non-standard whitespace here
from constituencywise_details cd
join constituencywise_results cr on cr.constituency_id = cd.constituency_id
order by 4 desc limit 10;

-- For the state of Maharashtra, what are the total number of seats,
-- total number of candidates, total number of parties, total votes (including EVM and postal), and the breakdown of EVM and postal votes?
select * from constituencywise_results;
select count(distinct cr.constituency_id) as total_seats,
		count(distinct cd.candidate) as total_candidates,
        count(distinct pr.party) as total_parties,
        sum(cd.EVM_votes + cd.Postal_votes) as total_votes,
        sum(cd.EVM_votes) as total_evm_votes,
        sum(cd.Postal_votes) as total_postal_votes
from constituencywise_results cr
join constituencywise_details cd on cr.constituency_id = cd.constituency_id
join statewise_results sr on sr.parliament_constituency = cr.parliament_constituency
join states s on s.state_id = sr.state_id
join partywise_results pr on pr.party_id = cr.party_id
where s.state like '%Bihar';

SELECT 
    COUNT(DISTINCT cr.constituency_id) AS total_seats,
    COUNT(DISTINCT cd.candidate) AS total_candidates,
    COUNT(DISTINCT pr.party) AS total_parties,
    SUM(cd.EVM_votes + cd.Postal_votes) AS total_votes,
    SUM(cd.EVM_votes) AS total_evm_votes,
    SUM(cd.Postal_votes) AS total_postal_votes
FROM constituencywise_results cr
JOIN constituencywise_details cd 
    ON TRIM(cr.constituency_id) = TRIM(cd.constituency_id)
JOIN statewise_results sr 
    ON TRIM(sr.parliament_constituency) = TRIM(cr.parliament_constituency)
JOIN states s 
    ON TRIM(s.state_id) = TRIM(sr.state_id)
JOIN partywise_results pr 
    ON pr.party_id = cr.party_id
WHERE s.state LIKE '%Bihar%';