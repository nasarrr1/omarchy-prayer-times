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

const prayers = [
  { name: "Fajr", key: "fajr" },
  { name: "Dhuhr", key: "dhuhr" },
  { name: "Asr", key: "asr" },
  { name: "Maghrib", key: "maghrib" },
  { name: "Isha", key: "isha" },
];

function getNextPrayer(times, now) {
  const currentMinutes = now.getHours() * 60 + now.getMinutes();
  const currentSeconds = now.getSeconds();

  for (let i = 0; i < prayers.length; i++) {
    const prayer = prayers[i];
    const [hours, minutes] = times[prayer.key].split(":").map(Number);
    const prayerMinutes = hours * 60 + minutes;

    if (
      prayerMinutes > currentMinutes ||
      (prayerMinutes === currentMinutes && currentSeconds === 0)
    ) {
      const target = new Date(now);
      target.setHours(hours, minutes, 0, 0);

      return {
        name: prayer.name,
        time: times[prayer.key],
        target: target,
      };
    }
  }

  // After Isha, the next prayer is tomorrow's Fajr.
  const fajr = times.fajr.split(":").map(Number);
  const target = new Date(now);
  target.setDate(target.getDate() + 1);
  target.setHours(fajr[0], fajr[1], 0, 0);

  return {
    name: "Fajr",
    time: times.fajr,
    target: target,
  };
}

function getCountdown(target, now) {
  const difference = Math.max(
    0,
    Math.floor((target.getTime() - now.getTime()) / 1000),
  );

  const hours = Math.floor(difference / 3600);
  const minutes = Math.floor((difference % 3600) / 60);
  const seconds = difference % 60;

  return [
    String(hours).padStart(2, "0"),
    String(minutes).padStart(2, "0"),
    String(seconds).padStart(2, "0"),
  ].join(":");
}

function formatTime12(time) {
  const [hours, minutes] = time.split(":").map(Number);
  const period = hours >= 12 ? "PM" : "AM";
  const formattedHours = hours % 12 || 12;

  return `${formattedHours}:${String(minutes).padStart(2, "0")} ${period}`;
}
