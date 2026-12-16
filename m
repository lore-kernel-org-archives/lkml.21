Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458745;
	b=xIATimQqmAizU0/MY9v8Zu2ylNlWFIbBXr+evFZYKULv1ZovHlB3UDef4XqDHZk3EBNE
	 eoIGEno2WVhk7J06qwpnKJ+lLBh63gdjpMAQDjtm/rgPELF4XvFqqkOqrjmDsQYf15FQJ
	 KIe3dTBpSYRxHqlivKB6eHx51RCKYTy6tTwsD6mTH0u6rDQ5ITeFaq+DjEKNRHt6J9ZTn
	 zYcGWIJmSFGrFniMgIgApgSnUDgCAY+PSW/Xq6Qdc5qrjy8otDMkjJ37Z1EzGBr69YnPt
	 z6Y18LRKlQf6RUdwdQIndCF+dcjgU9p0VKXl0xZEy6hDizs7shCEDu03gpcFnvIPeJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tVntm44O7ScqBuTx/KdKp1/PDvRTaRwb9oUdRN48ZwI=;
	b=LEnJNdqSdlNcp34LAYM+NzaHZH2llPcPrVG3pwv4kgJ/O5YEd3Y25xQxUSojeJ+65Tt6
	 ILG5iy1UTzrWX/q1l6FeluckE5k2rnV3fPAdwJmfSrTBJnUL5vokES6qtSnwdxTGOWyQY
	 T9EE8BA0WVkQGp0eIQN72trlL4jpLGbtJobwTeKWhKsr/LccaoVEgQ4C4nr2xvBQSqzFL
	 W9DXdcAlFqOEJJ7ccXPb8aUjVnAD2jo43AbcD4lIJz57L+7e6RF/NffkntzDOAZXc736O
	 nmCP8OSKw8aw6/m587xhyE6c86SgZdrT12W3e+ES9sGEPviYoeIEGLB570bAodJHM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMqH0w3w;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC848606A689
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC848606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMqH0w3w
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c560b2eaa55so19338166b.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458743; x=1798063543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVntm44O7ScqBuTx/KdKp1/PDvRTaRwb9oUdRN48ZwI=;
        b=PMqH0w3wMFw3oEywmODfWG1iWUqkl2kSxNx43ccb6yiFXsIEdHxQUhPiA46QSXe/W6
         ljvREPWx3ZRHHQijxL/p4ce7z1wV7ayEi2VOs+GetjmUjpKn80VVFFzw3WyrXtEpyXC9
         7pEIbtgrRmfkjZhOQKJSog+gLy5Xa0q3sbP6S/a8v6tvegPIjymiUcXVoEVGdiUZL0xl
         usK44cErH5xEs0ez+2cFp1xxtuUVBmWVbL7x/ezSUzTa/aIM/mLYCLSdXLHPVfJG8caD
         TzrqJODewiRXeuHHREpSPjJv16alk4GU7GUj7KVlv53Q8BfsKQmH9lD8TC7oX+/i20cO
         tGkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458743; x=1798063543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tVntm44O7ScqBuTx/KdKp1/PDvRTaRwb9oUdRN48ZwI=;
        b=kYmdU3xYT2aN094JSuBdXBsnim/G5DMNoO7xJW6w+P8Tq27GKyqGxOdDNeAtm8lj9m
         R/hmzNF9rTTL+o67gyzZ1E4CAvd66CvaYTGEwhgxO7y+pZ7AcJ0gcM0XQwByImi1k9xR
         qPAuvUWLhB+Q2oJYfr27csCFGKf05Z8Vj7jdEP9XzcCyoJNsWdY7cOOXEuQeSKcajHTu
         KVxgjb7NODHjPoAyVv7L4fw+Rk58F76sO33r5kROmfRLuKhDDmwwImt09PFgU4nKVaZL
         AlmbbCI+li+1Hg4SnYz5umfThtfiHPaa3BCnBKnQckY1wcytDIVoCZdJ1NoBKBzTH5Jf
         0S6Q==
X-Forwarded-Encrypted: i=1; AL+hErFoOS0mVEVOI0lguumMMzYn5Zpul/5ViMTxW/bnhSPJzyKhlWsjayN0Ddu45Bg68z7QHoz0RvDOcmJHCJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5NbwbJ0udMTiZm8djQxYeMpdgQpicCObcQd9Swg7YsCYjx8iA
	IS4L7ZglzyPWH21hZT9WIcLgWYicG7zQbGVb7LVq3jNKIuv/wCUJ5tWZ
