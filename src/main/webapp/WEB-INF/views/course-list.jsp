<%@ include file="fragments/header.jspf" %>
<div class="page-heading"><div><div class="eyebrow">Catalog</div><h1>Courses</h1><p>Browse and maintain the course catalog.</p></div>
<a class="button" href="${base}/courses/new">Add course</a></div>
<div class="table-panel"><table><thead><tr><th>Course</th><th>Description</th><th>Action</th></tr></thead><tbody>
<c:forEach var="course" items="${courses}"><tr><td class="strong"><c:out value="${course.title}" /></td>
<td><c:out value="${course.description}" default="Not provided" /></td>
<td><a class="text-action" href="${base}/courses/edit/${course.id}">Edit</a></td></tr></c:forEach>
<c:if test="${empty courses}"><tr><td colspan="3" class="empty">No courses yet. Add a course to get started.</td></tr></c:if>
</tbody></table></div>
<%@ include file="fragments/footer.jspf" %>