<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>${animal?has_content?then(animal.name, 'Animal')} · Sea Animals</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
  <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark" style="background:#0a7f6b;">
  <div class="container">
    <a class="navbar-brand fw-semibold" href="/animals"><i class="bi bi-droplet-half me-1"></i>Sea Animals</a>
    <div class="ms-auto">
      <a class="btn btn-light btn-sm" href="/animals"><i class="bi bi-arrow-left"></i> Back to List</a>
    </div>
  </div>
</nav>

<div class="container my-4" style="max-width:900px;">
  <#if animal??>

    <div class="detail-hero mb-3">
      <div class="bubble"></div>
      <div class="d-flex align-items-center justify-content-between flex-wrap">
        <div class="text-white">
          <h1 class="h2 mb-1 text-white">${animal.name}</h1>
          <span class="badge-species"><i class="bi bi-asterisk"></i> ${(animal.species)!'Unknown species'}</span>
        </div>
        <div class="mt-3 mt-sm-0">
          <a class="btn btn-warning me-2" href="/animals/update/${animal.animalId?c}">
            <i class="bi bi-pencil-square"></i> Edit
          </a>
          <a class="btn btn-danger-soft" href="/animals/delete/${animal.animalId?c}">
            <i class="bi bi-trash3"></i> Delete
          </a>
        </div>
      </div>
    </div>

    <div class="glass p-4">
      <div class="info-grid">
        <div class="info-item">
          <small>ID</small>
          <div class="value">#${animal.animalId?c}</div>
        </div>
        <div class="info-item">
          <small>Age</small>
          <div class="value">${(animal.age)!0}</div>
        </div>
        <div class="info-item">
          <small>Active Date</small>
          <div class="value">${(animal.activeDate)!''}</div>
        </div>
        <div class="info-item">
          <small>Species</small>
          <div class="value">${(animal.species)!'—'}</div>
        </div>
      </div>

      <hr class="my-4">

      <div>
        <small class="d-block mb-1">Description</small>
        <p class="mb-0">${(animal.description)!'No description yet.'}</p>
      </div>

      <div class="mt-4 d-flex gap-2">
        <a class="btn btn-outline-glass" href="/animals"><i class="bi bi-list"></i> All Animals</a>
        <a class="btn btn-success" href="/animals/new"><i class="bi bi-plus-circle"></i> Create New</a>
      </div>
    </div>

  <#else>
    <div class="alert alert-danger">Animal not found.</div>
    <a class="btn btn-secondary" href="/animals">Back</a>
  </#if>
</div>

</body>
</html>
