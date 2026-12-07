Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681648;
	b=OEGn+BTEmtNU8BoAEv+an1KQ+IEbxQCrX36wAVjJTQIRjxt2c1f89DTOvAV25HVHFb13
	 RKpxxnGS03ntC4kVEo3h7jnXALPT0jdUXveXFsZZMgniFMHIAsAWWsv8oWO/uhp+3lb6Q
	 wcX9vxe0xSt2SNq5gl9TGHSntaBFmH0tm+0VMsvB0tUE8ALWch3hEvJDfDMdKcLo/Pmgr
	 6A2iodlD+tZCvE59Uc2u8955JmGkSx/6qIHGSCyWLiTD2DLeOv/MIFWZ/tPoKqNXcSksh
	 wWcF2NHRShbMGv3Qym2ryVPNpKBPE55C997ymMQleicZyEQ7ABinN2hMpC020Ke4mDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fcDr4gl9iiYpr4e6dxgJcYlLHGP+/c6k+djuORX3VG0=;
	b=5CM69qGvYOwVm9NaKdUnhdd4MVxNPI4rUQhUSk1ddVXlDF2E+h3/DhMq3Fwx7KDtPVoA
	 GbzIQvy3kAgZDRol9s0dtKzWcA9O9dbH3BbcwETnky1n7r5rwuKxW+OeO7aCiWm6sgJUf
	 A7KSjCcd0KJqaLCQs7Zvejpgj8TCSZ0PVxBKKsYdv+qKNawrwS7h+t+a9FhKY/v5ImdT8
	 Fz/6C4TTDHkhHpQKlo5nYBk2RcoInQIH+dXLy0fTrkl46V36USSuGfCiF63nEHcpsUKi0
	 hjEiwaVUkFufKynN+lI4Jymllo1ZfaQvAH5b/G8wJSQvEXJX7aIx6Tz3i2Na1/dbh0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5ZCaEnd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD39606A6AD
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD39606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5ZCaEnd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so3061913f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681646; x=1797286446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcDr4gl9iiYpr4e6dxgJcYlLHGP+/c6k+djuORX3VG0=;
        b=Y5ZCaEnd2VyTRjSbIqSZIiD9KojUG5+opSLxEkNWUsLcYY7V1tI8WbKg0JtFESN2ot
         +zvO8HSa9DW6DqNiYLrhqThkQdAedhuYRpi+BUvGWXyeVyheiU0gP59loiRHCYY8hlXE
         CsdA/eQVuSC98XtqrAe0NF9cs+2Z51A96DB+mf32PRdgOGKc37bGi0aDRXCNWjaS1YjQ
         gsY5PuRHkAckP0SlcDS45xVkkNdI5Ksowk4ChLqy5yj3cKcHNexYDfegaNvw1Yq8hQZa
         BQB+sz5ZJfoPlgA6CaIuGD/BOajSHZZtULAySlaxcI/k3pvLgAxtk4hDQxHyqZVleErN
         N9bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681646; x=1797286446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcDr4gl9iiYpr4e6dxgJcYlLHGP+/c6k+djuORX3VG0=;
        b=CGYuR5YvP0McOegwRvQqBcYbd5omWeUrhSt7cnGFTe1DPo9qB+AKcGFGdlGY7+97kY
         hr/4niYOjd21Z7aEhviL4JSBWa5Oa60cFqVEw/Rdc1Q4Ri6nmj7jv8swXG8kGqO56zLS
         03W/0hBqynTk7Fa2zC9M01+vS03Aw6/GJYf/SeThjwdzgtXMXsanrz0dh8rWe0etdRIw
         3ds5bKLHsKI2BCMFF0jFiNdwCI6y1uUlB1WDRb/vDZ1PFG2bt4gY2iYJ46RNYR/2WoX/
         sZ5X7q3+1PXx2KyVq5opGRr9lHv+vtGAyvlxAnikLBt3xn1Ybn7LncHt0zLoQJO6O/if
         CPHg==
