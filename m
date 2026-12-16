Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419799;
	b=YLW3bY6qieIm6ONnFh/QXYYO+G1MAKejBUcXcz24XslX3KfImUeCg2o98R7MShWj0HCi
	 Bkkk+4jQxrHyicry1oo63yxo/8z5/rtCzcvHRwXeUrmowJQF4U9lKDfFajxVhR8s5ovq8
	 VZThjohoGlbPZn6JrVDaEfv5lsfG2HMQFgEmflMa3nfXdIGCcyUxZ4HU7cgReAk0lJmz3
	 N4vLZKgzVX1mZXFEku967LPmhXM7QFeVghRW+m4RakxgXXzFVsxCbzlVWd5jy1YTkJPnv
	 ix60iJMcBWyYVpR7sQzW3j/qSdlRu3ierV3PiI49NurqFMDseWRE573MkfzHnrQ6XNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
	b=ojNV/Fb0z5+Q1mpuICXt0HB+MeWfPG8kTBlSYDhObUTYOFSidzc0OCWeh9n29+DJvLBP
	 lAFvBC+WhS60SqnbspCo4JY+JfycRwZTsCDzlZ+48BuiW8o9nj7zXUMAemwu6WXht8+k3
	 EGyFkY5eKL5fr8xiirACK0Mc6lZxRz8v6ZREhmPeqFtVQTyTeQ73+RCA5TXlAFdWGthno
	 rd4EgQiio5lNdPQfr9/H+Xonpdo6kcnWDw/kvk8efrYgomTOYUAgti4VLPxZE+E0trw9s
	 TwFtsBwKxzQPJoUYNke92fQ7BH4JcICxgro343lYaWdBnyIvWYhC2I1AONDcqVzKtKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E7ClBgrp;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C54606A6B4
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C54606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E7ClBgrp
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5552e47aa3so281964866b.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419797; x=1798024597; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
        b=E7ClBgrpZa0aO8TqlIJrMJrV56ikP6SQMkYQUs2WumEhKQaN+mnmW+kOH/QlbXQsYg
         UKpVld7uzc110uaE5XFR409POXjwORXnX38wRmxC6Zqusp2qwE5GMf+zqGWpLZJBlKgn
         tFUdgWcZj5TOWjLwN54yYO8LaKhJVTR+pOQ5M1zPfJXQfprcMrQ9/HpvbYIDd0nEj9GS
         LG+8A0IAESlNfbhdKI8GUqi/t947RPX6igsG+gyV4XyxpfXSnxZVgmo/apfirynXLac4
         rRgV/252zYKMt1gKxoCndzQY2T2W4JHMrH0Ro3Gzg4LUMC5cB4u3xuN9fb3K+i3j887G
         DI4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419797; x=1798024597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
        b=PS/m9YApEzTqOZXT0pO32N2r8bkFu788LRKni1FINkE6DEkK1o7FESc28+zsqpOLoP
         0GTHq79Ch5qcfjdmJ6AmCkgDjsfzr/KOp3wzoEWCICty2spgA2uBxdHDDgrKQF+utOW7
         yGnp/G2WoQCnTtUSeE21StWVrtIfo149b/k635Y2TjKW3efxDXoNeyqu+/TDknvV81wm
         zmn9a45/7/W0cNaDKrNuPCvaiYFEcEeN2IX1cI7CGGQ3gY0G5/Gq2rt1gpxdf4m5zmm/
         B9InXc6+keh+0HQiT1JD30gOKiHd8JoIpgpXtZRyDzI2VpNpHfAtqS7zZJGr382eR1W8
         qTlQ==
X-Forwarded-Encrypted: i=1; AL+hErFK6/RsSe2Mjryxw5jx7aFPX70JM3hpsJvvmQ8Nl4NEF0I2HOZoFBL/0rj4/bCDVnhAox4+476Ec2lGoHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUjS31nNIaqhHsI/yG9zEnFWSALktMQZhcQ00L/heBvKBFiQUh
	HKzZ6FbmOvGYD5UAT+QQh1soKa/p3Zw/VeRGxAi00dszBBR84qHxa0OvYXCyR3jy998=
