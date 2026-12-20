<%@ include file="fragments/header.jspf" %>
<section class="hero">
    <div class="eyebrow">Academic workspace</div>
    <h1>Student Course Management</h1>
    <p>Manage student records, maintain the course catalog, and review enrollments in one place.</p>
    <a class="button button-light" href="${base}/students/list">View students</a>
</section>
<section class="workspace">
    <div class="section-heading"><h2>Workspace</h2></div>
    <div class="card-grid">
        <a class="workspace-card" href="${base}/students/list">
            <h3>Students</h3>
            <p>View student records and manage their course selections.</p>
            <span class="card-link">View students</span>
        </a>
        <a class="workspace-card" href="${base}/courses/list">
            <h3>Courses</h3>
            <p>Browse the course catalog and update course details.</p>
            <span class="card-link">View courses</span>
        </a>
        <a class="workspace-card" href="${base}/students/joined">
            <h3>Enrollments</h3>
            <p>See which students are enrolled in each course.</p>
            <span class="card-link">View enrollments</span>
        </a>
    </div>
</section>
<%@ include file="fragments/footer.jspf" %>