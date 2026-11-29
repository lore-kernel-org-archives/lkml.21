Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972791;
	b=lQitGDZU5/xmmTAxeEZhBweoofwQdMLcM9kSIZZ1TBjdCPQ8SrQ7D5yjZCOps6qhz7ce
	 D8/dvB0QUniVqCdJC8qP7+ifZgoqEtNje14sgLX+xKts2nQPnuBdhLjz7yX8Ko6BAZM35
	 vOE0BsC1K9NLzM9TxXGQcE8xSHAfd4SbDUoyOCTNCfYwtzbKdHeKYxhe+mJqpzQWuEhON
	 KltpoUtyWpPhAGi9jALuIhqQy+eO2j/SEy3+4b9W3YKx1xb6Izq7m3P6iUHyl47YlOO2D
	 vHoaKgU+V74+8ysUgRj+mcARonu38072Q4idG93NqlTrLf1mblal7R6aa2xTcMwk5rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972791;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=BYdMmzZbLo/UpYh37YgVC/A25wb2UzkM40QjNCey8io=;
	b=IQN2ag7k18juqq+rYRS4RhTxoM82IVdWfB/ZgNqRY7YP26hu88s/zXbBOwroABcGGT8t
	 ZUDpUNenov2LYuNUnz9DUjv/7Fj4FtaU8UiGV89BZTSDmc6XBGlx07yOcNYy/dGbr1Ctc
	 k+UNghF1HGvFRuz5FZ+TMhp39hz8PKvEvVw3R062sX936Hk4LhMFuvJnvcLHYQFI5viu3
	 zgM5+kWmmSpArdZUT3YsGmI2hkq9bvWF50Z7KI+rdZEx6EQVyFML1q3RK4/J6sohpYkE3
	 hZODupWEhQie6KsayHEjHjc/B3n5TkqpF8mXOdwacasLBz5qbm8DRl4eoQT0qUPe1yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=OaVtsvY2;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C56606A31C;
	Sun, 29 Nov 2026 17:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C56606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=OaVtsvY2
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jcv644B3jzMlD7;
	Sun, 29 Nov 2026 18:19:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795972780;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BYdMmzZbLo/UpYh37YgVC/A25wb2UzkM40QjNCey8io=;
	b=OaVtsvY2YsdoR9YP/AD8fUQZKERel5Dfc4o4gA1n9Co+1CRmZIgmc06Ok30pJk20f3Jjfs
	7pebqg3ur64BWp7/wOu5rePKkmeAm4M4/Kya1T9C0rnQzWOPpCzHzQLKFagy5vO5BwNduF
	+MukUMFxykR0CQz6y2fa4yVWN7FdQfMsi/Wrbq4XP8M+IQ2GZDDXWfT1Ili2o8BLldGauJ
	Sx1Sdq1IW3HJ4CjpmMRwwt2CzHWQY1zW9QOMZIL1FmzEWmRx6c9Sqit2sIk07RpBUO3SxQ
	+j6v7E1PvqozsWMjfblk85vw1TIJAMHneT0UOPGvP87V5hKQvdrmv1AG9mV1Kg==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-usb@lists.infradead.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	MyungJoo Ham <myungjoo.ham@samsung.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] extcon: ptn5150: Make CON_DET configurable
Date: Sun, 29 Nov 2026 18:19:11 +0100
Message-ID: <20261129171935.280160-2-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129171935.280160-1-marek.vasut+renesas@mailbox.org>
References: <20261129171935.280160-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-ID: 216888ec9610f24b011
X-MBO-RS-META: kzhokuweoijezar3nktwzpen43o13oa6

Handle boolean property "nxp,con-det-enable", which selects whether the
CON_DET signal is output on Pin 5 of the chip. Chip default is disabled,
which is also the behavior when the property is not present.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Chanwoo Choi <cw00.choi@samsung.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: MyungJoo Ham <myungjoo.ham@samsung.com>
Cc: Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 drivers/extcon/extcon-ptn5150.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/extcon/extcon-ptn5150.c b/drivers/extcon/extcon-ptn5150.c
index 0b96b58b42124..f15c585f817ab 100644
--- a/drivers/extcon/extcon-ptn5150.c
+++ b/drivers/extcon/extcon-ptn5150.c
@@ -45,6 +45,7 @@
 #define PTN5150_REG_CC_PORT_ATTACHMENT		GENMASK(4, 2)
 #define PTN5150_REG_CC_POLARITY			GENMASK(1, 0)
 #define PTN5150_REG_CC_VBUS_DETECTION		BIT(7)
+#define PTN5150_REG_CON_DET_DIS			BIT(0)
 #define PTN5150_REG_INT_CABLE_ATTACH_MASK	BIT(0)
 #define PTN5150_REG_INT_CABLE_DETACH_MASK	BIT(1)
 
@@ -362,6 +363,11 @@ static int ptn5150_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
+	if (device_property_present(&i2c->dev, "nxp,con-det-enable")) {
+		regmap_clear_bits(info->regmap, PTN5150_REG_CON_DET,
+				  PTN5150_REG_CON_DET_DIS);
+	}
+
 	/*
 	 * Update current extcon state if for example OTG connection was there
 	 * before the probe
-- 
2.53.0

