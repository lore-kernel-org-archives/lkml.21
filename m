Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669875;
	b=Cd+FXMXCSQUsFoZDr1tQk4OujU4s+21iB3+5jCMPCGNpxlStx+uDlHsdiAvrJUBrFJHr
	 O+OrfUUj8BzzGBFP5dkDPIA2WHmbXoJFEPNBaBaV4wlWH4BgTbd239t/YGjekwvqnhKVS
	 Ja/jgU3FItMSMdqtBbGy8kOtLTCf8GgxyX+ysTV0gt+XwI9f89RSbalDJcmQ2dT0Cnjpi
	 ki1ieSkuGyunh2o4+aCnAYBdsSi8HPeFlxsiTlViLUHyEAGZsd/LM15dByVDjwN7Rrg2F
	 KLER3a6KJnrVrpsOgLqnB8g97U+6rpBJ7XAcSOSDyDfknzpcra2JsUEHcYylNeqdH6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
	b=pubgEWopxpcpMWi+1Xh2xCbGY0cCxxYvFTQEUCx3DV7prdFhtQL2x51LUObM5UeWKyDp
	 jV0l5D2Pu0iHhwmNMf6dlKIYQQ581lqmLHWnQ7Uk/ACpyzkbu+FCNFqGlTzGtWRk6S2z7
	 LF9jU2I/TwDtQcZXcGhLWT1l46tYsUw7dJ49+V1ytJb27PYeVsMRVb67v+aJO1tGcugda
	 4l5MxcJfp5E4SGXBSQxMVp0yfFhJNt06qgKtbGRsm5dNf+LvIjW5WS1Pa7ey6Q1//DFLR
	 a1uoX+DH3SE5g2StfnQYGTt+6bilRswN5AOO3e2bNPetzuGxe1GiYLOqugVkBLl7Drw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IU+795Ai;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC58C60A380B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC58C60A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IU+795Ai
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so51190855e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669873; x=1799274673; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=IU+795AiO4T8j3aK9hTT99B+8dOHvKUwXd6x+ep1R4L+zIzIdwDpAmqYyDpx/NqeIP
         kgJnRBgkmTqXE2XXl2z2L5ShL3AlL9ikNtC0pGXLQAEfMo8MJadI1PLW6t2tMfY4lmcX
         Uc3O7OsHymYoA8xxPgWHNRdlelZZa0YMrBfbKlkaNyT4Vo0/icgMl7CciT0LhLyd5mA0
         9UdtEMd556Ogn3frWz/uzu9bFxqYGHJ3vu8p6gD6abz8x1sRmMEj/T346OmHXFJaaPLM
         xxZRYJx/AJG1Z1BP45rMGZS+W1xSJmTWHRpeziKca/xWv+RQGW+HuPri+WBSIXNTvlWv
         LIRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669873; x=1799274673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=PPoubMlKia9SsiOq4DBqdjs2us7Ce6owwGfGrZrSNZbl9pG7tZZX1Pu7O8XzGIYkGh
         YQ0lII2sa8yxP1MBB0iSLMUtcXvkKA4YTfiLnnwqokPhlkx23Ho2TM2Uar7H7UeQnyzy
         ivrLYE7+vXQjkUhPlRMIeL5RonFTnuHxka9vdIkVUAJLlE5O5p5PFWfetZCB3+l1i/0c
         006Etm67yMFCyvs2KAJ0YLoNI3XU+Etc0qwsccdBkc67NehPT/iCAJ5yeWm+TktySAVj
         oKV0m3Fp05917kFHIMZmdxnuiJWCVbWNM9fQrJFEsWbdq/Jm9CQLEhkgfyYaYJNG+ZGH
         LcZw==
X-Forwarded-Encrypted: i=1; AL+hErGDCeYNqz54Z0so9KU04XG1um2GhB2gRghVDiEZSoORLM1XWblN/SOFnODeZXo7B/k6XFXm5979qEGl8ds=@vger.kernel.org
X-Gm-Message-State: AB4q+uHujLGEkFQ8bf9pyQiuD3oEshiWXSV84bDVme+qN1m5mVRYuh55
	X9gBIfuyONmcwZMBL2x/L9r5QGiDwEP4HbxyWv3pJAnanX8eLVauq5JE3Fcx0XlpCP0=
X-Gm-Gg: AZFdTZfUJwDIa3c/zxRuhukRZOqMFa/78P650ipmA6DgUfjSYiSoO79Wa4rpmu8akwv
	xJ0jSe/vUjcf5jLrsSkwC3w8awFWv/OyX9Vhh2k1lwA0MF4Wr8xO2YRfMogUVfCAoNmJOs/Wvm2
	5B5jy+tDdFDlk8Fo64QqX30Of7ldDWGUuBWy15aSLd7zvpHCvZW3JtYNDs+KabKbljEG5o5CGg0
	W+k5v4C2qbkk22UXqxs4XSkCcem53mp+rzwdh90x0CyqcsYqWzOglFn1tFBdWty28QYwxNunnIy
	le04BGJlACSN0peQwYoBW7dpWqqpem2h0rog8c/WOFNetjz9gAW1B6iZBX8BOkXPrD6POldNvSD
	Y4z1zS9k95ACPG2ZK2IEbowO7s2VYEPTNKgaDwu5WNjNHAC8n14O7t20UB00/4q1pa4dBbZi7xo
	lsOHgAvyLfqAZQJefLeN2FqgJA0XCynH8y9VJI1G8ZOBroO6pXm3kIuQII5tarqbVqWDQJx9hwQ
	P8x7sUv29QY6RaYkxh7xzc1y8GxlvfKONsuEoJeb6ld5WwjwmVzT9VgDR2k+zNpTqNVD971VLnD
	2GBbikvnauyUr4UalsNaTMU8azfqJ7kqaLagaCeyaEGCkw+pFm6sGbdiNn8vn07bbnQ6PQ==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr454100885e9.29.1798669873540;
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm868592945e9.3.2026.12.30.14.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:46 +0100
Subject: [PATCH v2 11/15] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-11-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rGKmy1yr9O1rd6FbCbO7ABbNyoO93hwAj+cPcu/tuRU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVIVhguEvr9gU1CJjfNaof5+0bbTKfty1DbdyWBhv
 lX48bBuRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACai8Z6Rof0DK9fMlmn297Xe
 72968qtnl+JFl/CWK97Gb5csf1B96TYjw84HUtqLPqZItx7ZL/V3pphMwcZVHB7eKU9vSN1U636
 eyAkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The peripheral clocks are pass-through clocks, but they have a useless
recalc_rate() callback which only returns the parent rate. The framework
already does so without the callback. Drop it.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0

