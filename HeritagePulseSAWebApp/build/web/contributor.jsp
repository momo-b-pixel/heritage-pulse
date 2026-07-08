<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Heritage Pulse SA | Contributor Portal</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <nav class="navbar">
        <div class="logo">HeritagePulse SA</div>
    </nav>

    <header class="search-container">
        <h1>Share Indigenous Wisdom</h1>
        <p>Your contribution ensures that our cultural pulse never stops beating.</p>
    </header>

    <main class="results-section">
        <div class="remedy-card" >
            <h2>Submit New Heritage Content</h2>
            <form action="SubmissionServlet.do" method="POST" enctype="multipart/form-data">
                <div>
                    <label>Content Title</label><br>
                    <input type="text" name="title" placeholder="e.g., Gogo's Mopane Worm Recipe" required>
                </div>

                <div >
                    <label>Tribe/Tradition</label><br>
                    <select name="tribeId" >
                        <option value="1">Venda</option>
                        <option value="2">Xhosa</option>
                        <option value="3">Zulu</option>
                    </select>
                </div>

                <div>
                    <label>Detailed Description / Recipe</label><br>
                    <textarea name="description" rows="5" required></textarea>
                </div>

                <div>
                    <label>Upload Oral History (Audio/Video)</label><br>
                    <input type="file" name="mediaFile" accept="audio/*,video/*">
                </div>

                <button type="submit" class="btn-search" >Submit to Moderator</button>
            </form>
        </div>
    </main>
</body>
</html>