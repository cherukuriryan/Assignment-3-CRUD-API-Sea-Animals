<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Create Animal</title>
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
  <h1 class="mb-3">Create New Animal</h1>

  <form method="post" action="/animals/new" class="card card-body">
    <div class="mb-3">
      <label class="form-label">Name</label>
      <input name="name" class="form-control" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Species</label>
      <input name="species" class="form-control">
    </div>

    <div class="mb-3">
      <label class="form-label">Age</label>
      <input name="age" type="number" step="0.1" class="form-control">
    </div>

    <div class="mb-3">
      <label class="form-label">Active Date</label>
      <input name="activeDate" type="date" class="form-control">
    </div>

    <div class="mb-3">
      <label class="form-label">Description</label>
      <textarea name="description" class="form-control" rows="4"></textarea>
    </div>

    <div class="d-flex gap-2">
      <button class="btn btn-success" type="submit">Create</button>
      <a class="btn btn-secondary" href="/animals">Cancel</a>
    </div>
  </form>
</div>
</body>
</html>
