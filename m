Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927202;
	b=YX4Z/g5uFite0S2S55b8eLASUtKOz3LLafg+h5LYEC2ocY1gNPdY1ENxzfUZY3uruoec
	 F6XrNFQlirorMxCCMIOoLLloqyYfSKgslKVwoMSjQo3u8v7PMdlGK6UwYRZQ7WfEDktgR
	 EtsCTWRMSavdJAKm4jcs5bthqPY6b2UNewy/zukmOcUOQ0c9+UQdk4RiuWU39IqCFOrCn
	 HTvxGi1jcHVkDN7WFM+TTY+V7i4er4VJ29ZAr7LC7WxeNyOhE+lYiRU/ijP8RolgKh5LM
	 PftxTttUK9uWyEi3vMuN23986vu5TNwvr0SAZ5xy3InlqMkNy7eIix0XjzrJwSY9iWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=43G7Janog64ob1TFt7xx6sdIGKSDbJjRsFrahzXdHbU=;
	b=4cvo7+5QKnHtgPA14JK82gtE8Xjt0GO603bF9NuqYpS4SbF2awmeDSn2uZXYM63y2iFh
	 25xkYPkULXmYChFWMi6zWeJb0AxlsYz7cRDf3YQ9oaWiFx2zcII3eY3HpD8+OtC48Ekbg
	 rqVl4fa85XLX+Q20pDBnqi0cpjUE93DXOk+Ri2Bl+8hsvEHhukZOK0BV3CxCZtDU+5N8x
	 NIxzbZOLaR7GK7U7JOiDWDNX+lalOkv9Itd79ZUQT4VUlaMxmuxVzCuxBc9x5JzGeIzLy
	 pD7bEbkkco99RFhw5ENn1JT6GYHC7WxvKwh5KRa5EOSTS3iA89kssEs4ps5TA3CjQvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhMGCAFI;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034C7606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 034C7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EhMGCAFI
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so23979f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927200; x=1797532000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43G7Janog64ob1TFt7xx6sdIGKSDbJjRsFrahzXdHbU=;
        b=EhMGCAFIiTHjTCble0Imtl3lOM+oBnrnkIPREHwLImfg7JzblcVqCjVXQPGw6UP9I9
         6OGj5Cyhh9MQr4mBCMIThmQKpKnSWZCBzMZ2b00q86THSZkrr82o1b7zLQV8YJEvn4lS
         MyWHJrbOgK10SDMrsUwonXeyXASkGqHNCkFQ3pG9igxk4NdXcAtekLwXYGOl0yjjQtt0
         PpD1MBhgJK3ks1/uCePhB1d0c8fb/S/8Ny2RX0dXkBfUIQeDqww4RgeJc8GncA0s3n6I
         kXY0jLwm6Kj8GGAuKTTHWP76zp2TXGSCpo27boAJY6zxUKQ+r4nwA4XkT9Jwt9024PNr
         kM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927200; x=1797532000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=43G7Janog64ob1TFt7xx6sdIGKSDbJjRsFrahzXdHbU=;
        b=xwMW+D9bbtVAU6UMzIn5CURGqSSBrDLEjeWYNWtzWexACAyTTWlLKrFQPIDkKyNPBx
         sx5ssCg4sr+Xv3VFxW+o7zfoXNE8HgkHY/8df8G5Fjowutnnq+v3CYnKysNBt8PO/LNc
         NYGaufTsVWIAMhaKJ1NgpozKVRZrUTOWV6p1eUc0mGOmm85xjgASBWPdxvf6ygS8tFzb
         DurhoZTDOreO9R3npXlHTHkawyZXaRmQqe8j0cf7M3Xp9QqIyky8NeliLToQRuJ7iJ6Q
         3RY8y65Vy/jMVjFA5nUvg72M2RP4XwYtjsahzwTpG4A5IT8KVv1dy6Ofmh0cIrJDJqO2
         LWXg==
X-Forwarded-Encrypted: i=1; AL+hErGLaayJSh6bcy65SESXq15J3ZYEeyvTmaos/3IW6xV4BYTRuDmNxZfXspUpx2N1QXz7SwP34xmjsU73QIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn88TI6I8QP/WAdxQxClaBtEu1qGx771bLX2cyPK5i1PF88f53
	JWD00ZGz/eJV0usa8CAvNSysZQHclZokL5FApcBIglMBfzc3iqxyM2hg
