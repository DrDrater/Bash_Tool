tool.sh is a Bssh script for handling txt files that contain social media user data of a specific format (as seen in the persons-10K and persons_minimal files).
This script was created for the course "Operating Systems"
The arguements are as follow:
A) ./tool.sh -f <file>
   prints the entirety of the file 
B) ./tool.sh -f <file> -id <id>
   prints the first and last name and birthday of the user with that specific id
C) ./tool.sh --firstnames -f <file>
   prints all the distinct first names in alphabetical order
D) ./tool.sh --lastnames -f <file>
   same as C) but for last names
E) ./tool.sh --born-since <dateA> --born-until <dateB> -f <file>
   prints all the users who are born starting at dateA up until dateB. Either --born-since and --born-until arguements can be used freely.
F) ./tool.sh --browsers -f <file>
   prints all the distinct browesers and the counts how many users use each one.

The line-comments in the file are ignored completely. This goes for every command in this list.
