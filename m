Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001958;
	b=RSpg13uomox4svqp73poCyuflZh34d//1TAUQ2fpcRHnVazbYHbrQuroQ3siDFX8Uc3R
	 I9DNgsNhXR46JJbvXPJvNdhI9rsfJC0lyOmTrgo24+LrYi6VkZEtPTIti9F20iUEhYKKv
	 UVbpJA9s9dqxyfv3fJfwGaTAwr5eRxIOUfPgnzeb/iBpNG6ipVJuy+OAnQNRMGqGOvTym
	 K5FQPWWCSDmjj3pYbnylwic3ZSeS8JWq09uQigbBxPSFMjWIpueTyT9ka0Z+IFBZhgH2t
	 9wmNmqkpkXX947s0NfrmJgef3JagbxX7lFrjA2iYEvwuDBoFpYDqcfVZM2nFemSXMdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
	b=KXTpDV2PBZm2UeZhqAdOifSSOqZBnvgngOLGMEaP790MqpaHsIdm4uooBwdLOlr8puHu
	 VGngkcFaskZ0fTRkP//JsV47for6niuIOQT/OhpVeA7GSxyQQHtHgtGB10CJ92A4whF/Z
	 OFgngxmLTJlyMuakGFir92FV2xCrF/L18NRPQaxEB4NWBm/7OpLNzfyOxlupztJqzPZHv
	 JzhoC4lXh2AaYMyqKTV/nH/kg98vr5sqdbZyVF08AvujrAr2Ti/rNDzS5MrqZsFDwDUvs
	 8a9Fyua7p0hObSQ3TND/4a/Tnmyn1dQpVeV/Lrtm31b9I/VFluJlZYH/R/l5PK0KRiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAyDdJOQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AF4606A336
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AF4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAyDdJOQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a42b34e930so8741181f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001956; x=1796606756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=jAyDdJOQOFxPIwcCC6lrH/Sia14jYhxb4uQfxyPS1LI/ql7M3Ww8G+8JrM6tKzGuiG
         9Yakg5Yq7mTNCs1ASPaeuh8qk5SnPbDH2ZoQq1H14XuueZR7cnWGff6kM6P16FqPfe4b
         r3XE4LJ50zjpLgIgoYhe8fN+3zQaBF/AjqUfG1panxmsFBP7bjWWQkkg+BUSoPYO3+L6
         +461ndNg04HTNTt2baHxUJEX+lt+s1nRMttxSnLEFOnqlljeC7FyfX5S7ISOVwEAtnYV
         n9LPsQNXfJYKVaCzohABr1+0lEcpIrO5YNQofa6kU0ai8fpET1C2fagRbSo/i5Rmz0KY
         n2kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001956; x=1796606756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BNA79w9/r6NBy9bWG30+5ohz/9YTouTwVCKrfBSa+VI=;
        b=mQfles73INiTPoiVTybGvugNH1vPxFHIE/APcqUG6f0j1O23zpFJGq1rHbWb3R4cUx
         uGh4+JziM95suqx8lojP6BuL6lUD79SSYIGHgf55mma2BK41CZbF7/p454LYQQaVfPl6
         GDGSvZtVzm61h3iYnq3V4xB86R1Iy4XuHBfoqdKyemdYim8L1uR7whdrPdDdYiOYwXJ0
         r5XclJdf1zLPwov0hVeXg4+3OtPUSOr1ZvX03stCelhnXI/U44hMl4NPCxmGncAqS0bw
         ZG298bXqQ/isDXf4brtTRvtK9AWjTTnyMVwVAgqlWJ/uETxQ2RjhF1RBoD1jSlZklYTl
         jtig==
X-Forwarded-Encrypted: i=1; AL+hErHkJVjNlx1BGb5b9IX9dHdyRb1rvlumhwVtwVy9ql0XoWDNdpKg42hJcPSGejMGenGRH/v8R/X0GWdBio4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VKTCGyW7ebMIYSNZ511bxiIrvrpPkXSVHwz+2+YX8c8hGoySw
	5IdsN4+nzooh/ptjGiy6CpZJWHZ6saqtOh1s6eiCnZ0rPR5hA5RhAcdY
