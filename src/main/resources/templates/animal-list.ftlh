<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>All Animals</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="/css/style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg" style="background:#0a7f6b;">
  <div class="container">
    <a class="navbar-brand text-white fw-semibold" href="/animals">Sea Animals</a>
    <a class="btn btn-light" href="/animals/new">Create New</a>
  </div>
</nav>

<div class="container py-4">
  <h1 class="mb-4">All Animals</h1>

  <#if animalList?has_content>
    <div class="row g-4">
      <#list animalList as animal>
        <div class="col-md-6 col-lg-4">
          <a href="/animals/${animal.animalId?c}" class="text-decoration-none text-dark">
            <div class="glass p-3 rounded">
              <h4 class="mb-1">${animal.name}</h4>
              <div class="badge-species mb-2">${(animal.species)!'Unknown'}</div>
              <div class="small text-muted">ID: ${animal.animalId?c}</div>
              <div class="small">Age: ${(animal.age)!0}</div>
              <div class="small">Active Date: ${(animal.activeDate)!''}</div>
            </div>
          </a>
        </div>
      </#list>
    </div>
  <#else>
    <div class="alert alert-info">No animals yet. <a href="/animals/new">Create one</a></div>
  </#if>
</div>

</body>
</html>
