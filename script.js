/**
 * AQARILO - Link configuration
 * ------------------------------------------
 * Edit the values below to update all site links in one place.
 */
const CONFIG = {
  // Phone number (local Egyptian format) - same number is used for WhatsApp and calls.
  phoneNumberLocal: '01050402834',

  // WhatsApp number in international format (no +, no spaces). Example: 201234567890
  whatsappNumber: '201050402834',

  // Pre-filled WhatsApp message (Arabic). You can change this text.
  whatsappMessage: 'مرحبًا، أنا مهتم بعقارات في مدينتي وأرغب في معرفة التفاصيل.',

  // "أنا مالك وحدة وعايز أسوّقها" button destination.
  // You can use a WhatsApp link, a form link, or any URL.
  ownerCtaUrl: 'https://wa.me/201050402834?text=%D9%85%D8%B1%D8%AD%D8%A8%D9%8B%D8%A7%D8%8C%20%D8%A3%D9%86%D8%A7%20%D9%85%D8%A7%D9%84%D9%83%20%D9%89%D9%88%D8%AD%D8%AF%D8%A9%20%D9%81%D9%8A%20%D9%85%D8%AF%D9%8A%D9%86%D8%AA%D9%8A%20%D9%88%D8%A3%D8%B1%D8%BA%D8%A8%20%D9%81%D9%8A%20%D8%AA%D8%B3%D9%88%D9%8A%D9%82%D9%87%D8%A7.',

  // Social profile links
  social: {
    facebook: 'https://www.facebook.com/share/1FYohmrrcs/?mibextid=wwXIfr',
    instagram: 'https://www.instagram.com/aqarilo_real_estate?hvrq=MWhuOHZ6dWVvN3l2NA%3D%3D&utm_source=qr',
    tiktok: 'https://www.tiktok.com/@aqarilo'
  }
};

function buildWhatsAppUrl(number, message) {
  const cleanNumber = String(number || '').replace(/[^\d]/g, '');
  const text = encodeURIComponent(message || '');
  return `https://wa.me/${cleanNumber}${text ? `?text=${text}` : ''}`;
}

function buildTelUrl(number) {
  const cleanNumber = String(number || '').replace(/[^\d+]/g, '');
  return `tel:${cleanNumber}`;
}

function applyLinks() {
  const whatsappLink = document.getElementById('whatsappLink');
  const callLink = document.getElementById('callLink');
  const ownerLink = document.getElementById('ownerLink');
  const facebookLink = document.getElementById('facebookLink');
  const instagramLink = document.getElementById('instagramLink');
  const tiktokLink = document.getElementById('tiktokLink');

  if (whatsappLink) {
    whatsappLink.href = buildWhatsAppUrl(CONFIG.whatsappNumber, CONFIG.whatsappMessage);
  }

  if (callLink) {
    callLink.href = buildTelUrl(CONFIG.phoneNumberLocal);
  }

  if (ownerLink) {
    ownerLink.href = CONFIG.ownerCtaUrl;
  }

  if (facebookLink) {
    facebookLink.href = CONFIG.social.facebook;
  }

  if (instagramLink) {
    instagramLink.href = CONFIG.social.instagram;
  }

  if (tiktokLink) {
    tiktokLink.href = CONFIG.social.tiktok;
  }
}

function init() {
  applyLinks();
}

if (document.readyState === 'loading') {
  document.addEventListener('DOMContentLoaded', init);
} else {
  init();
}