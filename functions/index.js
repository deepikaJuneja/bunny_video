const { setGlobalOptions } = require("firebase-functions");
const { onRequest } = require("firebase-functions/v2/https");
const admin = require("firebase-admin");
admin.initializeApp();

// कॉस्ट और ट्रैफिक स्पाइक कंट्रोल के लिए
setGlobalOptions({ maxInstances: 10 });

exports.getVideoKey = onRequest(async (req, res) => {
  // 1. CORS हेडर सेट करें ताकि प्लेयर या ब्राउज़र को कभी CORS का एरर न आए
  res.set("Ac`cess-Control-Allow-Origin", "*");
  res.set("Access-Control-Allow-Methods", "GET, OPTIONS");
  res.set("Access-Control-Allow-Headers", "Authorization, Content-Type");

  if (req.method === 'OPTIONS') {
    return res.status(204).send('');
  }

  // 2. ऑथेंटिकेशन हेडर चेक करें (सिक्योरिटी लेयर)
  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(403).send('Access Denied: Unauthorized request');
  }

  try {
    // 3. Firebase से टोकन वेरीफाई करें कि यह असली ऐप/यूज़र का है या नहीं
    const idToken = authHeader.split('Bearer ')[1];
    const decodedToken = await admin.auth().verifyIdToken(idToken);

    // 4. अगर टोकन सही है, तो बाइनरी फॉर्मेट में सीक्रेट चाबी दे दो
    res.set("Content-Type", "application/octet-stream");
    const SECRET_KEY = "ManifestSecret12";
    return res.status(200).send(SECRET_KEY);

  } catch (error) {
    // अगर टोकन गलत या एक्सपायर है
    return res.status(403).send('Access Denied: Invalid Token');
  }
});




//const { setGlobalOptions } = require("firebase-functions");
//const { onRequest } = require("firebase-functions/https");
//
//// कॉस्ट और ट्रैफिक स्पाइक कंट्रोल के लिए (जैसा आपके डिफ़ॉल्ट कोड में था)
//setGlobalOptions({ maxInstances: 10 });
//
//exports.getVideoKey = onRequest((req, res) => {
//  // 1. CORS पॉलिसी (ताकि किसी भी प्लेयर को चाबी लेने में ब्लॉक एरर न आए)
//  res.set("Access-Control-Allow-Origin", "*");
//  res.set("Access-Control-Allow-Methods", "GET, OPTIONS");
//
//  if (req.method === 'OPTIONS') {
//    return res.status(204).send('');
//  }
//
//  // 2. आपका असली पासवर्ड (जो हमने enc.key में रखा था)
//  const SECRET_KEY = "ManifestSecret12";
//
//  // 3. चाबी डिलीवर करें
//  res.status(200).send(SECRET_KEY);
//});