X-Gm-Gg: AZFdTZcdA5wY+/T0UqGOmRJ0IPly0/jmcsdtAD6rq3NgBu5p9LZ0fXmDgwiDkEbJZzm
	PTo/hsSg9gr07sdCn6gpI5IEJnEDafbhNjBKxgFHJUp2zA0+GsJiE/ZWFUTGtnjn7R+hGOnrTgD
	PxO4ymv8BgLoSba0eUaKtaIo+F7VXxGHlI+sa+iERmNe2I16l2G9lf6CgNTBQHZ8rJpP/u9I5+j
	A09KcAt8upRBBoVXLd/pA4lrwA8EsPkrBhjelINEHx/q6Uhh2OEYHBEVuMhxguWEolWamJBJqDb
	JIg/6NKoCOeR/4TXc6UumMgX4Ev8BFGxa8+r+VBAKDaNJ6twOUauDDVvDheC4L3Ji4dAaoaimXH
	7b+IAfq1AV9XP7+awW/TnHTzDknJUhR+Nmh3Z0AvCbnigP1ChOPrGoS6sHVvbS6It/NfYJMBClR
	Zuv4EazDfREFMlNN+rmWjUTsCUgdTnqgsVDyEJn4Jtez8Bb48ZQ1y9AWI1bb3W/WkzDMZdo9UFp
	gj+9olQNWMYuni2QtM9rVmusqdig3sRCOubSH7vXgiLeeSet2MOCEPCZ1V6FdysSzQagq8Hsp1Z
	Pv2xFQhHFWd2gFD/9H+dR+J9SRIwz4E3BH0PPFBAZQXT5lRD+ISDVA==
X-Received: by 2002:a05:6000:41d2:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4e3404729d1mr125352f8f.41.1796927200268;
        Thu, 10 Dec 2026 10:26:40 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:39 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu, 10 Dec 2026 18:26:17 +0000
Message-ID: <20261210182619.377618-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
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

prepare_function_table() starts counting the IRQ banks at bank 0, so
on SoCs without PortA the first IRQ bank gets number 1. On the A523
and A733 this numbers PB to PK as 1 to 10, and PK is written past the
end of irq_array. Start counting at -1 instead, so that the IRQ banks
match the interrupts in the DT.

irq_bank_map then maps them to the hardware, and both SoCs need one
for different reasons. The A523 does not implement PortA, but has IRQ
registers for it, which its map skips. The A733 uses the NCAT3 layout,
where the IRQ registers are part of the GPIO bank registers, so its
map gives the GPIO bank. Apply the map to that layout too, which so
far ignored it.

Fixes: f5e2cd34b12f ("pinctrl: sunxi: allow reading mux values from DT")
Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Tested-by: Andre Przywara <andre.przywara@arm.com>
---
 drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c | 6 +++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c    | 4 ++--
 drivers/pinctrl/sunxi/pinctrl-sunxi.h       | 7 ++++---
 4 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
index 001bd42afa3e..9ebe0136d736 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523.c
@@ -17,7 +17,11 @@ static const u8 a523_nr_bank_pins[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 15, 17, 24, 16,  7, 15, 20, 17, 28, 24 };
 
-static const unsigned int a523_irq_bank_map[] = { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 };
+/*
+ * The A523 does not implement PortA, but has IRQ registers for it, so
+ * the map has to skip them.
+ */
+static const unsigned int a523_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
 
 static const u8 a523_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
diff --git a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
index c66f57385075..50faeb14f526 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
@@ -21,8 +21,12 @@ static const u8 a733_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
 /*	  PA  PB  PC  PD  PE  PF  PG  PH  PI  PJ  PK */
 	{  0, 14, 14, 14, 14, 14, 14, 14, 14, 14, 14};
 
+/* Maps from the interrupts in the DT to the GPIO banks. */
+static const unsigned int a733_irq_bank_map[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
+
 static struct sunxi_pinctrl_desc a733_pinctrl_data = {
-	.irq_banks = 10,
+	.irq_banks = ARRAY_SIZE(a733_irq_bank_map),
+	.irq_bank_map = a733_irq_bank_map,
 	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_AUTO,
 };
 
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
index aeaf5534cf80..ea90eb28d9e7 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi-dt.c
@@ -208,8 +208,8 @@ static int prepare_function_table(struct device *dev, struct device_node *pnode,
 	 * Assign the function's memory and fill in GPIOs, IRQ and a sentinel.
 	 * The extra functions will be filled in later.
 	 */
-	irq_bank = 0;
-	last_bank = 0;
+	irq_bank = -1;
+	last_bank = -1;
 	for (i = 0; i < npins; i++) {
 		struct sunxi_desc_pin *pin = &pins[i];
 		int bank = (pin->pin.number - pin_base) / PINS_PER_BANK;
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
index 7b36c5c2263e..50b4b70e8714 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@ -259,12 +259,13 @@ static inline u32 sunxi_irq_hw_bank_num(const struct sunxi_pinctrl_desc *desc,
 
 static inline u32 sunxi_irq_base_reg(const struct sunxi_pinctrl *pctl, u16 bank)
 {
+	u32 hw_bank = sunxi_irq_hw_bank_num(pctl->desc, bank);
+
 	if (pctl->flags & SUNXI_PINCTRL_NCAT3_REG_LAYOUT)
-		return pctl->bank_offset + bank * pctl->bank_mem_size +
+		return pctl->bank_offset + hw_bank * pctl->bank_mem_size +
 		       A733_IRQ_REGS_OFFSET;
 
-	return IRQ_REGS_OFFSET +
-	       sunxi_irq_hw_bank_num(pctl->desc, bank) * IRQ_MEM_SIZE;
+	return IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
 }
 
 static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,
-- 
2.53.1

