Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520658;
	b=T2ks1JTlxKpE9DpEuFYXG1mDeHw201EuvqGs8D1I3CF3uq19Vga+/8xWYpvf4ytRysQn
	 GqIGuZnwND7prMXw4M8u9tnbG3mNWEG1+4EqDz9+1dn6wmU+CtO3fvmr4hP36YMpkkokw
	 N+YQt0w6H2pyp7NeGqNF9Z9VRTQlbND0aqG5HxfIEN0DyMkoAsr+qhBubJtgo5Lzygl8E
	 ykQ8il/05I3XIDvfunnmaa1Up95ueMOWDQEH4h2Z56B28O2cGIph3+0tVPPtE/5fnVh+/
	 J41nLqEr3nIjgqDxblgr1jiJqlW2DD2/vqR4HNgZtTnfF2NlkajJ5/I4CvC9PgViukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nDgaZ1i2mDwtZtAQ9hbKeQc0uiL1cyw2r6VhyVoAs3g=;
	b=hQjytzLnTwjJV+gGxIUkkh0ArOS6TwW6WXuQf71uYMSfnsV2Ih6kI5dd0nWKEkaQwI33
	 rupW8VGpwapyOwpbgRmGjv7fUOnxpesjQK8K/b/eSHTGVcux+efz/r/kbMO0eFalkuiio
	 UTrSPOKZx29K/PxbBcr7ozIVVpemTYlx/6jfsXx2/oK/nWHpmEnBKdepVdZRSQcLCUelo
	 5TGtz0KC5oxEMCFzR9+g/zM75ue6VNFknbhWJ9K/o/0PRS/Ibmm+hxy2kJ+hd3+5ymmwh
	 DyPfvebzwxGl6BX3v2IEVtoohxZBDjA5neLr0hwJlzG6Jjy+ChVY4QyYnJrIKZzujJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPsSQRww;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C05B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C05B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPsSQRww
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3c3d6b90f8eso28484221fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798520655; x=1799125455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nDgaZ1i2mDwtZtAQ9hbKeQc0uiL1cyw2r6VhyVoAs3g=;
        b=vPsSQRwwpqX6RwGqX+KBeBuLzBGA39PmHud82MICxERhoP7nXiA2GDvwriwdlmRkCQ
         xVYBf3jx8mH+/CRKYbXcUkggCvUT1F3j9yi+fQgYsIKa8lBDMdm12s3GoYt/2D3am3lB
         ZMFk+nH4J1b7rOIy6bSvs2FGxyikxE9tdWSLYwm4chriU3cb7UujSXSauyiDzvszXa54
         YnLn9sPympE0Da1Dg792kybk/tSU7YOdTygmLMXAN36mrRonD22SsHMfJalN3eyBR6qG
         ewMzuZmfNdbuSCFcpBAK2R94QXRHcD+q9HX9G+rV3pnnZigjsXqFC3pizVz/6u2HT6UH
         GO8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798520655; x=1799125455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nDgaZ1i2mDwtZtAQ9hbKeQc0uiL1cyw2r6VhyVoAs3g=;
        b=gOxKejvlEaP4UeqkExCld52R3ZTS5XqpbA7SuvFWLHxnecGm0thZ3HKYfbXFO78jra
         4/TuFkdRihBZ7EFw5XNC6mC5PKJqnxSLQ2QM7h6pO+i0Qj2aZr5ZkZiepDtCQAqq5Ru1
         glgPv/HnOPw9PAWjBp+3PQ1ZduVv8rpJy9T3h+3G2riTwGAH5sA/XA4hj3EJjjZnBDn2
         WW3Oovq1ky9pjBHtwqKGVlnv8V4A8N2V1R6FZB7cRXYCReoF/DVoZoYicxLe/SB8aHZn
         /9AazVN8LZiOFKLGEN4PfY7RwVSZA1eY3ezf6YAeVffFPmcf7NlUqDHbUx8Igc/QN7g4
         ffbw==
X-Forwarded-Encrypted: i=1; AL+hErE2GmlNPCKy0CBbhi8o0xhtkOP02J/lqkSegBWCpEgd2ny/9HJog0ut7QpbEp3KrTYuBHU15fqV7eUVjt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+NoHWmaIeNXGGE2l3+RL6u8vPRaAZz/wTs/ibd7zLVthUvp/c
	WKS7Gq+ipGcrPxBtVjeEw8w+O//wnOhH2ZzD2Doko7Ho4vgJ1x/HKEwN0otK1Qt3
