function initMap() {
  const coords = document.getElementById("property-info");
  const house = {
    lat: coords.getAttribute("data-latitude"),
    lng: coords.getAttribute("data-longitude")
  };

  const map = new google.maps.Map(document.getElementById("map"), {
    zoom: 10,
    center: city
  });

  const marker = new google.maps.Marker({
    position: {
      lat: house.getAttribute("data-latitude"),
      lng: house.getAttribute("data-longitude")
    },
    map: map
  });

}

window.initMap = initMap;
