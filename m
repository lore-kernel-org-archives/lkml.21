Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167265;
	b=ER3TMb9KuHF6U8YcMGOJ5EYLNGprY66FHTW39amY5WnDN+coY6lCjcUHbBjkTLzzIAtH
	 3PbmAWeowE0pw45HsAD9ohC1TpR3SorphhhkwQ+HufCxOVyd4gTqG4PNKqvdExyhmhZMH
	 32FIkoi7q000Mu65+mtrSzJVWEdToFP0sD4mgRDWpwR03agRtZPnnNz3KbdX8kFowXxTC
	 fXfU6nCZNqPokdGpsPUCjzYNQ+z63/J+nmZDjD7NH/D0IJ1jjHD1VUumpkg6wYtXxsKZN
	 F1ZRPjZiiXDa0SBFytKEuUZjckfl9YMHRX+rIcdB9Q6ZQN9itbIQa+qp7lcU7qEPD9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KDw1XsEBFncKO/2dA6Zmxt2XLO5NOjoR95GaWcLfFLQ=;
	b=hJH2LuwQqWTShwt1B1yoOrkjbaMBmp6YooD38H3fXVlHD01TxtyDGqCNyExGQNgYZWQE
	 kmRMEDn+EPd5eGAlE1nWaeyo729zq0O68vOZV9Xk1lsNlSBPXppWqantFp2fYA/MVmlqL
	 /N6rbJfljufH8Tj3nr39cppBszg2nCdYnebKrAUngz83EEa8P8X6ZfLBxH+POhiyNuZpS
	 Q92v64tTpVQ/hLioX3FpIng59N2rbanvSYLzFoBqv2wx4L35e4x/WbvBzenBi+tP90ndY
	 YhRfU/AYnnItY2fJGhELd5C8bqqjtOcTRzkCdQm054eoBDXGpiYOcufBm2FqKivqL9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjnYuDE8;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4675606A335
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4675606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjnYuDE8
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso114362805e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 15:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167263; x=1796772063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDw1XsEBFncKO/2dA6Zmxt2XLO5NOjoR95GaWcLfFLQ=;
        b=jjnYuDE8Q9IpOfWri5JvYu9ATS2CeGHcR+uoyLNIJg+98OxC38ZpJJhVkuLou3Ez2Z
         nRSwh2riGLNevCnmufQBkX33ir2mHNshauVxF8rswEhu0wi5v73KkzMoiV5kF0wwnI6q
         9Y8kB7h2fweJ2DTXSDa/btoSMuiTCDw0SqJvC0DC9+cMQXHZf7E9Hz98pfeYSRhH4m6J
         V1AXzr1IwSBmfOXihUseAr1WZfGufykubs5Xux3p41TDiXvU3E7uxIbu1JFgytBVhU3J
         yruwu3pLsbfCRTbPvCo/RU84fMs3aWpk0hbZXj3/h6Fd7i/1aSs7mVAhXI/wlJ+m0daq
         deHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167263; x=1796772063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KDw1XsEBFncKO/2dA6Zmxt2XLO5NOjoR95GaWcLfFLQ=;
        b=VvnBjKa+DivwUdz9uNtG+FJUgfnnDMa1wzXE8h31byPXa7EnITGG+V2Kahu/O8LxiL
         rD1ZXnOSKqjcTb2b+Ix55iBMwQ3xubnLE1v3uX0Dzc3xDGK0H6nMD9jhMC7jONHNS1J8
         ruEVyuMQOzwqPJovUppIuSmRc2qgUYosz3EW+/KXAeML1z0m+w2AtsGHnHHNlSaOkrNz
         toEWJ6GCASyFNuRW77MNRsTOlp1Y/XNDWZL6TmUhFg+9eWkaC6fp5YIiZPOkn1nXvuAn
         xcWMtrH0AxRQrHcqDgLuClAJJ8jW4X9w1pwM9/iHJZrFUeIcDu5MWvrFiOWBc9UtcKP/
         PSgw==
