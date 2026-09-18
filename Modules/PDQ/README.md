A PDQ module which has the baseline for scripting information reads out of PDQ. 

Couple hightlights:
Connect-PDQ - Instead of connecting to production database, this just copies the .db and .wal files to a local directory, then truncates them. All other commands are directed to the local instance of the db.
Invoke-PDQQuery - Can be used to query the underlying sqlite db from pdq. 


This command shows you all the available tables in pdq that you could query. - ipdq is the alias you can use to send queries and explore tables.
ipdq "SELECT name FROM sqlite_master WHERE type='table' ORDER BY name;"



