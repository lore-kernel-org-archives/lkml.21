Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037989;
	b=kGpMF9+0L20/jJtut5bAyDjRuuml4URLGZIaSnz7mIIto2EDg1rDvs9ShLHJ0/ddFWSf
	 O00JLhC0dvaTrRXVm+EZqGgCt0mxZBwnfSgsqgfkCqPjtMqA+YWPRraa84KcbRW4M/nZD
	 JpNUy2HGy8Gw2IjDkex2bIdHm8NolBWr4GlaRcP6mqtN1LozlvcE+EiDdsDK2nK+tqLIw
	 v3p79TWzb6k2jwV+Ty22iUVEFTZAFVeCN8cY28aA+R7dk+gNvSLE6p193k/ua39s/fqv2
	 c3JF7+6rGrTorAbytCaU8AvIs436aV3uPvMcod08E2yLaOakyE5rBsarM2FHLIBF5Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+qSR88Cr9s4dsqf/qsJhhmrhR9QLoE4uQ5kKwQYNPKY=;
	b=lTjHs6nXwMS3iRZumdiRu/PWUo8kDaDnf6E/cn2QrBpqQtHzaqMDpQfejc8fI/z7kCbA
	 Jor4KJM+2lea9h9nxhNqQJ4M7BUAPttWKIFtAkDqr7TCXo3osXWMRu2QXNACJRflpkdnb
	 Bn1N/a6E3cRBH18rawds7CwSY+hCl+W8mAJxOOSCeRABjyJF7YKVIYAhlinDeH7moLwe7
	 yp1eCsNGZ3uB9190aGMqYiK4sq/CoS7M7Pv+DRGtH2RpwAp5DySSN5g+ykQ2v5TAFLsUk
	 bxi/svCINfiekT1wacXwaUXc74UlIbPeqJAYbZx/BZPjGvt6J14rUpjsTlAojzqKo7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhznyUFp;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D601E606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D601E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhznyUFp
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so4300088a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037988; x=1796642788; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qSR88Cr9s4dsqf/qsJhhmrhR9QLoE4uQ5kKwQYNPKY=;
        b=XhznyUFp/I4rXfXIyfkdcl3vhNrCbsqloZsS+OQk5IB9e1XS4Il5u65H1kdu18yEKk
         2IZJ2/LEQeGRkJauVbYKD9A7a9qinvTV4HaUvrK9BXk2aGna/3D6j4l6o26OE1H+8aas
         nOGBWlFJ8pVwQnad8JbLra2MRbQ0sesl2u3EJJDdh4j+e7aRxrZ0moaplGXCjO7xOrm7
         UkFngMlhUhoAlo469npvfqBmlVxVEk3eimhW2lzUIFl83QHURid2DtzwC75unAu+6FgL
         rrBwFBntriIeXz4P+CGRkShFJHHe6LPVKUtbIfdBZk0f/Qnui4f7kIbHYR79GiuXP1W+
         yLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037988; x=1796642788;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qSR88Cr9s4dsqf/qsJhhmrhR9QLoE4uQ5kKwQYNPKY=;
        b=JXxOpJ7fp/OhmKOBXm43pHg/YWXwkr+nF616+DUUKjopCU1Oy52oSgnJpCNUHG+flD
         MK5nDQ7y6CoGhaRif7vAmn4GWGF7w4iirHr5yCExLDX7RvnvtB18pAfOf74Z5zHpzitg
         bal01GXcnidA9bJ3jrV9hu6cuxxdB1JY3tHDwwTxPq7siuB6SInE/j2XIQxIrPhOxvW6
         lkZ/uQYjuWYF6VBqoBU3M1QgXyRXBUdK/9uZpw4lD8Aelq4xpeOKdA2o1WjD4oTGxu4B
         GHvIl5VyIgXqy1JEkjdfNjOp+lO0zx2EcJvNKlVkUE7y3ea6zCJSieZCTnFeflcNBEs4
         ahVw==
X-Forwarded-Encrypted: i=1; AL+hErGO414TPMCCt+8Vy753J3z5+J+iC8lwDa9NsOMk7/GjPNcAtin7C+RNn0ug0XaaQILvVUqBpPbYlw3JsaM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AcXwu5HbOUOAcmiQAXc2SH8eku4vhl9mYILrBjZCovIaIjXCW
	2lMUgYXrXSsP4POXVtMUCvGDHix6KrpMyypx2L44+0nAdj4vJsNxZyLSM4n3tydz
