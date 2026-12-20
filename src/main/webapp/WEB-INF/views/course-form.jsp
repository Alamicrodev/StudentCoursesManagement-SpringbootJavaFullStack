<%@ include file="fragments/header.jspf" %>
<div class="page-heading"><div><div class="eyebrow">Catalog</div><h1>${course.id == null ? 'Add course' : 'Edit course'}</h1><p>Enter the course details below.</p></div></div>
<form class="form-panel" action="${base}/courses/save" method="post">
    <input type="hidden" name="id" value="${course.id}" />
    <div class="field"><label for="title">Course title</label><input id="title" name="title" value="<c:out value='${course.title}' />" maxlength="255" required></div>
    <div class="field"><label for="description">Description</label><textarea id="description" name="description" maxlength="255" rows="4"><c:out value="${course.description}" /></textarea></div>
    <div class="form-actions"><button class="button" type="submit">Save course</button><a class="button secondary" href="${base}/courses/list">Cancel</a></div>
</form>
<%@ include file="fragments/footer.jspf" %>