Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544672;
	b=DN6bV6JpzhGaKLKxhS+9hfmUVh+2RnjapGBR9QKwCB/K6d0LUawiCMjmyiBTwJCbrI2f
	 B4uH0ukN865QfJTSn4hTt4+mKV83QRAWHAKN/SC7+DQTWIpnZA4QfQ+2TxNSv3PwtXVRu
	 wY9LXNOd1HHRt34012BwLs+ZPGKnWNucXG+qpFyP9CZjUGsXmAQwkqjWHg2xqLkV1XOTR
	 FY4SGD1sZch3NWTg2WypK3Afht9IN9pu1vBa4VhAIPdGjuGuwqnx7nr5ZqeGZsO/e98Gn
	 O2X1wvNugRCmjyTw4XFYR32cmRWPgNdmiGabGAdsBcDE3Iji6VXBGksbYdmm62pOpcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JtPFOBD5Lb/N1dMktos6mxyEg1itByyhAS7QjlbHrDU=;
	b=umuQUfK/l3vlebG9FXlPWEyrrSo9Jxfvm1OopSdphj2i0lHfKUpaDm55toOh/kwcUE4e
	 EgI+gADkkqmAyE4M2e3OUSX2yZIFMkF9e/52V/z0/cMy40hB0CBfRxxHNABrZgnpGjb+Q
	 zaTvGVaqcPuCNntx2GbSzOjIwQw/aPmIYQbz6LY8wUKpF+ZufpmerOzKpNKrClXS23w0I
	 Et0WZAu6dGuriKqHSy9mNUEFLw9O7q4TaCXU26o7BoYycCdPQjlsSKfS74wTNAX+v+siU
	 do6N5PvKvw+D6d4K4RmdP2jsqQQLVIYRY34yJB+eNmv8tVcLecV1bNLSGcwlT+2SVVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JufVCWdZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A742A606A684;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JufVCWdZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544672;
	b=qY+Dv2mW1exPTdZCDhF5hOK9EDpUVxDCQ7FylSzrixIjpiPNcqRqmAI7e6q0bkBQy+Ob
	 87IS9QCbRtkSVwz/j3mP/bMtC4fq6rcrABrXrQzrggdIUDgeP2CGkJztNRyH/J2K9ohVs
	 O8OibFoZQAE7cdXh+LDoZskYtIWg+pBnVjxRWZLG7L6lWW3O9NYLFIrGuYkCXVF3SUpev
	 /FfI6+GggJtucSes22B1Pcf0/JOMCEsetkqf9tqGUWFpBiggmWPR5KMf/bWMWFmt9sFHZ
	 lRGmwbv7pAYZyD6yiaKyfGRvfgLFyFIf4k/t3SrWf9EyE0pI1TdQqYFJSqpN3D5gOAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JtPFOBD5Lb/N1dMktos6mxyEg1itByyhAS7QjlbHrDU=;
	b=wtaHfVVQ5HVjHxUSXj1Ae9cECZ3vtUs1WESBYI587tENl8gimIkiwpxQyLDKj1S32NeQ
	 WM1CXzvTfNfhNyqsEm00xTJmAI13jpuC57dSaxdmG+FriLcCGolJ03Zt2sr2W5NhX/qol
	 yBayAUrVnjpN0ULQr79Hu0Pa7x36gdFgqQuXsH/Q4vUMv1CSce8qXygp3O+G+wfxT5xG9
	 JrIv5tw04h76leWrW265qPRk2mlUstny8oY/afKjSy1KDt1ewRd9DoePPBQIahfCXG8Y0
	 tSifhVVIcIuv/pcA+6mRkwe67pDJlFhtDlg7B4Cw2o1+FnMyfJffRWb8JINPFodTXAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77BDD1F000DD;
	Tue, 29 Dec 2026 11:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544672;
	bh=JtPFOBD5Lb/N1dMktos6mxyEg1itByyhAS7QjlbHrDU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JufVCWdZ14qkJiWDgIvRCOHlklv13ipQu4PqQGtqrgT+mnYCNo9cDYL3i7qljUM4m
	 4a2yQyfdzzTou4Ko0d6R1qkmH2Cr58lQhAbfDhiDpaH6aV68XjQPdvxmyoUmXhlR5o
	 8vkLD2Po2NlHUlAqzkFnn5Ch5lrpeuqndQiD2bFimgAxGp9LapKlfLM7XG76d8QX/r
	 140lGdZM0thCRBBcCut+LxB4brRfJGlxE2tQ++JybSpnkSAaxY2ww1cmS33jWb0FXq
	 LBH+RMo3eyMfsADHYWnzXf/4CoAppYPo4w0f2+rKstFuPmZDb7eBAyXkdpwyG+1Vee
	 b+BmgLKLxcPpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F202758624;
	Tue, 29 Dec 2026 11:44:30 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:25 +0800
Subject: [PATCH 01/12] clk: actions: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-1-7a2384e5ab56@amlogic.com>
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Zhangfei Gao <zhangfei.gao@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@linaro.org>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bintian Wang <bintian.wang@huawei.com>, 
 Michael Turquette <mturquette@linaro.org>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Vladimir Zapolskiy <vz@mleia.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Archit Taneja <architt@codeaurora.org>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-actions@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>, 
 sophgo@lists.linux.dev, Chen Wang <unicorn_wang@outlook.com>, 
 Stephen Boyd <sboyd@codeaurora.org>, linux-sunxi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1459;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=30BlRuzClKIAaiwnGai+iADKjSA/yZ6oZnTDxSwvuok=;
 b=mL+EDFmTWu8GvmXy9/iE1xrWcLazIL9oDCtt5O8IMqbLEbswlQyh0/d5hleJt8cTzyVLH883X
 PvzAHEr111wB4D3qwG6utTCZzJz09qRVnIfvbLXnyYG7lPd2pu1jZCx
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. owl_divider_helper_set_rate()
stores the result in an unsigned long and writes it shifted into the
divider register without checking for an error, so an invalid rate
corrupts the register instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: e10e29183302 ("clk: actions: Add divider clock support")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/actions/owl-divider.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/actions/owl-divider.c b/drivers/clk/actions/owl-divider.c
index 316ace80e87e..5c449950fa75 100644
--- a/drivers/clk/actions/owl-divider.c
+++ b/drivers/clk/actions/owl-divider.c
@@ -53,17 +53,19 @@ int owl_divider_helper_set_rate(const struct owl_clk_common *common,
 				unsigned long rate,
 				unsigned long parent_rate)
 {
-	unsigned long val;
+	int val;
 	unsigned int reg;
 
 	val = divider_get_val(rate, parent_rate, div_hw->table,
 			      div_hw->width, 0);
+	if (val < 0)
+		return val;
 
 	regmap_read(common->regmap, div_hw->reg, &reg);
 	reg &= ~GENMASK(div_hw->width + div_hw->shift - 1, div_hw->shift);
 
 	regmap_write(common->regmap, div_hw->reg,
-			  reg | (val << div_hw->shift));
+			  reg | ((unsigned int)val << div_hw->shift));
 
 	return 0;
 }

-- 
2.53.0


