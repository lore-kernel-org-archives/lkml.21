Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207677;
	b=jJ9adMaFzrcCXIGCccH9qM79Yck2Hwavo/G5axScNbzGNe/fgpFTZhvznd/gq8Ab0dMk
	 NlEPw9A5zQJ92B1na1A4LHJwW0xtk/fby3rgCVeE5HX1+KdxVnoaWrGjOUxmpuF1BQfKt
	 3DV/q8ZcCGzmxqJiQRu95rccZtCCjbyfACk64jF16euLxfW739IiXnsZVwrs339HvCb0M
	 l/7gWZOh9XAvKkTtKQorfSlXCp5PftVYoUIrCGlm3UXXfmYjcJ3m0udt1zRndckAjTENv
	 SrLfRqABqF1URCQmzzBou4l9HsW5vG5pj/p3SlF2Oii2wyHsdiA/HXvOxjApXbQmikw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
	b=1dwbKGQnUwbaUY+fOj/TRGNKFY+HE3k64AT0F8Xjh/Q9bErS5sXPNtzZsfLTl7pASIgm
	 y30EoDVD9+rXlUnB9cchmyDN9b5X1nhIwhN+N7LGyGJ+dFfKSm6x5QqA1BbpoDrHXMtzM
	 s7oleePbbYz7nKRSpQRbrS34jw8bFYYl9JQAyYH0ZMQwWS4RN5bo3l2hvHrY5aaQsfO7c
	 ztTEddjbJUUf0tgiO7TVSXnGbF25ZxyYqIagofs25pt95hjd5+wa/LLLA05YaAwOQRNJF
	 yiRL+MzEYefLN4yjXOnghtHbMORiYlf71QZbzUIi0TM+u/GoJJDS4eLYYwYrQCqumgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCH5zCiS;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B397F606A6BB
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B397F606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCH5zCiS
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9056799f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207675; x=1796812475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
        b=sCH5zCiSctcNEhJgo6J6+iPfhugspm1F+B/r5dvtiOmsNelR6Ivlh2Zq6vtWkX4ytw
         6ZhwmZZuM/Q1oIsvvZqje/zR6C2C48jmyL27eXwP0VaJmFsCu2aem7t5neSxbBWvVWTf
         ikH31KnXupzqbD/f4tQ3wOC4k/cNE+gsfGvl8AtuSuRzD/VdMRJX62lXujm0Vyi9I4Na
         XySdASiYkeUCCVIktENYUPi8bLChSXSIfbSnyKeSc2epYQDOPAf3/1fl5twVI4mipRkc
         0yGtdIyRTgrzvfZTji2UFD0oTlPDUxfb/WJ/zoqapqpVm6YjR+RFTowxTzJnscFPQUtG
         1ljw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207675; x=1796812475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
        b=QGH7ws3BaxaT+fpgI+Cxb8wPzXmeSQCfk6S/J1x7PZGbGr4hi2krsFqkoq07dZ4YYz
         znauPYNNUOicH8s3sxcMmRnEoDEhN9syRkBIfKpvqldt651L2xic5GWR9FULxlj1LnvK
         WezyP+vjHrYUJ5eleSC2dvM/JLKd+jv5c5Ei692SYrZ2iSoU0C/9HX/Y4EA9bfGeEEaK
         eaDRlndT6kzRqHr2yruhPs7/c4nZ1V03C04IIuEaqFTdFZ2tS0gw6VtdafBZwdrExfVO
         9oBXPY/pfntLlFq4K16rPhnfeZF7PaJmtcXHtQeTGrCMM7w7cVMot3kKeYzyKvDN45/9
         l2zA==
X-Forwarded-Encrypted: i=1; AL+hErHOVPcmgouy5ht6paqP5Sy8jKp+TD207UOHWYQbRwyDxEkAtvRt5kIUQJySWA54CNC9yV4o8N11o5TWWXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TlvGcpuaTaDae7gMVRD53NBRmjBttVyYyeDDlT2Ku4H00PW9X
	XBzp19HgYbfXVHKCvTYy7YqmWi+ge1fNFORq89LzLOE+OFZxUlXbyzYA4EvUzDKK+xs=
