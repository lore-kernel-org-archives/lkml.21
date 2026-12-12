Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086379;
	b=c1n1dUE8XVsxvSjCgkAklfnXimz/+Y5R+41nYq02LlNX32/tf2H8hxqPl8i3canbT+Wm
	 frjmjnOJRrXWv5eMvjBdlLvP5EboaLYXBfXryMaJaoGQzRcvF2MWn3PLtD/vqNcnEKOkI
	 6flmmxtFQe2da84Ll89SHlKJSG4i72kn60GKgX6HvCqMvVZxkxFA39cbcS0wXPJ8kSqCk
	 CsLOwNFCVm5bZDohhNFLtZkR9+1ylsoBLJn0P1cz9NgGoJuTTYLns7WggrSRZnNp+Sz55
	 QOPeeJhwLL12W+eEDKwMey6LWPEBW7Q8039yH2H+ojVsFRseQciNNw58SMSYyY1faHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IF7/6eRttocxWeVslAYXJPZTlc9shScApALzz1ZedHo=;
	b=RpaFeydZcksVC2OMeBYIcF0txhpdkszw9D5E/akWk70mtC6XPSI6oNSDD8+/s5+eokr2
	 3qeLvQBfI5OJdTDU6XadcewQeeeS3LZ4v9GSvTWEOkfrq6NxZh/CMSrZaG1rYgJDujCgR
	 YwFPMDq/OYP2EyMlcZ9vGESYfVSrawoiqNi5k7E++0TZe6v1tWg8cH2DcxA1REQKX68Kf
	 zutomXNDdHj916BxYjJOCo+7a4sAlK1EmlqhP+cmGoMfTlSlqB0taej1dVp+TrVeNbN+/
	 FsXQY3RpbSMiU7PIG/J30nbAPzwpUQFOPs4bRJUfB2CGScCptqZ0G8x0pflJovZ7gaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnWFSGBh;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70966606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70966606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnWFSGBh
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so4369896c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086379; x=1797691179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IF7/6eRttocxWeVslAYXJPZTlc9shScApALzz1ZedHo=;
        b=dnWFSGBh8xfHegu/cl2xcKavwqyUxOFao51K9sPYJL4C8IwkajxFFUtPs41bcSLLAN
         Owt5HgGyJH/ZAivHTtCbQL+HjHNLPYgtDEwFi4m0nBLFU4KGAXtoEBYnGQSi3OAn4TkQ
         cU1NdpSMK+XhOJRF15A/YvL4vww6g0Jdu3Ze43Sd3C04C+KjIgIeGH5+E4NCNRUBgDfb
         xU5I5dXPlA5ZJzm5heKFCCEDXRwdj8ttUHP3xQUHmBg3NKPa2bHpDsp+sOvDmcsecBvp
         DZCiEvFaC/t/ifaHHwCmalhI/Z/MhsTjGoMG+XKvOII/WhH160mFx1B4Yn9rKSTbYEF7
         hDIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086379; x=1797691179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IF7/6eRttocxWeVslAYXJPZTlc9shScApALzz1ZedHo=;
        b=uA618iL82T9o1fUz8dod5xdKNntAKl0X7EE+3fI55i5ak6IVyfgvqm+bFMZ1R/U7Dy
         Ff/vS1et4WmB8DLUi8d3lGzDuI+fuDGsAmMYDVz1+ss8N/1N8DDcO6t/yebAymvjqnPR
         J3D4LW4ugD3LreEl7H03mVxVrRgKHUPgLfCWm7X7ifzuILDn/bN3wxl+wGud/lBqiSOQ
         3zkeyO5zOY0Ht5WQH1bOdz9xsWLJybgza5zEmD0LJyLHIaj2a1eAqzf3PxBVM3uvsQy0
         wYRjm/s61rls3FIhorYAwJTi6dqZlbepBUV0Dc1B+tgNz/VAj0qkrd+USB8Ktt7xYCcJ
         gw0A==
X-Forwarded-Encrypted: i=1; AL+hErFiF4EQsqS5uCC5G+xfw1CeYcFhvnpwH7yScQZrvod5ERXPeWBaQTET+bZ8QymQB2dj2zTBZBcrpGr6Vr4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4GL5MtXMExiqmZATccsl2fwvQVdRypkxLLNtfY1h3rKZEcKdZ
	B0fbfpuJ0uookvlRp1nsUa1KqhbSgyTC2U/dXilHGUgU7Q4kEggtUm1X
X-Gm-Gg: AZFdTZeRo+7etE6MFK/Xkkuq0G85Oy94oHNJERIiXMHuttfDdzL23Jd3+KTYW9vW/Re
	XSK1nSrCY1AafSsXXa/qehG3cS+yXiwSEX+WkmABSD7M1D3KaULcehwOF6KE+FcxhmAg47eeVIz
	oq7sWVO19S3intFsgeOQMWcsXDXBOnjMrzLRcjRXAb+t1LCn1Y7yrfO6cO37ipQm94+yJlrImbY
	3SDcJ+jdOwO/kbq0XsTQTdcJEfz43GpZubfaVW9Yf2gR194ssQd/2OfKNlgMJNzjWkn+clMP10I
	kV5Rhx+CE8cICmzyA2nLJmHl1eHSfbLCerqyxxPQkkuW6MNAE/QUTiQ6ExkG438Y3UJyE1u7bj/
	84z8Z5NEMmJT4soHuPr1YDkwkhgNGzTlBH/92G2NNzMqVkvDotxl3QX22jjTH0xfkQKOsCwCBVM
	5THOYCRAIqhBy3AjIS8RrI0oFkZyFIjHjlW4Hyw8MdkupGqBQRP4UlRWpFDAeQbuqXuRSC6hJnH
	NopOzGOMt35SqLTM0UPfZT6mduQThNy1ipSiNhDSIWE4L6guaYqb4qf0L+BuCcXj8GxzucmWWg3
	xwS0s9uzubOTW959c5JMuG28UOPp985lRxtN5s0mUy34zEChtI04X5qxZL4HM/7kb2Y/Pv7i8Qd
	/8aiHELZIV6+GWr+TApa2bgKo
