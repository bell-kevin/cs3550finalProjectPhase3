<a name="readme-top"></a>

# Phase 3: Writing queries, stored procedures, functions, and triggers for the database (due Week 13 first lecture)

    Write a total of 10 queries for the LMS database that we created. You may need to modify/enhance the database if your database is not good enough to perform certain queries. Whenever you need to modify the database,  document the changes. I will provide you 6 queries and choose 4 queries of your choice. Mentioned the query that you choose in the normal verbal format first.
        Find all the classes that a student is ever enrolled in using student id. (you can hardcode the student id in where condition)
        Find all the classes that a student is currently enrolled in using student id. 
        List assignments and grades for each assignment for a student for a particular class using student id and class id.  Also, sort the assignment by the assignment due date. 
        List all the students enrolled in a particular class. 
        List first name, last name of all the students ordered by the last name who will be taking one or more courses under a particular instructor. (Use instructor id)
        List the average assignment score for each assignment for a particular class. (using class id or section id)
        Query of your choice
        Query of your choice
        Query of your choice
        Query of your choice
    Stored Procedure
        TODO list that appears for the instructor. Write a stored procedure that will return all the assignments that are due this week in any of the class for an instructor. The stored procedure will take as its input instructor id and use the select statement to print the assignment. 
        Stored-procedure of your choice. Clearly mention the purpose of the stored procedure. Just like 1. 
        Stored-procedure of your choice. Clearly mention the purpose of the stored procedure. 
    Function
        Write a function that will return the number of students who miss two or more assignments for a particular class. (Use classid or sectionid as input)
        The function of your choice.
    Trigger
        trigger_update_final_score trigger. Whenever any change is made in the score of any assignment, the trigger is used to update the final score. You can come with any reasonable formula to compute the final score based on assignments/exams/quizzes etc. 
    Indexes
        Come up with 2 non-clustered indexes for the LMS database. Why did you choose those 2 non-clustered indexes? Justify your choice. Implement the non-clustered index. 

Submission Instruction: 

    A pdf or docx files containing all your queries, stored procedures, functions, triggers, and indexes information. The file also document any database changes that you need to make in order to make the queries/functions/stored-procedures work. project_phase3.pdf/docx. 
        SQL statement for all 10 queries.
        For "Your Choice" queries, specify the problem statement.
        Create procedure  statement for Stored-procedures. For "Your Choice" stored procedure, specify the problem statement. 
        Create function statement for Functions. For "Your Choice" functions, specify the problem statement. 
        Create trigger statement for the trigger. 
        Create index statement or picture of the index creation.
    .bak file containing the backup of your database. Not needed if the Titan server is used. 


--------------------------------------------------------------------------------------------------------------------------
== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
