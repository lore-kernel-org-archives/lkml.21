Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060062;
	b=nZv7ZJ1x5bR96mrauLhmTsqjVUaMyD5HSazTHqPqSrp+6SskS1exRPqnhC33Zoi+S1ua
	 kdVbd2aDOSnctO3sS5Tp/4TLsjlpXxyhVJrfXx6YEyrzOi/5ufl1Pvyl12DmiWbv937dR
	 6EKgk5m6i6eGKCT7+x/iDjnafFywq7xJwYp34Sp1ZBA5hfpgIeMLQldkyJ1Xt3OTQyAPC
	 3tZD2XldsbAeEKa+Fvd69wuk2ufJr/1qPOpQ0OpWjk7aNnwP7anMkTe/25OHxLfZPLKrz
	 VjzAxn3Ws96qF+ioH20z3G4Dzzyp63GB0XV2fiEVlpKWs5bmSQMAaf0YEeSyaVs6Xhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XP/8CXQu0utb1jD0sMEfMiD9oFgvQLWv21zOG0HmzsM=;
	b=SRahrqnyj6pnY5YL9ZMfy7m4OX/ryZ0ky12RCnTc21gnyZVikbJF1Qfs+oiJW4JpGxpV
	 XAnMyAoxjMjAAkND1UWgKzgKSi3WNpKEh5m4VHLUfMpYZjyb5cTIfRsCzuXCSdoYJeljW
	 tY4j8tgOb9Ebs8w8sjL4D/CmCh+UgdVrkHAREv9G9+3ZOQ4PL5HL9X+HpUn8hMXtSzq+V
	 rGNAxalC8G7K2kqxHu3JRLrgm2dzGEqFnPhzM/7hSm+TGY1GMCLQDTkrKC4VE1A42CMeK
	 mQau3Z7V/fthZFQcuoag+JRCdTUiUfiwSulklumP74t+4xitVv0Gds8u7fEKHHWyMRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TidGE8Qv;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F7C606A68F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F7C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TidGE8Qv
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so8115678fac.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060060; x=1796664860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XP/8CXQu0utb1jD0sMEfMiD9oFgvQLWv21zOG0HmzsM=;
        b=TidGE8QvggLCzzQaBWGp1JRfOkcrQBIoyMY7u71MQ+w3vvCpA26kdC2dqK9DZEJ6LG
         56Olezmsq/5aOl9j/6ajP0Ms8vgDjf0qn0L003tEJe3Th1wf7b7voSvoWdGFWw7VASTQ
         fX7IZ54cMBUob25mRT1kx4ceGRJSq6FFJoIRxFwu2iW7nE+yv3LywzJLCi/I5RKocFtB
         yQCtOGCWIzeGDq3NDgYTS+YceizXPSydCIQM5YysAg8eSfOLgs5amEMo55toPlmQaORo
         BmkzEp9DS6hU5F0i83oiOlAV9coRJEolLXvubecA7+Ev12Vx0QOt59rVCn34VdhS/JuC
         EJWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060060; x=1796664860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XP/8CXQu0utb1jD0sMEfMiD9oFgvQLWv21zOG0HmzsM=;
        b=NLUKqblY2iO3UD52S+sRk9ElFKfaXW/cfdidEVwknpvfpV3deVK0JVikOB7kFvbcKO
         mo7tsNfY7py+V0zoITlVmBWbzMXe6A5Dm3AufcJfCc5D4jThBXUhJelNS3F/FfYG7jJ0
         CjvEPTDpbvSPlzE8brwUwkdNyUAh401wIiuGHEL+lcrA/3u9BPGeCvxrF6yZfI7W/KQa
         2uixg/GIM3tHy/hKIQqqcs7pxxlaaxB4h5IknkWHJlxiqTRPuJBdvw+Ekutpc12vzx2d
         PY/PDr4Q3LFkIcFOyXueaX1JKG9cDHP74S5iMPpPam0hnhoUqdqKp7kCFMJHZq1F68H3
         Laag==
