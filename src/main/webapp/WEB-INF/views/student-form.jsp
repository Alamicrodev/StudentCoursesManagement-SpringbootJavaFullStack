<%@ include file="fragments/header.jspf" %>
<div class="page-heading"><div><div class="eyebrow">Records</div><h1>${student.id == null ? 'Add student' : 'Edit student'}</h1><p>Enter student details and select their courses.</p></div></div>
<form class="form-panel" action="${base}/students/save" method="post">
    <input type="hidden" name="id" value="${student.id}" />
    <c:if test="${not empty error}"><p class="error"><c:out value="${error}" /></p></c:if>
    <div class="field"><label for="name">Student name</label><input id="name" name="name" value="<c:out value='${student.name}' />" maxlength="255" required></div>
    <fieldset class="field"><legend>Courses</legend><p class="hint">Select any courses to enroll this student in.</p>
    <div class="check-grid"><c:forEach var="course" items="${courses}">
        <c:set var="selected" value="false" />
        <c:forEach var="enrolled" items="${student.courses}"><c:if test="${enrolled.id == course.id}"><c:set var="selected" value="true" /></c:if></c:forEach>
        <label class="check-option"><input type="checkbox" name="courseIds" value="${course.id}" ${selected ? 'checked' : ''}> <span><c:out value="${course.title}" /></span></label>
    </c:forEach></div></fieldset>
    <div class="form-actions"><button class="button" type="submit">Save student</button><a class="button secondary" href="${base}/students/list">Cancel</a></div>
</form>
<%@ include file="fragments/footer.jspf" %>