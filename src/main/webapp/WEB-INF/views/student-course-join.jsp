<%@ include file="fragments/header.jspf" %>
<div class="page-heading"><div><div class="eyebrow">Records</div><h1>Enrollments</h1><p>Student and course relationships at a glance.</p></div>
<a class="button secondary" href="${base}/students/list">View students</a></div>
<div class="table-panel"><table><thead><tr><th>Student</th><th>Course</th></tr></thead><tbody>
<c:forEach var="entry" items="${joinedData}"><tr><td class="strong"><c:out value="${entry.studentName}" /></td><td><span class="tag"><c:out value="${entry.courseTitle}" /></span></td></tr></c:forEach>
<c:if test="${empty joinedData}"><tr><td colspan="2" class="empty">No enrollments yet.</td></tr></c:if>
</tbody></table></div>
<%@ include file="fragments/footer.jspf" %>