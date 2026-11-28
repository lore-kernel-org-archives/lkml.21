Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908728;
	b=eJowZsMcrcd8VEPF1eErJQ6524ChspLg/guPbiiOs2szwcEn53nbGdEzcBBJRPWh/YOH
	 DviLnncjW/rYBATuP+dNBvW3DQGUf/Fa99TX8+OPVLzvXhX1SdFXQaedBNjhl1GltVBOo
	 tvzPgemHbEEAGLoscm2j8JhIxA/VW0pjHPomwJaI1TjYjIfKZIAMXgzRm9WzSlFRooL5r
	 yxqqKjHq785MLOL7NBQde75yq/MCOyGhFao1JywHZ4dVrJELyTXQX6N96Wfv26eQwbRg8
	 w07f85VktSyXqF8JLdiGH2GNAEfjTYvxM5dOXI1Bo8DKd1YiRTaead+k85CGgsb8TdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0sJOIclZ9qDMkXfjnmZ5zUNtX2TuAoksMmtGZfqm8lo=;
	b=rNiw0K24lEAeyTgnRuCEPUL5I1v9O7LLhv0+3iwy7Gv0PycsDK0KJOoE1/3k3EBXb6t0
	 NAxRa9duGDyQnTvRfQPykGebnDqII5WcHstcyAi8Om5cbnvA1r5Uscfa4dzDGcmQcxa32
	 LnVsKEzVktjNTJNixgdlLQeXfYEJW88zkCXhcgGrQR3/xwEy8xh2PviyDjCxCLQTydaMT
	 sjTL3pQg2h1NdGbq+OsTFy8qRQub+GFAodqbDgJvAqKAKJED8R/++1GonYWD/U7Ns7FUo
	 ty6+0y1rJO6M0lKpdi9YSeKsg6PGqaL1xGuo4G3krV59T/k8VUr0R1giZaFXpwKW8Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXrvbCdj;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF6C606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF6C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXrvbCdj
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so5397695f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908726; x=1796513526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sJOIclZ9qDMkXfjnmZ5zUNtX2TuAoksMmtGZfqm8lo=;
        b=tXrvbCdjhhGr54G88EJquyM4WHyiRMPvBmULZq3zGwjTjE6tPdy4vWKduKA8fbm1AR
         k88910OIpLatUHTut/mOgMr1sQQvcJPn3qV+claKfot683HlGcK7JueoRAGURPXhQjo8
         dLgJbsL7DrazvQvsbgWGvOJJKZHiHpDbY7KitB4Xum2nplZUPpP/aIxPgWxgIP+K02cv
         mv6hyHHFo5j0sNOUuzzkfEI118vhbE7+6MuGss45jdP4NulhQkB5dshN0AgWkSt8tCWK
         mBqKSdkHECfeHSJt/YEhbuR8f1pktJwN6HQZEzoVioqwcLsxptSs/jCi+46xSeoZE/rC
         1Oyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908726; x=1796513526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0sJOIclZ9qDMkXfjnmZ5zUNtX2TuAoksMmtGZfqm8lo=;
        b=Zj2/LIRcaaTxIS4MR7/Yi6jLfLABMuCSZ2xq9M971YTBfJRPj/IL78QRQrICf96qCl
         Qq1o0KoojeXt1o3pkb1/YNfbsAUHdJG6GJr/rKMUF6Kn56HSpR8au/Uyh4V5tFBPSzGR
         7yphgEK+Kom6sWARLobryJjxmBrdQb8nGgRMRjAEdz/Q9K0VBEwHQLPcFz03+KuOhRsb
         kqrn2NrVXNZie29NU14mqXldr9nYbjDDQw2wya1Bx3aJMTRDMQex6Pf/kmRqNFTDxqmr
         S7s9Cz1gZIrYgfpdgvZN1y29O+OnpIDTMhlx5LLuWv1xuyZi2GJxld/jNmsTZwXV0/Ay
         iGTw==
X-Forwarded-Encrypted: i=1; AL+hErGmxxYW5FXvixGrHHVZwyz5NUTQWFfji3ykESOidGzWq8vM/aKt8U1nh6wnrtdcLtWPbfytPskaZ9HNaPo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/E70wrIi668QCbJrMC265/VtxoY2ZsbPyN2UZe1cY6S240iCLr
	Y1A/0TzxKL3rTK8a7c1WijA5GLBjvWEKcY2mTjAd/Dpu4AOT0lyYPZn8
X-Gm-Gg: AZFdTZf5PQ6U269iZO59NJaNLvLgz0w3/rzZTYsYRV3a3YhjhmR/e9GYbjMBnYdLO99
	cegyZRcM5gHo7wATtHRdXY3J2lKnNhPIPJGHiOPDklfaD6xJLDS8aBuVK9UTH54FaSEdvFhC3ax
	4H/aYvlOCo0O30CrxUsWGc0MLES5PhHEUmX2lZYS7wi5X/9hvtQc4yhQ8+S8EygaYey0r6oJQqN
	wfwDS1OhLq8Zjthj/sMmNw5hY3+SiQ8npDnOpF3CarZ4WU1c9gUcNotY2WGbFgTnaeWYdrcmlrO
	vrSoC2zoQ1elTlijI8ZkIQnNmzRoCCV1u4p2yllEdFeFVYyl61mBoflbXKcU1/VmtBLT/lCR3C3
	ITfXyTCsGv2YrXKZAoypMYSbZm64cg41yV5ivWUXYcNUo1oTZm01jhD1NYPPlDPVU85s0MadPYg
	3ZyiLFNwBTBenEen5MVU17nvFqHHBf3httstSj0bXjOwHQ7VNFSSGHeWJhPv+4K6v5xZ2hnrd05
	Qq0q47LmKifHB70vTLFSqSLxmp2otgQqVduQk7F/xizgb9j+IUp/Q4u3kcGVuEEm5rysdjlFhtU
	B/hqL9SjnWFJSwnrpjCWPHzKHzkO62zuxQ/NZy2zFbcyXB8UGbzoQj1fKoht3MHwycz4YsPX3Ok
	=
X-Received: by 2002:a5d:5d0c:0:b0:4c4:64b0:9379 with SMTP id ffacd0b85a97d-4c464b0954bmr519775f8f.57.1795908726256;
        Sat, 28 Nov 2026 15:32:06 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm10540130f8f.53.2026.11.28.15.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:32:05 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH ath-next 3/3] wifi: wcn36xx: enable MFP (802.11w) support
Date: Sun, 29 Nov 2026 02:31:57 +0300
Message-ID: <20261128233157.966718-4-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128233157.966718-1-vlwwwwww@gmail.com>
References: <20261128233157.966718-1-vlwwwwww@gmail.com>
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

