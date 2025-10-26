function createHUD() {
  const container = document.getElementById('hud-container');

  const hudHTML = `
    <div class="hud-frame">
      <div class="hud-bg"></div>
      <div class="hud-bar divider"></div>
      <div class="hud-rectangle frame-bg"></div>
      <div class="hud-rectangle header-bg"></div>
      <div class="hud-text clock" id="clock">00:00</div>
      <div class="hud-text discord">
        <span class="discord-text active">.GG/NEVA-FIVEM</span>
        <span class="id-text">VOTRE ID: 0</span>
        <span class="date-text"></span>
      </div>
      <div class="hud-image logo"></div>
    </div>
  `;
  
  container.innerHTML = hudHTML;

  updateClock();
  updateDateText();
  startDiscordAnimation();
}

function updateDateText() {
  const dateText = document.querySelector('.date-text');
  if (!dateText) return;

  const now = new Date();
  const day = String(now.getDate()).padStart(2, '0');
  const month = String(now.getMonth() + 1).padStart(2, '0');
  const year = now.getFullYear();

  dateText.textContent = `${day}/${month}/${year}`;
}

function startDiscordAnimation() {
  const discordText = document.querySelector('.discord-text');
  const idText = document.querySelector('.id-text');
  const dateText = document.querySelector('.date-text');

  if (!discordText || !idText || !dateText) return;

  let currentIndex = 0;
  const texts = [discordText, idText, dateText];

  function showNext() {
    texts.forEach(el => el.classList.remove('active'));
    currentIndex = (currentIndex + 1) % texts.length;
    texts[currentIndex].classList.add('active');
  }

  setInterval(showNext, 5000);
  texts[0].classList.add('active');
}

function updateClock() {
  const clockEl = document.getElementById('clock');
  if (!clockEl) return;

  const now = new Date();
  const hours = String(now.getHours()).padStart(2, '0');
  const minutes = String(now.getMinutes()).padStart(2, '0');
  clockEl.textContent = `${hours}:${minutes}`;
}

function hideHUD() {
  const hudFrame = document.querySelector('.hud-frame');
  if (hudFrame) {
    hudFrame.style.visibility = 'hidden';
    hudFrame.style.opacity = '0';
  }
}

function showHUD() {
  const hudFrame = document.querySelector('.hud-frame');
  if (hudFrame) {
    hudFrame.style.visibility = 'visible';
    hudFrame.style.opacity = '1';
  }
}

window.addEventListener('DOMContentLoaded', function() {
  createHUD();
  showHUD();
  setInterval(updateClock, 60000); 
  setInterval(updateDateText, 60000);
});

window.addEventListener('message', (event) => {
    const data = event.data;

    switch (data.action) {
        case 'showHUD':
        case 'hideHUD':
            if (data.action === 'hideHUD') {
                hideHUD();
            } else if (data.action === 'showHUD') {
                showHUD();
            }
            return;
    }

    if (data.type === 'updatePlayerId') {
        const idText = document.querySelector('.id-text');
        if (idText) {
            idText.textContent = 'VOTRE ID: ' + (data.player_id || 0);
        }
    } else if (data.type === 'showHUD') {
        showHUD();
    } else if (data.type === 'hideHUD') {
        hideHUD();
    }
});