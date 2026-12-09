Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852167;
	b=SjXeG2JqZVBgAAbl2Nd8yNizZ4qz1IheQ9bFk5KP2VRSuhObSd9AhVrLzMLz6YrhfRu+
	 JioYwPvMoP+NPKp/pNRuxFmDDe7m6msD/MebS8H5TZ5SGNaF+7hwZAMPDOUm+e8H5VIS1
	 B5YAF9IuOL/Pkln79GGBzw1k5EBf0YT1lcfRCC9nKzbouTMLtQvcCDzf1a9te37xN7bEL
	 j0e0uMUKkMdL4qxNmWXhZqq6iNYYXmph6/ZZsnkb9XybbHDsDiiiiMp6lt8Mo/vAPoI4p
	 32nTGvtIxvYLIeRXGou3em2MZlY2Fnc70kFq/VDLj0E5WjV+tTW9g8ohZeaIXygmzMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/apyRcm/L4TmgVNwqOVzGSI0Bo5KjEbieaO5T7yIsn4=;
	b=OoXVyBCiAi2z6F7N/fw+C6f7VD1pCBg8uQbYmL1gULmrYGL4kwzOVmTHiab88kmVbXAP
	 Rd+fDQipFj3JFN+vc8o4i8k9BmlWeaKHob+66YKKEFzZ0PNixAsxLNCjnTZueJewbn/Io
	 0FjZ3xdpkZrBtjFVfMsdiTHcYCRlFwXx8vKOGOpLTPe972duv/sqbzHpbP5gnZ/CPahuY
	 cpu5WTLFfyaaz6n24bAj2BzBkKI8NWX649Hayf9URylGN57DP3Ue8udAdiWnY+Yp7Fmmj
	 0716vPTNzsrI3YJNk31TZoVs+H2QLOaMZ9jaiaTTWQfE/ToghngHAV4N2kji3X6YDEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVcJyMoG;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B503606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B503606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVcJyMoG
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1972460a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852165; x=1797456965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/apyRcm/L4TmgVNwqOVzGSI0Bo5KjEbieaO5T7yIsn4=;
        b=EVcJyMoGTZ5xNnSBfRfaoR1Fw3LVM5wiUghir9YegJTDgbz1YXx98GwEpenpxVowk6
         kJXjgmDCahDTUQeNGBssRCRiG0cGVgI7OmcXZq7KR8bkfQV8yj1jMD5fVDgQc/R04HUS
         F3jEn+BwCOrmLwUBp4UMOS3hr2fFtyLwOAeHa8CpUTlZ1rFAMPBrTcY7CzX5aHZjJW1/
         8pCA6+VDvPl86NgyslPSttWVjlcutdODX5GMR76I14LMo2znIa7kILAuD3hmVWeZKCJr
         3LC2J4Fx9ULVaGRh62cUMpJqO7NquOQOLYHEWDbmnKIjPxXAhuiGFd09hkm6kNz/nvc1
         gEWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852165; x=1797456965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/apyRcm/L4TmgVNwqOVzGSI0Bo5KjEbieaO5T7yIsn4=;
        b=nZS6WPyrami+W1QsjCSCee5S7dpb5b8AgRgwFq3UW1m6MRAVHHBXXoNV2vbr8go5jL
         /1PocYyypPWLQEcktnPsCVSzxd6fttM906iBicowMyqarrZcmoc/PuYakPBnqz3WEbAp
         pxHKNX+7ir8irPZpYDd46yNeeJqnA68EG4v7UgrTppatDWUy3lH9rIJfsLbJJ5rnwzx3
         CtP5URYZrOUx5zn9yzbuhO+e6S9wWjbgsByJBgGX3jk+CgX+owkkX/h4Xt6MqfYnPkE9
         NvE+jhNeMn3ZXlfF7RhEXupuKT1Dsqw+dQ6ZEroZS9rqpX6dyXHWhHZ7D3b3QhH9ChJ0
         NIbA==
X-Forwarded-Encrypted: i=1; AL+hErEBjyvxJUl5h6O1ZI9Rq8JZim8cXqHmQBOXYHHynko+X/zNHGnF3rPiIHvNutMRxPy2U+O8kC1cgVLW62Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uELa6R8Zlr13tevpezGCK9PIhXpMND4bBH5BecDq0spxOyDZKqw
	sdRcxmhGf3iztQPy3LQmVkgl0UpX7Nst/mPPxScwsSmtkqwAMRM+q8JD
X-Gm-Gg: AZFdTZfblJk1pROtkvWcLiATSilNyuSMCausOuXQdoiAku8IxgwkSA8n6aUImpNucpo
	a/QY/64vbmObrlmWiZ2COgnrhbO9hPKu8AvFnfwdrpoorh7+VPKRGBHlifc4HlmkEnudXUTJifQ
	xFT1uM7k1v8uwLANq1VykuX1CEAjqWOcuddRxkWvaToy8AWkWBXNBOkNRq+bXgIjHJ1hUOVhrYB
	m8tFknDb39GZveXfy6qsd9+TNYDTdqLpCBis4yomyx0mktEg2rJKn6wPvwjdw/HV6umUwa86utA
	0uLsrIorESouig5lJsMIfZnkcYUa1az080WLUO9dZoUAReCX9Y++VuIvxN6ro0xrEfvZmwQz82y
	PDw7NBea4VfLPiQhXtcJKLm7AdtDqEPM/XE9ie0v2EBGFg9Uyf6Y8XIqtGWl3xEgTO3WUljCJLQ
	8J2kHgWTU61TiVl6dnW/XdPlzRS/C513kFDIVSmDBPL3PwDR1GG3t/04FxztOohi5Oh/wEkXXM/
	HHwpTmt/9yA+KjfKiuQMIqvMbVlgZzsH1YDGwVuOAZKsrN8h/ZJYtyjdQwNea/iQnPbfdvsXOXq
	ftX7Cg7sqRp0hSQI3qWjF0dv3KA=
X-Received: by 2002:a17:907:3f96:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c5596137ca9mr330691766b.18.1796852164962;
        Wed, 09 Dec 2026 13:36:04 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c73956sm116058066b.65.2026.12.09.13.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:36:04 -0800 (PST)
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
Subject: [PATCH net-next v2 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed,  9 Dec 2026 22:35:38 +0100
Message-ID: <20261209213540.409737-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209213540.409737-1-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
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
cansleep variant, the GPIO can be on an expander. Errors from the
GPIO lookup are returned now, so -EPROBE_DEFER works. On BCM47xx a
missing GPIO now gives NULL instead of -EINVAL, so boards without a
reset GPIO still probe.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 19 +++++++++----------
 drivers/net/dsa/b53/b53_priv.h   | 10 +++++++---
 2 files changed, 16 insertions(+), 13 deletions(-)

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
index df00a5ae46c9..1e5caa6422a2 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -476,6 +476,7 @@ static inline void b53_arl_search_read(struct b53_device *dev, u8 idx,
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
 	enum bcm47xx_board board = bcm47xx_board_get();
+	struct gpio_desc *desc;
 	int gpio, ret;
 
 	switch (board) {
@@ -488,19 +489,22 @@ static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev
 	}
 
 	if (!gpio_is_valid(gpio))
-		return ERR_PTR(-EINVAL);
+		return NULL;
 
 	ret = devm_gpio_request_one(dev->dev, gpio,
 				    GPIOF_OUT_INIT_HIGH, "robo_reset");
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