X-Forwarded-Encrypted: i=1; AL+hErHeWByUSbiw726stapQ0KSNhVyVo/szI7C93x0f08XdGiVVoyrbApo6rjIJKMtP4ZkGZWh2CDulBRgHwR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LTWS1bt1MeTBJiA0Ex65J+PGRP+Kgh9A5D21CTuPkXrTnp5ai
	AloSlqCyYRQK1WAxXY/0UgkYUpXuuhQ+dH2/OJEFxYXE4/kVuz1Cnvky
X-Gm-Gg: AZFdTZflp5ZPbGySZr4HGyWBEJGxfTWqZOy6Slx257dZRqUqD9oTqWRq49/IZq9rO4t
	c0eAkXtFQ0oAGO83WEMt9CGE9JC3nmHWyPqzluD7xNxBH/tUX4wQ3WvEsNDuQXNORcMUG3fO/8T
	/8sUv+IKMl4lxt6fO9KCDAcbEqxuQX9SqS+VD3rhtypJCOyf0w2EDAAAn8nVFipgtAUAMFSy5CO
	+HwwtZNg43wLIvTjV4BaeXI8FxwRfPTlR4KgfNPCzTBx29vCpYzCW/EqOgnKo9UeHz+se+i52l1
	3XDWJSB27vYPfWUbKMfErXzV2hHcVVkW9yufurjIcSLb5onSg9qfWu6RHL8WI5PMjnO6i/ETWGb
	GGkAoKJpHkxCtyW7gCABawg3kGzXRWg/pEGeJH8RnpTgqB6hCsSQqr0AlUJXiQ3JwE2vIPrPkp6
	2ixw17aPg5Q+oi1b/Gvse2TsuGjFgY4GJUmipsA0ljVYjQbvnSrQMfLvKTGc1F7cqTCGpd9/1ij
	NIKK+A1qKFcyuTodjENy4KBa3xe4U5Uxyb2oNDSv1vFZAsgmP2TFOzkdOrHhPmbjVF+xsgbNXIb
	mPyRtbAfY+Def/ygidyuV7/TSAY=
X-Received: by 2002:a05:600c:1d15:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bbeb8cfb96mr251268785e9.32.1796681645602;
        Mon, 07 Dec 2026 14:14:05 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06b4de3asm19919285e9.0.2026.12.07.14.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:05 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Mon,  7 Dec 2026 23:13:50 +0100
Message-ID: <20261207221352.64396-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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

The reset GPIO is only known on BCM47xx, from NVRAM. Read it from
"reset-gpios" on all other platforms.

Use logical values for reset, so DT can give the polarity. The
BCM47xx GPIO is marked active low to keep its behaviour.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 6 +++---
 drivers/net/dsa/b53/b53_priv.h   | 8 ++++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..8db025195218 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1020,15 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
 {
 	struct gpio_desc *gpio = dev->reset_gpio;
 
-	if (IS_ERR(gpio))
+	if (IS_ERR_OR_NULL(gpio))
 		return;
 
 	/* Reset sequence: RESET low(50ms)->high(20ms)
 	 */
-	gpiod_set_value(gpio, 0);
+	gpiod_set_value(gpio, 1);
 	mdelay(50);
 
-	gpiod_set_value(gpio, 1);
+	gpiod_set_value(gpio, 0);
 	mdelay(20);
 
 	dev->current_page = 0xff;
diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
index df00a5ae46c9..c407f1ce5f87 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -476,6 +476,7 @@ static inline void b53_arl_search_read(struct b53_device *dev, u8 idx,
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
 	enum bcm47xx_board board = bcm47xx_board_get();
+	struct gpio_desc *desc;
 	int gpio, ret;
 
 	switch (board) {
@@ -495,12 +496,15 @@ static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev
 	if (ret)
 		return ERR_PTR(ret);
 
-	return gpio_to_desc(gpio);
+	desc = gpio_to_desc(gpio);
+	gpiod_toggle_active_low(desc);
+
+	return desc;
 }
 #else
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
-	return ERR_PTR(-ENODEV);
+	return devm_gpiod_get_optional(dev->dev, "reset", GPIOD_OUT_LOW);
 }
 #endif
 
-- 
2.56.1