X-Forwarded-Encrypted: i=1; AL+hErE5FpF2jOxzP6MtE22hlk5CIQnlq/eRV8V+A/aBYgpZm1dZr1cMrQ7W1Z58pxakpCEtSy+gIIlvoIBMrHM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1qda93PkewvYdUGYYY8P7u5piaoa45iZ+XnOH3XiwwMKACJu+
	WOaP6jLmYZEn/MDz+t1bCndFBQvo33+IgXTc3hzVDAegr+PJRjekwh6u
X-Gm-Gg: AZFdTZft/p+ha+aEdG6k2eofsyodpQv8VXZ2nM6ZQ8ch6vXMUfCKJykeSZkCv7klZ5T
	fB2wMd8EjtD0sVbqGHQ6XvY+h0Exty4IDUQMwdzhtJZOKariNIWGvQ/h9qQnJS8/XiFvbAzmofB
	RH/VNgzvujEUKraUR8QReaXGJtnd/UyOPEDH7bsW/dE7wY+FOfQimHtkRquVXcySA4RM5A7ZL9r
	92AT+uxUSQnBvQDGYFE/WCZ1942FJLLfcWLWA/4jIdgCpiIBdi461ll20kXqBqvLdV1WcfnRhAV
	ZaunV8GAn/tym2zsY10DcU7lX3QmrIEopruCIo7LPWyndGBEuy/llYM6H1WcP9oExwrH8zW0fKS
	9cPdmvKBBWZAf9ZGc6Q1akMJvsqHrVm1D8aTHC6ufPE8N7u3xKw9OQCaaQiQr+iKrKM2dcVF6tT
	9YZv5Q1oTnGqHDPz8E+2WPDAyGdVyNc4vja58ccRkwQn3OONnDfP5DzqAEHdkmPWDnkyZBhv08k
	gJ/FSzTtiH+Sv2QvZGVj7Kxst2Q/72HJgZ5rhJ3/6gOLIEoGdvcFai7TbCGYG2rDY5MGBN4d4qP
	E3SXJU/pLGb1spW4Sxj9y8duhejN+zayBJmCRJWpIiXVHniwPOfVA0uJPooeri1UlzpAQWxyo5k
	q068lcGWmt0QF5p6z8feK4XBWY8990HhaQVMNDJcChg==
X-Received: by 2002:a05:6820:1518:b0:71b:78f3:1e84 with SMTP id 006d021491bc7-71b78f321a8mr16734044eaf.45.1796060060466;
        Mon, 30 Nov 2026 09:34:20 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm26121126a34.8.2026.11.30.09.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:34:20 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 11:34:14 -0600
Subject: [PATCH 2/4] wifi: mt76: mt7615: keep the other-BSS beacon drop in
 rxfilter
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-2-a3eab86bbd8c@gmail.com>
References: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
In-Reply-To: <20261130-rbrue-sheldon-upstreaming-mt76-sdio-idle-v1-0-a3eab86bbd8c@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060056; l=3931;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=o5QKTfS/cbN/eXiYC8vT2uYjsMZcHE1ZRW77fsS7+18=;
 b=2bhPOoqHvrBkFUk1Vb+bc0HmBzPOQV4hFuB90tzx4CvFyyWXvcJeMZbs01Zp1D9lbjrxNWm5S
 AcQXPEOTRAABB8pw2k1HpFq90zQaWhWryCyewX6OC5Qh/2NoqkuGzwj
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

mt7615_mac_set_beacon_filter() sets MT_WF_RFCR_DROP_OTHER_BEACON in the
RX filter register when a station interface associates, but not in
phy->rxfilter. mt7615_configure_filter() writes phy->rxfilter to the same
register as a whole, so the next filter update clears the bit again.
mac80211 calls configure_filter right after association (the interface
joins its IPv6 multicast groups), so in practice the drop is never in
effect, and every beacon from every network on the channel goes to the
host.