X-Gm-Gg: AZFdTZfn7EzKh2J5DVoBXjlrZMi7NBj3wUqFfrwwslWEOdNdH4gX/jvaiEgWYwrZVzK
	7PUic9Ohkr8P+h/iNLFst4iy2ujeNJaUTuDF4c4bn+YjK9uTqBjOvLGYnNqb4cmHzS96WcyfqlC
	ob7BYviBKA5gfy/546iYdi9If8MZ+42gPOyLeKL4SLFgdXokAVEp3uVtNFdfN+zpfcn55edi95D
	KW7/HFKCl4ss4eo+x1Z58YJYXZGQfVx/9t2D0N+XKYXf/FOJYez4Ca+vpusTm3jP71GXgF8K/mE
	mY6wpUJEuDJHfNzq+IPktCDsh5ZIEKVN+wNDSe4V/gTnjR3EZFoGN5y6LLZHncs9QKndhe6qy71
	AXhU1/SbkyBcihmgt/KzbV+IzLYIPnBwutmUDem5K+XzcJ8+xcxZHka/OmgpX61b6CRPYH5O+uN
	pIvQMzQNOsIZvltGKcMcsAMuJCvPQU/jitTKZowCG5fyIeQWnogR6xPiRSnYZDvAOXvAhuxQzgP
	E+xouz7v093lZCV2rQHSPiO4gdwa/p+B6+36miGPEX/jmbkZLoBCQ5YuLQ6RBHwvFJWlXVm+gJN
	BFwKY2q0tnNVdj7MzymCClQwRX4XTfImP6g4zepSfuHCfQ3PM+CI7I2nqitCGJUlKrg=
X-Received: by 2002:a05:6512:ad5:b0:5c5:dbc5:e89b with SMTP id 2adb3069b0e04-5c5dbc5ed85mr3897908e87.21.1798520655158;
        Mon, 28 Dec 2026 21:04:15 -0800 (PST)
Received: from localhost ([185.169.100.78])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d8c376f4sm2743368e87.28.2026.12.28.21.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:04:14 -0800 (PST)
From: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rtw-next] wifi: rtlwifi: rtl8192ee: report the HT rate and bandwidth of received frames
Date: Tue, 29 Dec 2026 08:04:12 +0300
Message-ID: <20261229050412.3056-1-i.t.akhmetshin@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

rtl92ee_rx_query_desc() uses status->is_ht and status->rx_is40mhzpacket,
but nothing sets them for this chip. mac80211 gets every 802.11n frame as a
legacy frame with rate index 0, so the reported RX bitrate is the lowest
one, 1.0 MBit/s, whatever the real rate is.

Derive HT from the rate and take the bandwidth from bits 4-5 of dword 4 of
the RX descriptor. The drivers for RTL8821AE and RTL8723BE read it from the
same place, and so does the descriptor layout in rtl8xxxu. The other
rtlwifi drivers set both fields already.

Tested with an RTL8192EE as a station on a 20 MHz channel (big-endian MIPS,
Linux 6.18 with backported wireless and other rtlwifi changes):
"iw station dump" shows "rx bitrate: 117.0 MBit/s MCS 14". Reception with
40 MHz was not tested. On Linux 7.4 this is compile tested only.

Fixes: b1a3bfc97cd9 ("rtlwifi: rtl8192ee: Move driver from staging to the regular tree")
Signed-off-by: Igor Akhmetshin <i.t.akhmetshin@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c | 3 +++
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h | 5 +++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 658591b..5ea1024 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -352,6 +352,9 @@ bool rtl92ee_rx_query_desc(struct ieee80211_hw *hw,
 	status->isampdu = (bool)(get_rx_desc_paggr(pdesc) == 1);
 	status->timestamp_low = get_rx_desc_tsfl(pdesc);
 	status->is_cck = RTL92EE_RX_HAL_IS_CCK_RATE(status->rate);
+	status->is_ht = status->rate >= DESC_RATEMCS0 &&
+			status->rate <= DESC_RATEMCS15;
+	status->rx_is40mhzpacket = status->is_ht && get_rx_desc_bw(pdesc) == 1;
 
 	status->macid = get_rx_desc_macid(pdesc);
 	if (get_rx_status_desc_pattern_match(pdesc))
diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
index 4c6cf4f..bd51dfe 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.h
@@ -435,6 +435,11 @@ static inline int get_rx_desc_rxmcs(__le32 *__pdesc)
 	return le32_get_bits(*(__pdesc + 3), GENMASK(6, 0));
 }
 
+static inline int get_rx_desc_bw(__le32 *__pdesc)
+{
+	return le32_get_bits(*(__pdesc + 4), GENMASK(5, 4));
+}
+
 static inline int get_rx_status_desc_pattern_match(__le32 *__pdesc)
 {
 	return le32_get_bits(*(__pdesc + 3), BIT(29));
