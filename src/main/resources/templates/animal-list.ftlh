<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Animals</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark bg-success">
  <div class="container">
    <a class="navbar-brand" href="/animals">Sea Animals</a>
    <a class="btn btn-light" href="/animals/new">Create New Animal</a>
  </div>
</nav>

<div class="container py-4">
  <h1 class="mb-3">All Animals</h1>

  <#if animalList?has_content>
    <div class="table-responsive">
      <table class="table table-striped align-middle">
        <thead>
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Species</th>
            <th>Age</th>
            <th>Active Date</th>
            <th></th>
          </tr>
        </thead>
        <tbody>
        <#list animalList as animal>
          <tr>
            <td><a href="/animals/${animal.animalId?c}">${animal.animalId?c}</a></td>
            <td>${animal.name}</td>
            <td>${(animal.species)!""}</td>
            <td>${(animal.age)!0}</td>
            <td>${(animal.activeDate)!""}</td>
            <td class="text-nowrap">
              <a class="btn btn-sm btn-primary" href="/animals/${animal.animalId?c}">View</a>
              <a class="btn btn-sm btn-warning" href="/animals/update/${animal.animalId?c}">Edit</a>
              <a class="btn btn-sm btn-danger" href="/animals/delete/${animal.animalId?c}">Delete</a>
            </td>
          </tr>
        </#list>
        </tbody>
      </table>
    </div>
  <#else>
    <div class="alert alert-info">No animals yet. <a href="/animals/new" class="alert-link">Create one</a>.</div>
  </#if>
</div>
</body>
</html>
