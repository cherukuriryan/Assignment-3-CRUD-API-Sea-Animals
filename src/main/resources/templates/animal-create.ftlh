<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Create Animal</title>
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
  <div class="glass p-4 rounded">
    <h2 class="mb-3">Create New Animal</h2>

    <form method="post" action="/animals/new" class="row g-3">

      <div class="col-md-6">
        <label class="form-label">Name</label>
        <input name="name" class="form-control" required>
      </div>

      <div class="col-md-6">
        <label class="form-label">Species</label>
        <input name="species" class="form-control">
      </div>

      <div class="col-md-4">
        <label class="form-label">Age</label>
        <input name="age" type="number" step="0.1" class="form-control">
      </div>

      <div class="col-md-4">
        <label class="form-label">Active Date</label>
        <input name="activeDate" type="date" class="form-control">
      </div>

      <div class="col-12">
        <label class="form-label">Description</label>
        <textarea name="description" class="form-control" rows="4"></textarea>
      </div>

      <div class="col-12 d-flex gap-2">
        <button class="btn btn-success" type="submit">Create</button>
        <a class="btn btn-secondary" href="/animals">Cancel</a>
      </div>

    </form>

  </div>
</div>

</body>
</html>
