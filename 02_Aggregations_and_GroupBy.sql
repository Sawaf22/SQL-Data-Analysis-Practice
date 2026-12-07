use A3
select * from student_grades_assignment;
--- A- Basic Questions
-- 1
select count(*) as countStudent from student_grades_assignment;
-- 2
select avg(grade) as avgGrades from student_grades_assignment;
-- 3 
select max(grade) as maxGrade from student_grades_assignment;
-- 4
select min(grade) as minGrade from student_grades_assignment;
-- 5
select count(DISTINCT studentid) as countDistinctStu from student_grades_assignment;
-- 6
select courseid ,avg(grade) as avgGradesCourse from student_grades_assignment
group by CourseID;
-- 7
select department , count(studentid) as numStuDep from student_grades_assignment
group by department;
-- 8
select courseid ,max(grade) as maxGradesCourse from student_grades_assignment
group by CourseID;
-- 9
select department ,min(grade) as minGradesDep from student_grades_assignment
group by department;
-- 10
select studentid , count(Courseid) as numCourseStu from student_grades_assignment
group by StudentID;


--- B- Intermediate Questions
-- 11
select courseid ,avg(grade) as avgGradesCourse from student_grades_assignment
group by CourseID
having avg(grade) > 75;
-- 12
select studentid , count(Courseid) as numCourseStu from student_grades_assignment
group by StudentID
having count(courseid) > 3;
-- 13
select department , avg(grade) as avgGradeDep from student_grades_assignment
group by Department
having avg(grade) < 65;
-- 14
select studentid , max(grade) as maxGradeStu from student_grades_assignment
group by studentid 
having max(grade) = 100;
--- C- Advanced Questions
-- 15
select studentid , count(courseid) as countCourseStu, avg(grade) as avgGradeStu from student_grades_assignment
group by studentid 
having count(courseid) >= 4 AND avg(grade) > 80;
-- 16
select department , max(grade) as maxGradeDep , avg(grade) as avgGradeDep from student_grades_assignment
group by Department
having max(grade) >= 2 * avg(grade);
-- 17
select studentid , min(grade) as minGradeStu from student_grades_assignment
group by studentid 
having min(grade)> 70;
