<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Heritage Pulse SA | Cultural GPS</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <script src="js/heritage-pulse.js" defer></script>
</head>
<body>

    <nav class="navbar">
        <div class="logo">HeritagePulse SA</div>
        <ul class="nav-links">
            <li><a href="index.html">Home</a></li>
            <li><a href="ArchiveServlet">Archive</a></li>
            <li><a href="apothecary.jsp">Apothecary</a></li>
            <li><a href="EventServlet">Culture GPS</a></li>
        </ul>
    </nav>

    <header class="search-container">
        <h1>Smart Heritage GPS</h1>
        <p>Your real-time guide to live cultural events and ceremonies across South Africa.</p>
    </header>

    <main class="results-section">
        
        <div id="map-display">
            <div>
                <p>📍</p>
                <p id="gps-status">Detecting your location pulse...</p>
                <c:if test="${not empty param.lat}">
                    <small>Active Coordinates: ${param.lat}, ${param.lng}</small>
                </c:if>
            </div>
        </div>

        <div class="header-flex" >
            <h2>Nearby Events</h2>
            <button onclick="initiateCulturalGPS()" class="btn-search" >Refresh Pulse</button>
        </div>

        <div class="results-grid">
            <c:choose>
                <c:when test="${not empty nearbyEvents}">
                    <c:forEach var="event" items="${nearbyEvents}">
                        
                        <div class="remedy-card">
                            <span class="scientific-name" >
                                ${event.privacyLevel} Event 
                            </span>
                            <h3>${event.eventTitle}</h3>
                            <p><strong>Date & Time:</strong> ${event.eventDate}</p>
                            <p style="margin-top: 10px; font-size: 0.85rem;">
                                This event is pinned based on your current location and heritage interests.
                            </p>
                            <button class="btn-search" >View Details</button>
                        </div>
                            
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div>
                        <p>No cultural events detected in your immediate radius</p>
                        <p >Try moving to a different region or following more traditions to expand your pulse.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>

    <footer>
        <p>&copy; 2026 Heritage Pulse SA | Preserving South African Wisdom </p>
    </footer>

</body>
</html>