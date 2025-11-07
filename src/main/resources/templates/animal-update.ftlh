<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Update Animal</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark bg-success">
  <div class="container">
    <a class="navbar-brand" href="/animals">Sea Animals</a>
    <a class="btn btn-light" href="/animals">Back to List</a>
  </div>
</nav>

<div class="container py-4">
  <h1 class="mb-3">Update Animal</h1>

  <#if animal??>
    <form method="post" action="/animals/update" class="card card-body">
      <!-- Keep the id so DB updates instead of inserting -->
      <input type="hidden" name="animalId" value="${animal.animalId?c}">

      <div class="mb-3">
        <label class="form-label">Name</label>
        <input name="name" class="form-control" value="${animal.name}" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Species</label>
        <input name="species" class="form-control" value="${(animal.species)!''}">
      </div>

      <div class="mb-3">
        <label class="form-label">Age</label>
        <input name="age" type="number" step="0.1" class="form-control" value="${(animal.age)!0}">
      </div>

      <div class="mb-3">
        <label class="form-label">Active Date</label>
        <input name="activeDate" type="date" class="form-control" value="${(animal.activeDate)!''}">
      </div>

      <div class="mb-3">
        <label class="form-label">Description</label>
        <textarea name="description" class="form-control" rows="4">${(animal.description)!''}</textarea>
      </div>

      <div class="d-flex gap-2">
        <button class="btn btn-warning" type="submit">Save Changes</button>
        <a class="btn btn-secondary" href="/animals/${animal.animalId?c}">Cancel</a>
      </div>
    </form>
  <#else>
    <div class="alert alert-danger">Animal not found.</div>
  </#if>
</div>
</body>
</html>
