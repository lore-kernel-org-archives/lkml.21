Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839116;
	b=DLPL0qM6qASX9QkJ4QTaBacyMOb2XKgJZCmoisAEvQCNz25GhDMDhz7/WwpD3QD3p6DD
	 1PyUXOfbKlU1ds/M6oU/uqlKHedvPcPkQTpUE+6Wih4329Sxvt11dHhbr/OT+C0g0mbwI
	 4qn7A1NzgqbCmtgAadYCaOt82AojvwuSXUoujvgAFohWnSKROE9kK1JcwbnytmZlRxBox
	 ol1coUZ2RPk556gbOBI51KcAdDvZdiIxneJsD7dNEKkvutqSvq6bi9kIrsjEy/7jzx6+r
	 G8VewbEUft83Ikxo3dCdZ++kcRGPLKqlThPThpC23l1eZ/ydyF2APLmdhYt6OR4SqEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OtvKS32ajnF2mVBec4+ShqfEz+KhC5L2C07wRTTrwvk=;
	b=Ut/Ty1ezSJjFjTlSEJIsomnd3UsN8A0DmzTux9/+rsSuxcQGE4LPAUtD8kuhPlv07Q1j
	 37is9Fjt1H1QYKkhotyFXiYs692N1PccNWe3IpvFg1fTi3gU9z7X0KNlKgsuq7LW8tASu
	 vggiDnF7bC/Su4BN/Okbtw57RxDXJ7l4IE7uwgeL+mBxSXsR/3pRZrhMmJzVUAvdOkOiN
	 EIcFamBj614CsnxXZ4NGpSlJF715E4HgNEqOsbjmrVW4+BWoH18npP9PPtzpOxhrUxDU6
	 N2s63vibVrE+OuEfj9PI8q1sUs0jEAMjm9wtNRpgUbfxEDs6BqDt6rTzqeoQZl9H5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNzuQZoy;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FFB606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FFB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bNzuQZoy
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so5643735e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839114; x=1798443914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OtvKS32ajnF2mVBec4+ShqfEz+KhC5L2C07wRTTrwvk=;
        b=bNzuQZoyKGlJI0WquCYAobBJ+lshUvkLo1WbI6wmlbuCnJ1ZFyZ5UvhG61p3yTnipm
         f25naPfzQ/FhkLbPgct2MqHeuSghh36IUBAF/4tAHQm3u+xC154UNINWq7tRgkJVGUAG
         2jGRLYYSQ5poMt5o8xSMFHTOaNLcBQL0vptC4WqeKjtrb0tP7drYqXfBw5Isb3xWJmMV
         R9+7xhaOaAXLHiMxqDHXMACp+272qXzCKm+iSmd/Uw4+vHadiD9gOh+hcHJbRroI4Dzs
         Siq6lQobQLtIBiDdkFD5aMFdwAOywNgIs2SvQBGEa/dBxmSVT9ikIUwPyaoanNFwCIVI
         GEmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839114; x=1798443914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OtvKS32ajnF2mVBec4+ShqfEz+KhC5L2C07wRTTrwvk=;
        b=k2ZTqxrVHXyTftWZ8O+6ST8i1GlkzYluo9hNU2n0ieogOtOwfBet6ZgXcfLjT7C/49
         sxPYTyBF1dDrWX0vsd9+S+hbP/nLDkj63UuKzxPsLgYhk3teUjP/PTzq1bTdOTh1vcGi
         33jjiCQhhM6xLP/wL9rf+DsJDVBY6qkrRFiwqg+e8ub03ijbc7giwWRY/diFtIMw74mG
         UD6jffl9KETfpYPX3G+AFXMakQ6795TXF8MyF1XcBynZk+bk/JxuV9BB3nbmXrVtk2NG
         CKpIfqGeX6/UjAT/4hQUEphO8qI4tdRs/ImK8YhFlmxum2UIYWR9IRw0OfWtiL54afhT
         ezIQ==
X-Forwarded-Encrypted: i=1; AL+hErEzevXsAetSBZhLPGjI7v24eJXaAU+0oXQP4bM4W/PFhnCfmYrOs8II78zVi51oldZ05pPavxZfeQ1WtYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb1zp01nbO+27RvB6qxyDOhQjXCHaimJylPK3a7fbWSbpd4NqS
	PGstQqWkKsfesL7aomyMudbYAxPuzuSalCzwRo4ejV6Q4r0QErTUOxH+
