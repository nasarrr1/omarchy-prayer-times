// menofia lat and lan
// 30.52° N, 30.99° E
// shebin el-kom
// 30.5586, 31.0100
function fetchPrayerTimes(callback) {
  const url = "https://ummahapi.com/api/prayer-times?lat=30.5586&lng=31.0100";

  const xhr = new XMLHttpRequest();

  xhr.onreadystatechange = function () {
    if (xhr.readyState === XMLHttpRequest.DONE) {
      console.log("HTTP status:", xhr.status);

      if (xhr.status === 200) {
        const data = JSON.parse(xhr.responseText);
        const prayerTimes = data.data.prayer_times;
        console.log("Prayer times:", JSON.stringify(prayerTimes));
        callback(prayerTimes);
      }
    }
  };

  xhr.onerror = function () {
    console.error("Network request failed");
  };

  console.log("Sending prayer times request...");
  xhr.open("GET", url);
  xhr.send();
}
