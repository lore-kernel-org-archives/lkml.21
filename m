Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544675;
	b=A+NWbIvfmKAkx7cBC7OYHbwqhHoXQO04qCRr82DC1D5EnIzfpa4HRXeJamDM31RRQhNA
	 kzV1bpXTkQBdUUc6fcft8Jopa2YIRjYi5bKlSvuyEyYy1f8BsDPz2QRGo/hrWk88KbFDl
	 4SxCyy0M2IyYUP9VrarMUcPjnX2zGP3l2yPLAgy+u/SjHDAKCSr2z2zg4kRTYKBjpGVqX
	 s3R3IVu5TC5vZDSqg359vJimhgLyrIoISfD22v7een3V5RWj+tNEV93acdk+0gGM/KCLP
	 2cgF96uf41h+anU7fUXAN1MDoT3XBzP4LsJNqdVmwjdfzt5drNGibZDqfubOGA0qUfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hx3fUHfi3W76K347IoXCTYeNQS0N2lhNeBCwboJ5xO8=;
	b=uVpr7gIzpKG+meFi9BEOJcTyuJ65qAYNjbFXDG8v0a+aTOMnt3RSB2+ifLvgox7uUNtQ
	 SxeWisY2+p/g0BpahzqkoOKaHWPzLVX91xB4a0j8Cw5wxkxmEQXFpV85XAn2oqIxkywXN
	 8N8wxVXj2dSD9/9nC+1mwlfDnzMQQYzIpZM2z60+vmmDP4uDxN591zbj7i4fo4Z5G2Brr
	 XABhZzeVHkaixBYmLxU4MI1wZj1rUtalsFEweuGiK555hdi0Obp2IYiRBD34DEdiisVBt
	 VB4nDqz618TQRGDKmym99EuypVesv9m6TxoXU/l20MmiXbVtxDIkGYuZo66V3/Xq45g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYHUnUB7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616C7606A69F;
	Tue, 29 Dec 2026 11:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYHUnUB7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544675;
	b=bQpaHJLoc10OCZIwYKJn4OO1OGA8Wo/sZq7ojni7nA1aUECTqWX0LJI80uRaQEmwMzZD
	 T4+Hl5nPzr8bxQzxuS+YbFt65ngrN2uayO6OAS+9E95bAwNutwz+Rto23n1+/eStgBxQC
	 lnnRD7RvPQwFFbL9QadrsaZcxFZI+0vOCfqtDqRIy8c9VKqSQSe8UhoS1tC1z443+aNcd
	 fsQ0nj2nIry8O8G5EQTqh665BtDp4c5D5xQtxNqVimyNX0hof6uD3NqhfMxVbHqH7k8uS
	 0T9yMqznjzWzL1FwH9qymP2ldCYbSQa11vLE/7/CL0UZDFHWeJ4Yi6PybHVfmc4/rcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hx3fUHfi3W76K347IoXCTYeNQS0N2lhNeBCwboJ5xO8=;
	b=n08OEQf1+imzVNMeEI4d6qUe7/4iBMLXHdX/9SP735VMWcs2iHuVtDYmmTM4wvnCnVDq
	 EThtmlTJh/DRNzxTmD4A9nn7XQJ04CIEGatLdLTQJ0rG3l6YCfskiOu7RNTetlOlq4eqh
	 Sm8OqrpdoG099SMvc+QNhYIho0wroK7uSzInNNZSbJ5p/7HftIQAr0R8Db2vEzUyUS/uE
	 f6l/lziQ1kUwhCMJbzJedNHGkXVlFh//3ecZT96mNL4T/3dyKhl5VLUMGdEVqEkLOWOrE
	 LtIXjIpXG55yEzDetVZfY2EOycE2ZRyVo1xH3F7W9YnfslRlD8ORduygWdTUgwzdhtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B81E1F00ACA;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544675;
	bh=Hx3fUHfi3W76K347IoXCTYeNQS0N2lhNeBCwboJ5xO8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kYHUnUB7TvK7QUsxCAZ56mtsuJhkYSp9JdiD3KHyct+DDvM8LgNIT7p6+LeRe0Gfe
	 BfNlo/VKxML+f9hETHrxde/khqSJh26fR+gBtsYwEyz1Ls9oucwpS4xg7mK0nln0xg
	 slSe3rTsbFQgjsF2L49rua7FBK8aBE9rFpBX/rU1Tae3ljWzQvAS+Re4bQQKVM1X0q
	 5Y9kSYlWrzHRGmyf5heHYpXreuz0D2wmALbt817mfA8XXhbFlx56LbRcRN0fbjVVSz
	 hTgNtiJNggBjQbTytAetrBm3GBMSMvx46MkUwJq5Qv+0DHXTJsmLdBol73G+6IQbMN
	 hWI0w9Rc5I0wQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1648358637;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:29 +0800
Subject: [PATCH 05/12] clk: lpc32xx: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-5-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1455;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=3BYr2SmwjLJ/t7+YQXV+4uOaPergXe1COf5oA5VZ1tU=;
 b=vLbhYw13k1cwpyLmaUitHYiJkeUvo0etwurzjWFUA3k7A/Zv4RmbMCMulu1QrSTJaJLZ/XdeR
 TgVPiNYk/iIAtXSHTsco/hlq4xS0cmr70HmDiQEtiXylPCmxTLE6mwd
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. clk_divider_set_rate() stores
the result in an unsigned int and writes it shifted through
regmap_update_bits() without checking for an error, so an invalid rate
corrupts the divider field instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: f7c82a60ba26 ("clk: lpc32xx: add common clock framework driver")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/nxp/clk-lpc32xx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/nxp/clk-lpc32xx.c b/drivers/clk/nxp/clk-lpc32xx.c
index ae2fa5341a2e..961985e27bec 100644
--- a/drivers/clk/nxp/clk-lpc32xx.c
+++ b/drivers/clk/nxp/clk-lpc32xx.c
@@ -983,14 +983,16 @@ static int clk_divider_set_rate(struct clk_hw *hw, unsigned long rate,
 				unsigned long parent_rate)
 {
 	struct lpc32xx_clk_div *divider = to_lpc32xx_div(hw);
-	unsigned int value;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, divider->table,
 				divider->width, divider->flags);
+	if (value < 0)
+		return value;
 
 	return regmap_update_bits(clk_regmap, divider->reg,
 				  div_mask(divider->width) << divider->shift,
-				  value << divider->shift);
+				  (unsigned int)value << divider->shift);
 }
 
 static const struct clk_ops lpc32xx_clk_divider_ops = {

-- 
2.53.0