X-Forwarded-Encrypted: i=1; AL+hErHvKdUpirg/nSTkURyBOcXOSm3+vyMm/RoWpXtJF8OBkNT+BiJMB/nsyhyEOou2346DuIxTZhFzKWEOOUE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BxubwnEOWqrOf4dgKBtap8uSTdjqYViwnm9EsDEMUzf7/JqIl
	IaE4RczkEyVu2QR9Ua7lF0sqHkvRDsgXWGIyAOoYWuSnBZk3E1motDWyJwWCxE7a
X-Gm-Gg: AZFdTZe6hf+sy2AIYE5eUwisfrHPbG7lIQ2zjRWWrWnDXTSR8cakAQhkaZxz8tkQQxW
	O0jZpU7+8oGieE2IqhDoh1AWd4IoO32dU4FAUQUf+DArxQHnXwYMVacN7e6Y4Ihi1MOmbTkMdRa
	PAIbBQe77msr89EsoOaCP0UKkmFHTP0XYKLuaZXFOGUK32ay+DsWn0yBmuoIoMYQpooaQQ3z4jd
	1F+KJZlbZ6MfMIYUEzn7hBB8bNiJb0jvts0Cc41uAoeQo7LCljoUBSR4e+KUxdRyPcUO59DAw7R
	XXzZwVzvTQBkj0R/N0ei15kq7N90A/7aZGc822ly7yZ5Op3UjD4SeKpmnoPH0s95Z3OcoGLH3va
	5p5aSsHn1D+CAy+IHzFkRAFFIMSLe1bLqC+6AqtNM2QqHxpX0/w3N8Jz1fTmQO6e8MT5rqPF/Pb
	39ypYEmJm/pwK278jiupSJrdh0wAMOGD982RxlHl54pU12uz0VG7OdIP496Q3PrcLGzqAyGuje2
	eoiEKGXqTHISnA/OonOhfNhI4PmoEvjt7eYiqDVMM6ZYd6us6rUTmmMubkCOccjGSMMbQTSBYqQ
	B0g3IvY6VlHKREwUEFB96qmM5wAEHhi4PY04pWZPl0jtGgXKlLPZVpaBmRdr53QfBPylIrMmVni
	N
X-Received: by 2002:a05:600c:a087:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bb887c9fbamr803901885e9.3.1796167263041;
        Tue, 01 Dec 2026 15:21:03 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1171897045e9.10.2026.12.01.15.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:21:01 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ath-next v2 3/3] wifi: wcn36xx: enable MFP (802.11w) support
Date: Wed,  2 Dec 2026 02:20:54 +0300
Message-ID: <20261201232054.412368-4-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201232054.412368-1-vlwwwwww@gmail.com>
References: <20261201232054.412368-1-vlwwwwww@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

wcn36xx does not currently advertise IEEE80211_HW_MFP_CAPABLE or BIP
cipher suites, which prevents connecting to networks requiring 802.11w
Management Frame Protection (MFP), including WPA3-SAE, OWE, and
WPA2-PSK-SHA256 with MFPR (cfg80211 rejects IGTK installation with
-EINVAL).

Enable MFP using mac80211 software crypto for protected management
frames while keeping data frames on the hardware DPU, following the
same pattern as ath9k, ath5k, carl9170, and rtl8xxxu:
- Advertise IEEE80211_HW_MFP_CAPABLE and the four BIP cipher suites
  (AES-CMAC, BIP-CMAC-256, BIP-GMAC-128, BIP-GMAC-256) in
  wcn36xx_init_ieee80211().
- Return -EOPNOTSUPP without logging an error for BIP ciphers in
  wcn36xx_set_key() so mac80211 installs them as software keys.
