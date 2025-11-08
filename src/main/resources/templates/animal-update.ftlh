<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Update Animal</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<nav class="navbar navbar-dark" style="background:#0a7f6b;">
  <div class="container">
    <a class="navbar-brand fw-semibold" href="/animals">Sea Animals</a>
  </div>
</nav>

<div class="container py-4" style="max-width:800px;">
  <#if animal??>

    <div class="glass p-4 rounded">
      <h2 class="mb-3">Update ${animal.name}</h2>

      <form method="post" action="/animals/update" class="row g-3">

        <input type="hidden" name="animalId" value="${animal.animalId?c}">

        <div class="col-md-6">
          <label class="form-label">Name</label>
          <input name="name" class="form-control" value="${animal.name}" required>
        </div>

        <div class="col-md-6">
          <label class="form-label">Species</label>
          <input name="species" class="form-control" value="${(animal.species)!''}">
        </div>

        <div class="col-md-4">
          <label class="form-label">Age</label>
          <input name="age" type="number" step="0.1" class="form-control" value="${(animal.age)!0}">
        </div>

        <div class="col-md-4">
          <label class="form-label">Active Date</label>
          <input name="activeDate" type="date" class="form-control" value="${(animal.activeDate?string('yyyy-MM-dd'))!''}">
        </div>

        <div class="col-12">
          <label class="form-label">Description</label>
          <textarea name="description" class="form-control" rows="4">${(animal.description)!''}</textarea>
        </div>

        <div class="col-12 d-flex gap-2">
          <button class="btn btn-warning" type="submit">Save Changes</button>
          <a class="btn btn-secondary" href="/animals/${animal.animalId?c}">Cancel</a>
        </div>

      </form>
    </div>

  <#else>

    <div class="alert alert-danger">Animal not found.</div>

  </#if>
</div>

</body>
</html>