X-Gm-Gg: AZFdTZfwVlUJETa6WW1rlhWGadOPnRCEguRCbscL0MP7ZD1SUdAtQ2gitFQn0rf9D3g
	TkPjFL9MKsr9folvoxvoDodTIa0IxPBUZmhnI/2twc6tFs9p3LVehSDVpUQAP7pQCbqgufkZXTh
	nidzZZnwzegLVCHKdJzfIBLloybIbDMqyfS8OAUN+y2lMfEG8RG6dmbrLiIE81i87knaTBVm+2d
	TOOJ7grHTmRweUJgfEV3CwAQe2ILIF1wbCNjvtk8D5dN7jrWrVZCJ8Uo/yuHL+dWymwv3VwnpZq
	Cvx4OhpvL0lKu9jgNuysEo1a5eDWTgzXjvS+GX06Ucc0nfCH3UgzQPhJpa7rEXTpItkAJGE0qCC
	mYej33ZwFr0aNhYiHrYD16IXPN6AXqieIUFv7xyyayaFJrHhf5O4G2M/NBRZpXKvch17zxF8ecs
	UEEMGamOOCPu8vg9Ka9TBcH3fAs1UQxJgfNToWCNh/NiODHwPt2QatR5mvupTtW+qWUvaE/wOAL
	xDcYpVX3VPSq946CnYj7tnjNDq8cjcnWthxrB+Tt84PT+zqQjZAN0+FW1/udf+6lR1cbqJPJj5o
	PAp3YjhyboY0WBFUTs7EZi+/BWMyypybeL1Tc6MRB7MLaAtKImKOOLI01ttrhsj6FbsyJA==
X-Received: by 2002:a17:907:c21:b0:c33:ca5e:8ddb with SMTP id a640c23a62f3a-c56751e2d8cmr255929166b.28.1797458743396;
        Wed, 16 Dec 2026 14:05:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecef67sm116984766b.50.2026.12.16.14.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:43 -0800 (PST)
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
Subject: [PATCH net-next v3 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed, 16 Dec 2026 23:05:34 +0100
Message-ID: <20261216220536.320251-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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
BCM47xx GPIO is marked active low to keep its behaviour. Use the
cansleep variant, the GPIO can be on an expander. Errors from the DT
lookup are returned now, so -EPROBE_DEFER works. On BCM47xx only
-EPROBE_DEFER is returned, like before; other request errors and a
missing GPIO mean no reset GPIO, so these boards still probe.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 19 +++++++++----------
 drivers/net/dsa/b53/b53_priv.h   | 15 +++++++++++----
 2 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..4ba1b0dab1d1 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1020,16 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
 {
 	struct gpio_desc *gpio = dev->reset_gpio;
 
-	if (IS_ERR(gpio))
+	if (!gpio)
 		return;
 
-	/* Reset sequence: RESET low(50ms)->high(20ms)
-	 */
-	gpiod_set_value(gpio, 0);
-	mdelay(50);
+	/* Reset sequence: assert (50ms) -> deassert (20ms) */
+	gpiod_set_value_cansleep(gpio, 1);
+	msleep(50);
 
-	gpiod_set_value(gpio, 1);
-	mdelay(20);
+	gpiod_set_value_cansleep(gpio, 0);
+	msleep(20);
 
 	dev->current_page = 0xff;
 }
@@ -3363,9 +3362,9 @@ static int b53_switch_init(struct b53_device *dev)
 		return -ENOMEM;
 
 	dev->reset_gpio = b53_switch_get_reset_gpio(dev);
-
-	if (PTR_ERR(dev->reset_gpio) == -EPROBE_DEFER)
-		return -EPROBE_DEFER;
+	if (IS_ERR(dev->reset_gpio))
+		return dev_err_probe(dev->dev, PTR_ERR(dev->reset_gpio),
+				     "failed to get reset GPIO\n");
 
 	return 0;
 }
diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
index df00a5ae46c9..c329411dbb28 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -476,6 +476,7 @@ static inline void b53_arl_search_read(struct b53_device *dev, u8 idx,
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
 	enum bcm47xx_board board = bcm47xx_board_get();
+	struct gpio_desc *desc;
 	int gpio, ret;
 
 	switch (board) {
@@ -488,19 +489,25 @@ static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev
 	}
 
 	if (!gpio_is_valid(gpio))
-		return ERR_PTR(-EINVAL);
+		return NULL;
 
 	ret = devm_gpio_request_one(dev->dev, gpio,
 				    GPIOF_OUT_INIT_HIGH, "robo_reset");
-	if (ret)
+	/* like before, only a deferral is fatal, else go on without reset */
+	if (ret == -EPROBE_DEFER)
 		return ERR_PTR(ret);
+	if (ret)
+		return NULL;
+
+	desc = gpio_to_desc(gpio);
+	gpiod_toggle_active_low(desc);
 
-	return gpio_to_desc(gpio);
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

