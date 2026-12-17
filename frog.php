<!--home page-->

<?php

require_once 'includes/db.php';

$search = $_GET['search'] ?? '';

if ($search != '') {

    // Search by name or colour
    $sql = "SELECT * FROM Species
            WHERE LOWER(name) LIKE LOWER(:name) 
            OR LOWER(coloration) LIKE LOWER(:coloration)";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        'name' => '%' . $search . '%',
        'coloration' => '%' . $search . '%'
    ]);

} else {

    // No filters, show all frogs
    $sql = "SELECT * FROM Species";

    $stmt = $pdo->prepare($sql);
    $stmt->execute();
}

$species = $stmt->fetchAll(PDO::FETCH_ASSOC);

?>

<!DOCTYPE html>
<html lang='en'>
<head>
    <meta charset='UTF-8'>
    <title>Home Page</title>
    <link rel = 'stylesheet' href = 'includes/css/style.css'>
     <link rel= 'stylesheet' href = 'includes/css/frog.css'>
    <?php include 'includes/header.php'; ?>
</head>
<body>

    <!--search bar, can search by name or colour-->

    <div class="frog-search-container">
        <h1>Explore Frog Species</h1>
        <p>Discover and learn about different species of frogs.</p>

        <form class="frog-search" method="GET">
            <input type="search"
                name= "search"
                placeholder="Search for a frog..."
                aria-label="Search for a frog"
                autocomplete="off">
            <button type="submit">Search</button>
        </form>
    </div>

<!--display the image, name and coloration of each frog via the back end-->

<div class = 'frog-container'>
    <?php foreach ($species as $specie): ?>
        <div class = 'frog-card'>

             <img class = 'frog-image' src="images/<?= htmlspecialchars($specie['Images']) ?>"
             alt= "<?= htmlspecialchars($specie['name']) ?>">
        
            <div class = 'frog-info'>
                    <h2><?= htmlspecialchars($specie['name']) ?></h2> 
                    <h4><?= htmlspecialchars($specie['coloration']) ?></h4>
            </div>

         </div>
    <?php endforeach; ?>
</div>
</body>
<?php include 'includes/footer.php'; ?>