- Set IEEE80211_KEY_FLAG_SW_MGMT_TX on CCMP keys during SET_KEY so
  mac80211 encrypts unicast robust management frames in software,
  matching wcn36xx_set_tx_mgmt() which always sets bd->dpu_ne = 1.

Note that WCN36XX_TXBD_SSN_FILL_DPU_NON_QOS in wcn36xx_set_tx_mgmt()
does not invalidate CCMP or BIP MICs, since the 802.11 sequence number
is masked out of CCMP AAD and excluded from BIP AAD. Using software
crypto for low-rate management frames works uniformly across WCN36xx
firmware versions and supports all four BIP ciphers.

Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, WCN3620, firmware
CNSS-PR-2-0-1-c8-00048) across Open, OWE, WPA2-PSK-TKIP,
WPA2-PSK-CCMP, WPA2-PSK-SHA256 with MFPR, WPA2/WPA3-Transition (both
PSK and SAE), and WPA3-SAE/SAE-EXT-KEY networks, including encrypted
TX/RX Deauth and AddBA Action frames as well as broadcast BIP Deauth.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wireless/ath/wcn36xx/main.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wireless/ath/wcn36xx/main.c
index f7e0a4aa8..f31a55f4e 100644
--- a/drivers/net/wireless/ath/wcn36xx/main.c
+++ b/drivers/net/wireless/ath/wcn36xx/main.c
@@ -530,6 +530,13 @@ static int wcn36xx_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	case WLAN_CIPHER_SUITE_TKIP:
 		vif_priv->encrypt_type = WCN36XX_HAL_ED_TKIP;
 		break;
+	case WLAN_CIPHER_SUITE_AES_CMAC:
+	case WLAN_CIPHER_SUITE_BIP_CMAC_256:
+	case WLAN_CIPHER_SUITE_BIP_GMAC_128:
+	case WLAN_CIPHER_SUITE_BIP_GMAC_256:
+		/* Handled in software by mac80211 */
+		ret = -EOPNOTSUPP;
+		goto out;
 	default:
 		wcn36xx_err("Unsupported key type 0x%x\n",
 			      key_conf->cipher);
@@ -539,6 +546,8 @@ static int wcn36xx_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 
 	switch (cmd) {
 	case SET_KEY:
+		if (key_conf->cipher == WLAN_CIPHER_SUITE_CCMP)
+			key_conf->flags |= IEEE80211_KEY_FLAG_SW_MGMT_TX;
 		if (WCN36XX_HAL_ED_TKIP == vif_priv->encrypt_type) {
 			/*
 			 * Supplicant is sending key in the wrong order:
@@ -1447,6 +1456,10 @@ static int wcn36xx_init_ieee80211(struct wcn36xx *wcn)
 		WLAN_CIPHER_SUITE_WEP104,
 		WLAN_CIPHER_SUITE_TKIP,
 		WLAN_CIPHER_SUITE_CCMP,
+		WLAN_CIPHER_SUITE_AES_CMAC,
+		WLAN_CIPHER_SUITE_BIP_CMAC_256,
+		WLAN_CIPHER_SUITE_BIP_GMAC_128,
+		WLAN_CIPHER_SUITE_BIP_GMAC_256,
 	};
 
 	ieee80211_hw_set(wcn->hw, TIMING_BEACON_ONLY);
@@ -1456,6 +1469,7 @@ static int wcn36xx_init_ieee80211(struct wcn36xx *wcn)
 	ieee80211_hw_set(wcn->hw, HAS_RATE_CONTROL);
 	ieee80211_hw_set(wcn->hw, SINGLE_SCAN_ON_ALL_BANDS);
 	ieee80211_hw_set(wcn->hw, REPORTS_TX_ACK_STATUS);
+	ieee80211_hw_set(wcn->hw, MFP_CAPABLE);
 
 	wcn->hw->wiphy->interface_modes = BIT(NL80211_IFTYPE_STATION) |
 		BIT(NL80211_IFTYPE_AP) |
-- 
2.43.0