X-Gm-Gg: AZFdTZch4RWG1JbOC5cEcWakrKMGCEuPCnq7nWwSH5d9Dvu0GmG5PVeWB4ObXEfUe91
	uTdllFKYivOKW/RaVXr7e5n1jkgLeSq6/GuylRZ74h0t4dihNg35K3fll0Nli1k6Pn7E1o27lhc
	z/57kmmAAVhtoOuEVBknVRqApb/h8W/cVRzu1Zaqe4kFZ2TUN5IX3cNkb/UxBUyrIcx1Q+bPH0l
	jpmf8YC2570SNImGymGQiMoqSALUVsCBsEVoKWH/WmK8BfFAROU6DLqbZAwoQsF1fMxOBz4p193
	0r230jl93ri2/DNsMx5Ez8r1KoYMNfWXtUbIHhlpcSDtkY0/xC7llJo/lrYrqyZ2YWa50T1cYTx
	IMJ+ZAi5RTD2MZPgP+h2lgbm4quKcJNLZITfHrDakcTVLdr/ni3LfQyXMN+Ddk19wZTM0E54T/0
	6ZrTRHBXDaVIka5P9bAsvVmUkBIiwWo//q+k1SnQXmUjCJ0gx57nLeomqhmPqzzoW2u9iQJxvVC
	yH5CqDlYbVnwCg5K2QQLj3h+HCPnGvcOwoqkLvmisy+b4IpHLiucONMXzNTZU5+yV6AuVwnWNXI
	6CA+FafuOxdyQzLwPPRDZJEl6H0o/7uWlUASzwQpjU6ux53CPGfR2WpX2wdG3OGwErDWvdlMcu4
	OI4VC2tfklkkOGuINO29fhNni/lVmgkGmErU/u+uP+XFPH/O69QX0+S4rxlodSwqFs2unf6Knj3
	sy/4I7RexpWPn1ZtcOYPpKnfdiFiLCfXfPp5uMEb4+NWVVGuGphZBc4nH6iquJ2y4VNTjPEfqQt
	io034k6dRegT1Wk5gtI
X-Received: by 2002:a05:600c:8b18:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdb2533637mr103263625e9.1.1797839113959;
        Sun, 20 Dec 2026 23:45:13 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:13 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 1/6] wifi: mwifiex: configure RSN in the firmware for WPA3 in AP mode
Date: Mon, 21 Dec 2026 16:45:04 +0900
Message-ID: <20261221074510.27297-2-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

Devices cannot join a hotspot that offers WPA3 because the driver
ignores WPA version 3 and does not tell the firmware which protocol and
pairwise cipher to use. This patch makes the driver treat WPA3 like
WPA2.

Tested on a PCIe 88W8897 before and after this patch: an Android phone
could not join a WPA2/WPA3 hotspot before, and joins it after.

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Fixes: 9588469d0697 ("wifi: mwifiex: add host mlme for AP mode")
Fixes: eb84567e7208 ("wifi: mwifiex: simplify WPA flags setting")
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/uap_cmd.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
index 1bca4c8e5e5a..2ac7c00d5824 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
@@ -17,6 +17,9 @@ int mwifiex_set_secure_params(struct mwifiex_private *priv,
 			      struct cfg80211_ap_settings *params) {
 	int i;
 	struct mwifiex_wep_key wep_key;
+	/* WPA3 uses the same RSN configuration in the firmware as WPA2 */
+	bool rsn = params->crypto.wpa_versions & (NL80211_WPA_VERSION_2 |
+						  NL80211_WPA_VERSION_3);
 
 	if (!params->privacy) {
 		bss_config->protocol = PROTOCOL_NO_SECURITY;
@@ -49,7 +52,7 @@ int mwifiex_set_secure_params(struct mwifiex_private *priv,
 	bss_config->protocol = 0;
 	if (params->crypto.wpa_versions & NL80211_WPA_VERSION_1)
 		bss_config->protocol |= PROTOCOL_WPA;
-	if (params->crypto.wpa_versions & NL80211_WPA_VERSION_2)
+	if (rsn)
 		bss_config->protocol |= PROTOCOL_WPA2;
 
 	bss_config->key_mgmt = 0;
@@ -81,7 +84,7 @@ int mwifiex_set_secure_params(struct mwifiex_private *priv,
 			if (params->crypto.wpa_versions & NL80211_WPA_VERSION_1)
 				bss_config->wpa_cfg.pairwise_cipher_wpa |=
 								CIPHER_TKIP;
-			if (params->crypto.wpa_versions & NL80211_WPA_VERSION_2)
+			if (rsn)
 				bss_config->wpa_cfg.pairwise_cipher_wpa2 |=
 								CIPHER_TKIP;
 			break;
@@ -89,7 +92,7 @@ int mwifiex_set_secure_params(struct mwifiex_private *priv,
 			if (params->crypto.wpa_versions & NL80211_WPA_VERSION_1)
 				bss_config->wpa_cfg.pairwise_cipher_wpa |=
 								CIPHER_AES_CCMP;
-			if (params->crypto.wpa_versions & NL80211_WPA_VERSION_2)
+			if (rsn)
 				bss_config->wpa_cfg.pairwise_cipher_wpa2 |=
 								CIPHER_AES_CCMP;
 			break;
-- 
2.56.1

