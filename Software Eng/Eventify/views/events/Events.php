<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>All Events</title>
  <link rel="stylesheet" href="public/style.css">
  <script src="public/app.js"></script>
</head>
<body>
  <div class="app">
    <?php include __DIR__ . '/../partials/header.php'; ?>

    <!-- Main Content -->
    <main class="container">
      <section class="card">
        <h2>All Events</h2>
        <div class="grid">
          <?php if (empty($events)): ?>
            <div class="alert error center">No events found.</div>
          <?php else: ?>
            <?php foreach ($events as $event): ?>
              <div class="card event-card">
                <h3><?= htmlspecialchars($event['title']) ?></h3>
                <p class="muted">
                  • <?= htmlspecialchars($event['category']) ?>  <br>
                  • <?= htmlspecialchars($event['date']) ?>
                </p>
                <div class="row">
                <span><?= number_format((float)$event['price'], 2) ?> EGP</span>                  
                <a href="events.php?action=details&id=<?= htmlspecialchars($event['id']) ?>" class="btn primary">Details</a>
                </div>
              </div>
            <?php endforeach; ?>
          <?php endif; ?>
        </div>
      </section>
    </main>

    <?php include __DIR__ . '/../partials/footer.php'; ?>

  </div>
</body>
</html>