X-Gm-Gg: AZFdTZeVQDAxER5b+slfamsAYDte12O+U9SvaXrNLQKQ6D7dTD764MkMvKg3utesiMA
	Adh556yYHjmdRFjid2Ew6QaG8AAYNtlJTWodDkJc5w9sP0uKVSJ+P4WVWvzCSnGOQPTjfpCnQmR
	HxYKxzIVyzwGLBMuQipQ99Rvs9PgZ3hw/WQ5jnob6YisXs0wt/JunLQyqzC20wqOWQ+I7MWon4a
	R9iRhnA0c+ZcN/YSMINU4Gd4jO/E0zNnCaklFO6eKZ0Gm+suIpfb0jlKaMiBER1fACmYUSn7iTb
	EQftVr9YpV+nDGU5rLWTpxdr3UB2BO9i4Hq+RoaqI6v8HUyFW/Kf9mdCS3JnQlZn/eijjCR4N68
	0SiIBeS5nSYvInX8JT/G5fRtro1d99NqpLj49Myd4qHd48J7E3kXX32ppHUR5vG+KGjz0p7KxfW
	zh5kea07XCnJZriQT1CicM7ZWdwMpRPZcpa8Ww75Jc16xf9z0ruJcUo11e9m7qwiPSsw1hiSsS+
	agFN7ljqIjopK7z8txSc1oHIa7OZxaLKWcd3EitG4OkeS7wxu9fliT/6wY9kEjOgjFrdZsqJ/6S
	vbvmmWgRLy5mmWcOTtC5F+7oW0MnyN/mPM0oOlVg+rI3rHx0+YXVEM+1O7ps4o7GmEJez52WiVL
	H48lwjmqF+JJH1BpQvg==
X-Received: by 2002:a5d:4b8a:0:b0:4a7:b8ab:df75 with SMTP id ffacd0b85a97d-4abb4f5a070mr49489990f8f.44.1796001956051;
        Sun, 29 Nov 2026 17:25:56 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:55 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v16 7/8] clk: en7523: generalize register clocks function
Date: Mon, 30 Nov 2026 02:25:05 +0100
Message-ID: <20261130012507.660547-8-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130012507.660547-1-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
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

Airoha AN7583 SoC will use the same logic used by Airoha EN7581 SoC to
register clocks. Generalize it to register clocks defined in soc_data.

Add the clocks definition in EN7581 SoC to support this new implementation.

Add the .num_base_clocks value to declare the number of base clocks.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 59eb41f9fa80..e91fb9c066c3 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -151,6 +151,8 @@ struct en_clk_priv {
 
 struct en_clk_soc_data {
 	u32 num_clocks;
+	u32 num_base_clocks;
+	const struct en_clk_desc *base_clks;
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
@@ -1117,11 +1119,14 @@ static const struct clk_ops en7581_clk_ops = {
 static int en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
 				  struct regmap *map, void __iomem *base)
 {
+	const struct en_clk_soc_data *soc_data;
 	struct clk_hw *hw;
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
-		const struct en_clk_desc *desc = &en7581_base_clks[i];
+	soc_data = device_get_match_data(dev);
+
+	for (i = 0; i < soc_data->num_base_clocks; i++) {
+		const struct en_clk_desc *desc = &soc_data->base_clks[i];
 		struct clk_init_data init = {
 			.ops = &en7581_clk_ops,
 		};
@@ -1602,6 +1607,8 @@ static const struct en_clk_soc_data en7523_data = {
 static const struct en_clk_soc_data en7581_data = {
 	/* We increment num_clocks by 1 to account for additional PCIe clock */
 	.num_clocks = ARRAY_SIZE(en7581_base_clks) + 1,
+	.base_clks = en7581_base_clks,
+	.num_base_clocks = ARRAY_SIZE(en7581_base_clks),
 	.pcie_ops = {
 		.is_enabled = en7581_pci_is_enabled,
 		.enable = en7581_pci_enable,
-- 
2.55.0