X-Gm-Gg: AZFdTZdeX9fkA4PtgzdXfnIzwgY/UpgErjmiXC0nK5gTPZ6pqE74EklgFBcCTJQaEH/
	OtLSmoh2Rkc7Lxtey3ioAGn3L4rGfs8lu7K94D1ADuKZfxDRSCPWXjLmKMwxTYS+xACNlPwUI+/
	FEAwqjlVNXB1qMG0E0z/D1muHd3+fNLU1RzzQLWp1dfOVHR1eioZCRciBMPk8r/AWwJl95u2rcg
	F/Ut1JCcokpYiMfatU/XY4LDGgK27EcE4ZdrrmsTUDKb3AMJfW7hpUTCxpfGcJwbM0+lVr96APR
	v5afw1NsQAKjrm3cx0ogiPqbYFiSHnlq4yeIKEJVsj/0laHenb3Qxt1Xy8nDLW+Uh8XjSOr1tf2
	5kaJhz+JhavB+W7gABalIluL1S3xZMSnqw0GdtND+4VnbaBBs9hCMJg7HoOxOSUpBTBsV2EG4H8
	BlOgBcm0oDUge7PQsZjuOVwuQHS1gpL861vHIE3APoqA3mYST0NBGBzJ2AUG/U3LJiAPH1nTb+j
	GsGkCd40XH/T4oSuDxLPZ7FoJH1u3corNJcDivfLtkxx8Lqb4RLP/X7RBSDvsoEom5HVv47Gpc6
	mhqhpPMf4d09UfBn91ESP6rGZrR/ll47y6ktdrihD7OKw18=
X-Received: by 2002:a17:907:3ea9:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c566e429193mr213069866b.2.1797419797264;
        Wed, 16 Dec 2026 03:16:37 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:37 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:24 +0100
Subject: [PATCH v6 6/7] ASoC: meson: gx-card: add support for audin FIFO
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
Message-Id: <20261216-audin-v6-6-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2209; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=llzBv11NHDcW4PlscjTwbkI6FuBtTd6N4cTFUZnvLc8=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxTwHo194nrxUu7HszubSztMsR39+3pe9JEjdS0Tvo
 MmHZSbOHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZjIS0uGvzKfP/xasO2kg9ys
 BKOzEy7zRl84w/JqffqSIz6erVpauucZ/nBcPfbnbq5Qmv6C5pCpfxvZ3dYoWLDbnV4osNZCdmp
 EDDsA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

Slightly modify "gx_card_cpu_identify()" by making the compatible matching
string an input parameter. This allows to easily support also AUDIN's FIFO
with minimal changes.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/gx-card.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/sound/soc/meson/gx-card.c b/sound/soc/meson/gx-card.c
index 026f8e9fb680..c99cc7adb92b 100644
--- a/sound/soc/meson/gx-card.c
+++ b/sound/soc/meson/gx-card.c
@@ -66,10 +66,10 @@ static int gx_card_parse_i2s(struct snd_soc_card *card,
 }
 
 static int gx_card_cpu_identify(struct snd_soc_dai_link_component *c,
-				char *match)
+				const char *compatible_match, const char *dai_match)
 {
-	if (of_device_is_compatible(c->of_node, DT_PREFIX "aiu")) {
-		if (strstr(c->dai_name, match))
+	if (of_device_is_compatible(c->of_node, compatible_match)) {
+		if (strstr(c->dai_name, dai_match))
 			return 1;
 	}
 
@@ -96,21 +96,23 @@ static int gx_card_add_link(struct snd_soc_card *card, struct device_node *np,
 	if (ret)
 		return ret;
 
-	if (gx_card_cpu_identify(dai_link->cpus, "FIFO"))
-		return  meson_card_set_fe_link(card, dai_link, np, true);
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "FIFO"))
+		return meson_card_set_fe_link(card, dai_link, np, true);
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "gxbb-audin", "FIFO"))
+		return meson_card_set_fe_link(card, dai_link, np, false);
 
 	ret = meson_card_set_be_link(card, dai_link, np);
 	if (ret)
 		return ret;
 
 	/* Or apply codec to codec params if necessary */
-	if (gx_card_cpu_identify(dai_link->cpus, "CODEC CTRL")) {
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "CODEC CTRL")) {
 		dai_link->c2c_params = &codec_params;
 		dai_link->num_c2c_params = 1;
 	} else {
 		dai_link->no_pcm = 1;
 		/* Check if the cpu is the i2s encoder and parse i2s data */
-		if (gx_card_cpu_identify(dai_link->cpus, "I2S Encoder"))
+		if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "I2S Encoder"))
 			ret = gx_card_parse_i2s(card, np, index);
 	}
 

-- 
2.47.3