X-Gm-Gg: AZFdTZd6R/Ewsv0MxY/YA0k54mO8+EngUoAqsR7JYnKpvqW6pYzVsUArUX/zEFpDWSl
	lwvtsWdDHl0aTIhAfaRTYepiDnpfS33op7mN7rnb6gBYYOpFuNR9vgTOJgZi5tqWgbTHy+BFp6J
	3yTdGVZumkx0PkypX9BQEldIZhM2L6s9+5vqPfDCy10YqTWWKE2gElF3vEmTvx72oVAA3vB/lRT
	Da4gT/ZLZjrilfCsEUP6AuKhISCBZLqB3EFdxKdqEm2OX+3NMe2RiE5cZ9wq76vykpEcrn8GFSJ
	CxU5sSS8JggvmSgv++eKELnXz1t8Ae1ftj+k5PXzVapx7/5Q8lcdiRKg2EIAX5FtjalUr+79PxA
	kjNpPbvB3nH8G+FQNfUvB0q8Coce+EvGKOdQI7tk+rcHS6K4VNWfAQeMJjJNF5mevSN1mwgyD8p
	iJPX8vMbjQGurbgTNNhTz3P44S3UoR403cdYWC7QMO+9p3DtkE8vBojIE9DKKGNFgzT0O+fbEgq
	gdiczP8LJOMsmpJg7jGSjFCYSFspASnDueJYYqWY/br42rQCOgRNWps/8srieDlY5NEO5Pljfw+
	yzrLRN+i+oM5sg50KIbITo0wITt6ZA==
X-Received: by 2002:a17:90b:3c11:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b41c97bc96mr33452625a91.58.1796037988165;
        Mon, 30 Nov 2026 03:26:28 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:26:26 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:38 +0800
Subject: [PATCH v5 5/5] pinctrl: upboard: add device id INTC1055 & INTC1057
 & INTC105E based UP boards support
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-5-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>
X-Mailer: b4 0.13.0

Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
"UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/pinctrl-upboard.c | 102 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 97 insertions(+), 5 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index bb0fd404f2b2..0f8ec9213b09 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -915,7 +915,7 @@ static const struct upboard_pinctrl_map upboard_pinctrl_map_apl01 = {
 	.nmaps = ARRAY_SIZE(pinctrl_map_apl01),
 };
 
-static const struct pinctrl_map pinctrl_map_adl[] = {
+static const struct pinctrl_map pinctrl_map_upxadlp[] = {
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c0_grp", "i2c0"),
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c1_grp", "i2c1"),
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "pwm0_grp", "pwm0"),
@@ -923,9 +923,61 @@ static const struct pinctrl_map pinctrl_map_adl[] = {
 	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "ssp2_grp", "ssp2"),
 };
 
-static const struct upboard_pinctrl_map upboard_pinctrl_map_adl = {
-	.maps = &pinctrl_map_adl[0],
-	.nmaps = ARRAY_SIZE(pinctrl_map_adl),
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upxadlp = {
+	.maps = &pinctrl_map_upxadlp[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upxadlp),
+};
+
+static const struct pinctrl_map pinctrl_map_upsadlp[] = {
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c0_grp", "i2c0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "i2c1_grp", "i2c1"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "pwm0_grp", "pwm0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "ish_uart0_grp", "ish_uart0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1055:00", "ssp2_grp", "ssp2"),
+};
+
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upsadlp = {
+	.maps = &pinctrl_map_upsadlp[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upsadlp),
+};
+
+static const struct pinctrl_map pinctrl_map_upadln[] = {
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "i2c0_grp", "i2c0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "i2c1_grp", "i2c1"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "pwm0_grp", "pwm0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "uart0_grp", "uart0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "ish_spi_grp", "ish_spi"),
+};
+
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upadln = {
+	.maps = &pinctrl_map_upadln[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upadln),
+};
+
+static const struct pinctrl_map pinctrl_map_upnadln[] = {
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "ish_i2c0_grp", "ish_i2c0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "ish_i2c1_grp", "ish_i2c1"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "pwm0_grp", "pwm0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "uart0_grp", "uart0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC1057:00", "ish_spi_grp", "ish_spi"),
+};
+
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upnadln = {
+	.maps = &pinctrl_map_upnadln[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upnadln),
+};
+
+static const struct pinctrl_map pinctrl_map_upxarl[] = {
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "i2c0_grp", "i2c0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "i2c1_grp", "i2c1"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "pwm0_grp", "pwm0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "uart0_grp", "uart0"),
+	PIN_MAP_MUX_GROUP_DEFAULT("upboard-pinctrl", "INTC105E:00", "spi0_grp", "spi0"),
+};
+
+static const struct upboard_pinctrl_map upboard_pinctrl_map_upxarl = {
+	.maps = &pinctrl_map_upxarl[0],
+	.nmaps = ARRAY_SIZE(pinctrl_map_upxarl),
 };
 
 static const struct dmi_system_id dmi_platform_info[] = {
@@ -943,7 +995,47 @@ static const struct dmi_system_id dmi_platform_info[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
 			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPX-ADLP01"),
 		},
-		.driver_data = (void *)&upboard_pinctrl_map_adl,
+		.driver_data = (void *)&upboard_pinctrl_map_upxadlp,
+	},
+	{
+		/* UP Squared i12 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPS-ADLP01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upsadlp,
+	},
+	{
+		/* UP Squared Pro 7000 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPN-ADLN01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upnadln,
+	},
+	{
+		/* UP 7000 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UP-ADLN01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upadln,
+	},
+	{
+		/* UP Xtreme i14  */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPX-MTL01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upxarl,
+	},
+	{
+		/* UP Xtreme ARL  */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "AAEON"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "UPX-ARL01"),
+		},
+		.driver_data = (void *)&upboard_pinctrl_map_upxarl,
 	},
 	{ }
 };

-- 
2.43.0

