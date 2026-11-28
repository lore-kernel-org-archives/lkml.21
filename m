Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908724;
	b=Bnvdl+oAAJwENEBKapKhCzrzqx//Foc/khh3avuq2P5xqNarZGXEyDizaQnvYBYGCLkd
	 8jf9tiwPAeqHQRsNPoif9y1sw49sjryi8nkdFhbPEuw7TWriZsKT/Tx3uknJ39W69lfXo
	 itKTY2/2zaqUIZLFZPNgvzVcDT+KHbG7ZDaPisSq8fm7auJKhbm3yR9HQzHLmrBY9L700
	 uYmwfMgUphdG8XEqe6bSJBGoRuM88z3TvxW3VL57CiFYpTcegN5oOzEa7wRNYRjNtqH6m
	 4Rp6Kms+ai4ZdIp4s55unEvd9Ry7GlrS9oq99k4layQ9mxBS+Wz/SmpETXhfQ/XfOrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OUju9Binhy8Gx3J8XxfCkVDeyQWuybbyu5NCXurNXYA=;
	b=xSEmizOa006vuF7Rqyti0/eQDm/H7JEMCFCOHihtP5zieZ8On2P+1KI/Cz+oFW3RRxoD
	 w/qsOFcwTjg7eLb7xWm9c5f712WNk2OxZPG7iZax8qm74ggOdztcZuceBqfkPpJVzHCBJ
	 d3bY71T/c0+ktyjVcrShRjUBCasXiqWxC9fdIbt8L8byn6FXN9Ch3/b1mXEE+KM0kTOh1
	 CSyXTbYUldbJhcJZK64EjwL/2hYD9eSfzmZZtfEDQq+C4q+eGRqd2MPNEa1VzYe20A9Jr
	 2oKT/1id6PDzC+su0lzP9ivyAXKvDBwh3hgx1cgYmkqVQ6sMQ4DX3pcd6jd9A37uEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lnxiu6TQ;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585BE606A333
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585BE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lnxiu6TQ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so5777009f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908723; x=1796513523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUju9Binhy8Gx3J8XxfCkVDeyQWuybbyu5NCXurNXYA=;
        b=Lnxiu6TQJI0rmiK+L9qUqeBWAqodf7g8DMjy4xK4x2z6AhWSDyLIwF1BoUspXHrTPs
         kLhAlItK1CC0LgUIut9b4ai5rLDh00u2DBmw3n0M9+hv/QkxrYqzY/4/hSyVfzYJA29x
         MknlR8nLXBKf+tBzmoYlTuq0LFResvYZBh0yyGIMowVJl98CFxMX4W8CyB6VMSnNU71P
         fSseE8zHs4xFjSNHutDXYL6L2nh0+453rpRA1TUAv7VPyX7Or00e0iTsfuj0OS2YW5sb
         5x2bmEKh/scdEo3egbbYg7DA/JCeTLMn52Zly11iunjr3z2fskBUd0SpBXmw7pROetzh
         XZvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908723; x=1796513523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OUju9Binhy8Gx3J8XxfCkVDeyQWuybbyu5NCXurNXYA=;
        b=ZUnLqOANxnFyHXcIdJwJSS4av0E/+sq7VKyz0Tlz45aEV71GvTOuHjduMwsFZZ7m1c
         W2eGBPqeHDmeewWi5bcH9Ll7IwmWxcNc9os5aMiddYalUOJBvZwoy2f5riLoGWmIwH6y
         j7eROUQzaPL47yQxM8TXaJ0MVaGKtisMlR1qUu/cqV/wloqIUSVvS6tfZ+GMqhJ8bSkJ
         RJkjEa8+Nqwf1qoGb/LrmwkldXqoBfUzDcKxWJn11TalKLwK3mf6FUl8DhHHFER7HMR8
         r0r/kbBT3tsvojkVJIZIQyeU4Nvr0N7tDYtoakMhtOvNi6nW38f2XF6cw0SK1Li7n04t
         HHGQ==
X-Forwarded-Encrypted: i=1; AL+hErH9ymgW2NBtgVM/V5MQCO4MCbZvVT6juUuwv+qfcFE6XpineT3jwR8Xj+gx7TDxShFIyZYIJZMSOsb4oEU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mwLJpTi4zu6w7TECWVBMlHs/40ngTHakUNCIzYZiX1FnPeE5R
	I2EPU3a5sZy/SgZcKfntpX3tDbEURUmQ3fvvaIeiQnDFEQhxVfi8+2kp