Since commit 7124198ab1a4 ("mt76: mt7615: enable beacon filtering by
default for offload fw"), mt7615_configure_filter() keeps the bit as
phy->rxfilter has it, but nothing ever put it there.

Set and clear the bit in phy->rxfilter as well, including where a
beaconing interface comes up. With the bit now kept, set it only while
the station is associated, so a disconnected station does not keep
dropping beacons, and clear it while mac80211 asks for other BSSs'
frames (FIF_OTHER_BSS or FIF_BCN_PRBRESP_PROMISC), as it does for a
monitor interface.

On an MT7663 SDIO module (mt7663s) associated in a busy 2.4 GHz band,
MT_WF_RFCR read back 0x001ce302 (bit 11 clear) and mac80211 processed
about 300 beacons a second. With the bit kept, that falls to the
associated AP's, and the SDIO host's interrupt rate when idle from
about 6200 to 3600 a second.

Fixes: 83b9f42aea98 ("mt76: mt7615: enable beacon hw filter for runtime-pm")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c  | 17 +++++++++++++----
 drivers/net/wireless/mediatek/mt76/mt7615/main.c |  4 +++-
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
index 3d7128cdca8b..53a5cc48da6e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
@@ -2277,14 +2277,23 @@ int mt7615_mac_set_beacon_filter(struct mt7615_phy *phy,
 	if (err)
 		return err;
 
-	if (phy->n_beacon_vif) {
+	if (phy->n_beacon_vif)
 		vif->driver_flags &= ~IEEE80211_VIF_BEACON_FILTER;
-		mt76_clear(dev, MT_WF_RFCR(ext_phy),
-			   MT_WF_RFCR_DROP_OTHER_BEACON);
-	} else {
+	else
 		vif->driver_flags |= IEEE80211_VIF_BEACON_FILTER;
+
+	/* Drop other BSSs' beacons only while associated, and keep
+	 * phy->rxfilter in sync: mt7615_configure_filter() writes it to
+	 * MT_WF_RFCR as a whole.
+	 */
+	if (enable && !phy->n_beacon_vif) {
+		phy->rxfilter |= MT_WF_RFCR_DROP_OTHER_BEACON;
 		mt76_set(dev, MT_WF_RFCR(ext_phy),
 			 MT_WF_RFCR_DROP_OTHER_BEACON);
+	} else {
+		phy->rxfilter &= ~MT_WF_RFCR_DROP_OTHER_BEACON;
+		mt76_clear(dev, MT_WF_RFCR(ext_phy),
+			   MT_WF_RFCR_DROP_OTHER_BEACON);
 	}
 
 	return 0;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index a7ffb3af9b9a..cc35880bef92 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -255,6 +255,7 @@ static int mt7615_add_interface(struct ieee80211_hw *hw,
 	/* a beaconing vif wants other BSSs' beacons and no runtime PM */
 	if (mt7615_vif_sends_beacons(vif)) {
 		phy->n_beacon_vif++;
+		phy->rxfilter &= ~MT_WF_RFCR_DROP_OTHER_BEACON;
 		mt76_clear(dev, MT_WF_RFCR(ext_phy),
 			   MT_WF_RFCR_DROP_OTHER_BEACON);
 	}
@@ -539,7 +540,8 @@ static void mt7615_configure_filter(struct ieee80211_hw *hw,
 			   MT_WF_RFCR_DROP_UNWANTED_CTL |
 			   MT_WF_RFCR_DROP_STBC_MULTI);
 
-	if (phy->n_beacon_vif || !mt7615_firmware_offload(dev))
+	if (phy->n_beacon_vif || !mt7615_firmware_offload(dev) ||
+	    (*total_flags & (FIF_OTHER_BSS | FIF_BCN_PRBRESP_PROMISC)))
 		phy->rxfilter &= ~MT_WF_RFCR_DROP_OTHER_BEACON;
 
 	MT76_FILTER(OTHER_BSS, MT_WF_RFCR_DROP_OTHER_TIM |

-- 
2.56.1

