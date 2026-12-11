Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993773;
	b=mm0f0Rk1DT8E55ldSRAuc3/ARO2CKI3YDbJPAUrZ6IazzeW0jq/FjUtUuTSJYgMYFYOX
	 Ne7h2ZOwzTo0aeazdvu8Dca0g+LsxIhRjaIjqOOmM2YEnZ60+5MovfXQ6PDnN88avWNM4
	 YxtuIZkS56ZkR82S8LcAu/qtsJ+bkv5aXvrIU1jixLXGHWhBG8aJZAFmsWHMxtXOqaNcw
	 tlkdWwG1AfuH5kNeznN9VLHrE0rpihCNOCpFroHvPCB/EFHVnaIJNU8Gu1iKN2LRv/EAQ
	 x3uwm3dRplonrFXJgiu4k81Xxv6xq4h24JKqYk61tXCXaOEqVaoGfhw01EUSnYTg/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ja5NseB2SCVUe3/EhR5spHWkhI+6kql889JaD/Qir5k=;
	b=28C3S32av1bDz7gE1sDPer2yi4EQ8xiDpKoHu4rAL5+vui95DgVGev5uMiDhogm6P6lR
	 adGxLleQm+D28Qc+9IFFm0lqF8H/U0l5lmE+jfmgkqA400o3s4oPW3cOewiwYkMHVYXf5
	 XyDSTNfbQbVQC6kP8KGpNPNxlGo8c8/jibERkHq5DBzowUGfojecPq2YGkzpWxGemvAmO
	 KluEI3MprORzDLA1yiAsjHJIRYauluYWTI71ZIhW9r3xCKHiIjPGZyAfoyf6OYBb4ZuK4
	 3R8+g/M25rbpxNYaEhbLhmH0Gw0CVe90xo1oYFPKF8oAQHwPLf+gGwPQL7nu9k+PaIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1p2WmJb;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508E5606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508E5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1p2WmJb
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0621eec70so7932505ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993768; x=1797598568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ja5NseB2SCVUe3/EhR5spHWkhI+6kql889JaD/Qir5k=;
        b=F1p2WmJbtw0/u4P0rx64qp4+fgkjVCdfuqDqF2tvS0EAtnOg5k/D44R0fBWFOwfoqj
         VkomE2V3ViT/fV9Hp7BcuhA0JBWPRdEt3PDKSwjSaRTHKQk0ai7v/W7/cnf2ng09zytP
         PzjLbbjt94P32bi3J1BVGVvkhOq57FVQS9pVrOavBLGivAfRkV9Q0meLP1YpXEhWepcx
         5B7jnisd8FMganVr704j1TCL/5OT6Z5xNaFtoRMBqRMbTImnj2xarCcV7IV93KIcjlRr
         fgqpnedjBKKnPv+IGuFyXjfYunNCD7QGVQHwLyyzGnLvZo9QThqI/lm5eeOpk80mMNmd
         9kAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993768; x=1797598568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ja5NseB2SCVUe3/EhR5spHWkhI+6kql889JaD/Qir5k=;
        b=PgW0UqiSrhEV1aVKYs4+4m9gCadrOWB9897zGFGMGsVzo2IiOMvvvHnEpuKwntj/eN
         Cmr27lzDq3F+xze36EHHKtvCQBKB2J0ujMVnmXpJHXMoXX0AzhkosnqybGhUMxwPAmji
         0QjD0QqaBSE92q5yuixRstC4xOACEZ5XZubo6ugPpwwp2unjUNox7uLD4SySC0gGP+cY
         5Fy0sOTQn7r6XI6kiTQPswKcFVZqICuVm8Shnmewhpx9JIJRMvPKLfSxH7GceC84FdFU
         WUswf7TMNutHB4XrfsVT6gjNN3bH3acZglAFRPE95MwXDSOeo3BmX8gym1AhANkVOLd0
         nDAw==
X-Forwarded-Encrypted: i=1; AL+hErE4Ov6NwZI7lh6EsU/pTSGpIcVwmzkTHytcVe/5hP17pmO3kuykMMB8q0aR9wKK/vKHhvfYmq/ZZ0VByQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg9xkLOovGGAtoAtjuUg5M00fGtiOxtIG7pjSjQxdX+Ssfk/x0
	BbRX1LRjYLW7dZBOQMARDwL3w1HkZH6BMSqL1vOd7mMw8kcb48EpRYxy
X-Gm-Gg: AZFdTZc3GLh1d9sj6wmIygQ3+VojfA2sPVe/E69BWoOn7XHuqjjAUrpxRBvJJfnkI7N
	FdO6y2tgfbKUyXvxX7D3U+Bki6LbIqGYen8dSAcJ94g9q4a+Khxb0XL0/GZnvHagLkpc+TReLQs
	30mEr3vqJqxHWIaE0EnOgxLiwaYTTzvPsCTimm0QsAVk1d5IdVYSQ5Ro3xikbAF6fPdORFsZLOF
	Uf5JFBfpoup1RVvFKhLK1E/z9j6DwszjtDnlNx5jy8N1TWlElSBwm0g1EL+wXCQ42Dv9nCBkYAP
	BevGBQR/rVXaMxXFZOajRfkbiPagbsWwBL2oU3JOUCnNPTIEHMELZz41aorsbkp7oga64Z3x0nN
	z9i/WtuvwMsSx3hhsMKKu8pXdXPcLEXosTSMpoG+EtKtpRQAKuz5J7HovMnc6emoVrLTIx8G3X8
	MNXppzzksajM8tSLA9/X/zFbN3Hr+oG6AOAFXghBpmkW9Gihb/5s862a2A6uMmG8KttwPOBkXa6
	VI0tSqW3cdU7YfPF1xJWUwTNkrqmsrOimDM7+GlPzd7HLqu2UQ09K83vC0b6GAQ1sO/4F4pJdlk
	0HuTh0uPbnAjJRj9mC3nTDafWpcjiKb/5rdmAvtTT0zpD2WP/ls=
X-Received: by 2002:a17:903:2c6:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f47b9fba26mr28312115ad.28.1796993767592;
        Fri, 11 Dec 2026 04:56:07 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909d8sm17664545ad.29.2026.12.11.04.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:56:07 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Fri, 11 Dec 2026 20:55:32 +0800
Subject: [PATCH v6 3/3] pinctrl: upboard: add device id INTC1055 & INTC1057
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
Message-Id: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-3-fbc3c9808073@gmail.com>
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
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
 drivers/pinctrl/pinctrl-upboard.c | 92 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index 4df4a9e20e5d..0f8ec9213b09 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -928,6 +928,58 @@ static const struct upboard_pinctrl_map upboard_pinctrl_map_upxadlp = {
 	.nmaps = ARRAY_SIZE(pinctrl_map_upxadlp),
 };
 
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
+};
+
 static const struct dmi_system_id dmi_platform_info[] = {
 	{
 		/* UP Squared */
@@ -945,6 +997,46 @@ static const struct dmi_system_id dmi_platform_info[] = {
 		},
 		.driver_data = (void *)&upboard_pinctrl_map_upxadlp,
 	},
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
+	},
 	{ }
 };
 

-- 
2.43.0

