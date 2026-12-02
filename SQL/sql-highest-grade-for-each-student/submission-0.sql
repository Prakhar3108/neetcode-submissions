SELECT * FROM exam_results e1
WHERE
e1.score = (SELECT max(score) FROM exam_results e2 where e1.student_id = e2.student_id)
AND
e1.exam_id = (SELECT min(exam_id) FROM exam_results e3 where e1.student_id = e3.student_id AND e1.score = e3.score)
order by student_id;