<%@ include file="fragments/header.jspf" %>
<div class="page-heading"><div><div class="eyebrow">Records</div><h1>Students</h1><p>View student records and their enrolled courses.</p></div>
<a class="button" href="${base}/students/new">Add student</a></div>
<div class="table-panel"><table><thead><tr><th>Student</th><th>Courses</th><th>Action</th></tr></thead><tbody>
<c:forEach var="student" items="${students}"><tr>
    <td class="strong"><c:out value="${student.name}" /></td>
    <td><div class="tags"><c:forEach var="course" items="${student.courses}"><span class="tag"><c:out value="${course.title}" /></span></c:forEach>
    <c:if test="${empty student.courses}"><span class="muted">No courses</span></c:if></div></td>
    <td><a class="text-action" href="${base}/students/edit/${student.id}">Edit</a></td>
</tr></c:forEach>
<c:if test="${empty students}"><tr><td colspan="3" class="empty">No students yet. Add a student to get started.</td></tr></c:if>
</tbody></table></div>
<%@ include file="fragments/footer.jspf" %>