X-Gm-Gg: AZFdTZcMdXCgVooTRSodEXDTK7qdtm7wjSRjyud63ZlMVvRmC0k1LtPrJQRbSJ9d2tE
	P0mV/7mJi6ErT7hQJUtf+JZ2C5GmGnu+KntFevpdzWMnHASfndqON+mQS4Q3Lj++pM8FS1UU3IJ
	kBCwUlG+m1qiyj8WKenu2Cjp1X8N9UIZBwGy33cpa6fQbkzNrYzwEulj0QWZMlTgKK1GO9e9xax
	S5I0ReeDEMCQuxjGa+nasx4IPNEMqnXjaYk5XmYFfZU1hmiN1JenGDQItdHPjLOVJuPHJt4TCJO
	Ap46UtRzNpc3p92JpG7DfXhXdadMyHsgmctFumjDZcyRkHDLrXyL9fCaE7Fvh45SGcRuhxQwTjK
	mnbvHrvOqlGCKrO5tcmJmqDmMqu5Dqpy48dz2G2ys4oS1aa4einyv7bkQPulBsgc+KN5CS6DVIS
	0S3CaFAYt6iBCNvXa+fjCb4R8ds7RC2j/343IB5Z3FrH1E4d6IuDGaGqhwbllPP5ums1wtBNdhd
	qBCevJJm0p0x+PxJysbWZxYPcz5OZqqZSHcN+MgDq9tS3S2LmQSKHwWkynkoulAhvbqpEDusc7D
	8x64WJZd7SWrWbQQ84lSE7hZcKAp16fp6iAUkqw2cluNswCt4JSm8jRTY7vWuxIsxMLSolBqkdY
	=
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr59301783f8f.19.1795908722654;
        Sat, 28 Nov 2026 15:32:02 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm10540130f8f.53.2026.11.28.15.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:32:01 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH ath-next 1/3] wifi: wcn36xx: set RX decryption flags only on encrypted data frames
Date: Sun, 29 Nov 2026 02:31:55 +0300
Message-ID: <20261128233157.966718-2-vlwwwwww@gmail.com>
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

wcn36xx_rx_skb() unconditionally sets RX_FLAG_IV_STRIPPED,
RX_FLAG_MMIC_STRIPPED, and RX_FLAG_DECRYPTED on every received frame,
regardless of whether hardware decryption actually took place.

This causes two issues:
- Management frames (which WCNSS firmware delivers untouched with
  bd->dpu_ne == 1 when rmf == 0) are falsely marked as decrypted,
  preventing mac80211 from performing software decryption/MIC
  verification on robust management frames and bypassing
  ieee80211_drop_unencrypted_mgmt().
- Unencrypted data frames such as 4-way handshake EAPOL frames
  (fc 0x0288), where WCN3620 hardware leaves bd->dpu_ne == 0, are
  falsely reported as decrypted and bypass ieee80211_drop_unencrypted().

Only set the hardware decryption flags when bd->dpu_ne is clear, the
frame is not a management frame, and IEEE80211_FCTL_PROTECTED is set in
the 802.11 header (verified on WCN3620 that hardware preserves the
Protected bit on both CCMP and TKIP hardware-decrypted data frames).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/net/wireless/ath/wcn36xx/txrx.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/wcn36xx/txrx.c b/drivers/net/wireless/ath/wcn36xx/txrx.c
index 882699879..a554c59de 100644
--- a/drivers/net/wireless/ath/wcn36xx/txrx.c
+++ b/drivers/net/wireless/ath/wcn36xx/txrx.c
@@ -355,9 +355,11 @@ int wcn36xx_rx_skb(struct wcn36xx *wcn, struct sk_buff *skb)
 	status.antenna = 1;
 	status.flag = 0;
 	status.rx_flags = 0;
-	status.flag |= RX_FLAG_IV_STRIPPED |
-		       RX_FLAG_MMIC_STRIPPED |
-		       RX_FLAG_DECRYPTED;
+	if (!bd->dpu_ne && !ieee80211_is_mgmt(hdr->frame_control) &&
+	    ieee80211_has_protected(hdr->frame_control))
+		status.flag |= RX_FLAG_IV_STRIPPED |
+			       RX_FLAG_MMIC_STRIPPED |
+			       RX_FLAG_DECRYPTED;
 
 	wcn36xx_dbg(WCN36XX_DBG_RX, "status.flags=%x\n", status.flag);
 
-- 
2.43.0