X-Gm-Gg: AZFdTZcFZVRPbcDuyWjVUZ5FAnTGGM1xHVd/U6+qxA630Lg+i7hEIgzKG7LQrFbJPye
	a53l2e/xGKl3zXarz/DbzEtue5zW3JS5FPMzFrpSh8+e7texwlw07GZIRyX6IkTDNLVvw+l3X+M
	lGp8f8WfGRaP5L9tte4Zp4BajN1ixc3AyLSDZSc40ndMIooeUzq9fHtC1fXld651YmpgzuM4kq8
	osixV3jjtwdtZdnd1MoQTxwdGpbxY0WnMbkjWHsnXeFfjtOUpV2ptXjis7Tdzd5ZFKUccdgLrUI
	PJuozqBLopGeh6+5u3M9YF0hAlnU+oY7bhc00RUG7KeCS4tnDpLM7GUmWAAN0/sFwDbAGqRgprL
	4malbx+w5XC3wSvrnVc97ju+QQWX4mLkV6F+shDt/fNal4gMBIbs6HhhuTc6E6NnkfoX0geRBAq
	YQ/RHvSPezQzUh6nuRUI6vrW/T5WsGYVGvZF1UlOpe20eW8pHValsxIAlNH4UNqf9+PyK/VBm7q
	wAdr1gV3dxxaNSYNdk8s1ZunyB1FjnDaiabEmT35rRF3Bt/w7QMTV/j2YuE8A2OBpdhBBHjt2DO
	AChSqwQXaQ6whPOkAb/UAyGNjgpT9pRgVMZu8S2f3XOzbjBlcmaHdxvS8SETWewGaeFBMSbZbkW
	jKz+XzS1YxO51v8qmfY/CVGbaUqCitPbm7v85FfK3gMRsJ4hEg5UqL498yYO7oCVKiVcu7OGuom
	w1zaIczlhWFnCav6kUUEj3iWm5Li857VkgYQ8DN8wc4A0zATRuO09fan47rFTL/GA4dQ==
X-Received: by 2002:a05:6000:2c05:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4abb18cbe21mr76892681f8f.26.1796207675037;
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm75374594f8f.1.2026.12.02.02.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 04/12] wifi: cw1200: unwind GPIO interrupt setup on error
Date: Wed,  2 Dec 2026 11:34:23 +0100
Message-ID: <20261202103431.3727508-5-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

If requesting the GPIO interrupt fails, the wake reference and the
card interrupt enables remain set. Drop the wake reference and restore
the original CCCR interrupt-enable byte on the error paths.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 38 ++++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 1894359ee9b4..dda201e69735 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -143,37 +143,35 @@ static irqreturn_t cw1200_gpio_irq(int irq, void *dev_id)
 static int cw1200_request_irq(struct hwbus_priv *self)
 {
 	int ret;
-	u8 cccr;
+	int err;
+	u8 ien;
 
-	cccr = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
-
-	/* Master interrupt enable ... */
-	cccr |= BIT(0);
-
-	/* ... for our function */
-	cccr |= BIT(self->func->num);
+	ien = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
-	sdio_f0_writeb(self->func, cccr, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
+	sdio_f0_writeb(self->func, ien | BIT(0) | BIT(self->func->num),
+		       SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
 	ret = enable_irq_wake(self->pdata->irq);
-	if (WARN_ON(ret))
-		goto err;
+	if (ret)
+		goto restore_ien;
 
 	/* Request the IRQ */
 	ret =  request_threaded_irq(self->pdata->irq, cw1200_gpio_hardirq,
 				    cw1200_gpio_irq,
 				    IRQF_TRIGGER_HIGH | IRQF_ONESHOT,
 				    "cw1200_wlan_irq", self);
-	if (WARN_ON(ret))
-		goto err;
-
-	return 0;
+	if (!ret)
+		return 0;
 
-err:
+	disable_irq_wake(self->pdata->irq);
+restore_ien:
+	sdio_f0_writeb(self->func, ien, SDIO_CCCR_IENx, &err);
+	if (err)
+		dev_warn(&self->func->dev, "cannot restore interrupt enables: %d\n", err);
 	return ret;
 }
 
-- 
2.56.1