X-Received: by 2002:a05:701b:42cb:20b0:1b6:1ed4:a11 with SMTP id a92af1059eb24-1b6252bc761mr746567c88.28.1797086378434;
        Sat, 12 Dec 2026 06:39:38 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:8c19:41af:a7dc:2265])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm7301275c88.6.2026.12.12.06.39.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 06:39:38 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: chunkeey@googlemail.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] wifi: p54: only accept the known Longbow calibration layout
Date: Sat, 12 Dec 2026 11:39:35 -0300
Message-Id: <20261212143935.59794-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

On Longbow front ends p54_scan() copies one power-limit entry and one
calibration curve entry into the fixed-size scan body, using the
entry_size taken from the EEPROM:

	memcpy(&body->longbow.power_limits, ..., output_limit->entry_size);
	memcpy(&body->longbow.curve_data, ..., curve_data->entry_size);

The _CUSTOM variants of both records take entry_size straight from the
record through p54_convert_db(), and PDR_PRISM_PA_CAL_CURVE_DATA derives
it from points_per_channel. Nothing ties these sizes to the 260 byte
Longbow scan body, so an EEPROM read back from a malicious or broken
device can make the copies run far past the end of the skb and corrupt
the slab as soon as the interface is brought up and a channel is set.

The known Longbow EEPROM (p54spi_eeprom.h) uses 26 byte power-limit
entries and 238 byte curve data entries, without an offset. With those
the copies land in the scan body plus two bytes that are overwritten by
the RSSI data put right after it, which is how the firmware has always
been fed. Rather than changing what p54_scan() sends, reject any other
layout for Longbow while parsing the EEPROM, so existing devices keep
working and nothing larger can reach the copies.

Suggested-by: Christian Lamparter <chunkeey@googlemail.com>
Fixes: 6917f506a03b ("p54: longbow frontend support")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Changes in v2:
    - Validate the Longbow calibration layout in the EEPROM parser instead
      of failing in p54_scan(), as suggested by Christian. v1 compared the
      curve entry against 226 bytes and would have rejected the 238 byte
      entries of the known Longbow EEPROM.
    - v1: https://lore.kernel.org/all/20261211125213.14026-1-joasantonio108@gmail.com/
    
    Found and fixed with the help of an AI assistant; I reviewed the
    analysis and the fix.

 drivers/net/wireless/intersil/p54/eeprom.c | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/net/wireless/intersil/p54/eeprom.c b/drivers/net/wireless/intersil/p54/eeprom.c
index 0475222d54fc1..3f97337e7483b 100644
--- a/drivers/net/wireless/intersil/p54/eeprom.c
+++ b/drivers/net/wireless/intersil/p54/eeprom.c
@@ -732,6 +732,26 @@ static struct p54_cal_database *p54_convert_db(struct pda_custom_wrapper *src,
 	return dst;
 }
 
+/*
+ * p54_scan() copies a whole output limit and curve data entry into the
+ * fixed-size Longbow scan body. Only accept the layout used by the known
+ * Longbow EEPROM (see p54spi_eeprom.h): 26 byte power limit entries and
+ * 238 byte curve data entries, both without an offset.
+ */
+static bool p54_longbow_cal_valid(struct p54_common *priv)
+{
+	const size_t limit_size = sizeof(__le16) +
+		sizeof(struct p54_channel_output_limit_longbow);
+	const size_t curve_size = sizeof(__le16) +
+		sizeof(struct p54_scan_body_longbow) -
+		offsetof(struct p54_scan_body_longbow, curve_data);
+
+	return priv->output_limit->entry_size == limit_size &&
+	       priv->output_limit->offset == 0 &&
+	       priv->curve_data->entry_size == curve_size &&
+	       priv->curve_data->offset == 0;
+}
+
 int p54_parse_eeprom(struct ieee80211_hw *dev, void *eeprom, int len)
 {
 	struct p54_common *priv = dev->priv;
@@ -902,6 +922,14 @@ int p54_parse_eeprom(struct ieee80211_hw *dev, void *eeprom, int len)
 
 	priv->rxhw = synth & PDR_SYNTH_FRONTEND_MASK;
 
+	if (priv->rxhw == PDR_SYNTH_FRONTEND_LONGBOW &&
+	    !p54_longbow_cal_valid(priv)) {
+		wiphy_err(dev->wiphy,
+			  "unexpected longbow calibration data layout!\n");
+		err = -EINVAL;
+		goto err;
+	}
+
 	err = p54_generate_channel_lists(dev);
 	if (err)
 		goto err;
-- 
2.39.5 (Apple Git-154)

