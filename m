Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544679;
	b=g4fhfuNgI1l21dPE6s/T5OswGMezh38NrfM1JgQRb96Acxd+zFOLlDyhWNa/8jbYpcod
	 pqn8Bx57WaWGqlR2LJ9I21/Aow9pxV4dR8hI+MjURI7qITvaGPbZMGDQLPBgtQyTH3zsw
	 56aF7EnEIUmv5WBD3kxf+OGdxVdMWSyZ6/bvRy7y0SD/6BdzkA/2eF58PdyverxKoVj3h
	 wDGynFxBKxw5kI9NZrqoA3bk9/2jYhdi3UrOcwlzNNC3eGsZSjM1M54eWoSUAkp3sdJgO
	 UAsR9bwbaRZJtsQI6l49fuBQnz1gxaIa6dIuKcpfthuQfVemKv6OEjJ8EtV2+vT5iHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544679;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9/GLlFQXFxHTSqQJtCHDN2AuneXmK5OwEXMPKK3FjYc=;
	b=nsOnsxaOeOWmDdpbrvcp98WyjIeaEJsACN9+dpoA4UvF3iA8PLG8Ej0+/a48yx4KXxSa
	 QiUDYj1GdVlHGR/cRP6Jw2MGu+zYzmBfLSWVQG5fed5oNEimSSPEps4FHv5sSR/QWLRUu
	 tj8hYbf/svweiwsGMuTK7OPBR5g2MxdzaZfxDZ1dhSRIv6byIGoXg7YTNt8oC6dvC6JY0
	 icGdZpvOYcHW5aVkPecoLi0zESU2okiNkzlK88YjdkOcIZP5qcSUTvLIVzkWyVDXqVy/F
	 6o4GOYxeDxc9hkO2LcWZRV87vEnhL9jHO22yHnj6xumRa1mMXWrbgyF69S/0ZdiiI0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hokECC8v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC3860A261B;
	Tue, 29 Dec 2026 11:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hokECC8v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544679;
	b=yKVvj6wHRemb6/ZutmI04RVYzmOKvcExnznhFy34YoT9TazI4ygKa0iNIUTJYBUK9gjr
	 NYybsI9MzuFd+JNw3eWHus+TUOLGtBdfeDWGJ88a8EISEel8DbvS5wR1gTq2ed7690G+N
	 sjJzJ3/SfKeNEDY0HPFhilOXLFU/2sJZ1tp+hgqzE6OtFwGSvZNxUKKVAI5R5rBZiWnzP
	 2FtMAIWwodFJEEygy7UNelRRgvbB+2DzSdFQrZiJBzVaBStleHYDjZS0Xjbsu1i0nVYgJ
	 GpioViL9z6+zmGCPzUyXdkE4h5ol2UA/WIwaI1mkGR8RoCtByzAF+LUtHuGMhhU2Y/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544679;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9/GLlFQXFxHTSqQJtCHDN2AuneXmK5OwEXMPKK3FjYc=;
	b=AMTFj/hUPIlUjnuf0FW+WlabdebwY++dRwEKdGHAPDvbYp24gGpeiVyq+0tKFQAHWL9t
	 hxU7NopN5QbMkKVmCMjs3pOSbgpG3Li5OY2dHu2YbA878rhXqOaqMWUAv78a1oBNGMuKC
	 SWDCrmfhnBwDdfA045ZKmANfea6ytbsr3syqDm3pw9roMeB4dYdnE2ViHXBELswVzn2aI
	 DktzItu4g3D05XatlC9E3qhM9siAjcD9XOtBPWdw/NG9Fn+wn0XnyAc7yfiZHsmZ0hYc7
	 Y1JOf/2EVb9OVT5Enb9OGRj8D8wjsuyZ5RGz8csxrhB2FrnTkNq1ckbXa07qeOJ4bIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B51FD1F000DB;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544679;
	bh=9/GLlFQXFxHTSqQJtCHDN2AuneXmK5OwEXMPKK3FjYc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hokECC8v2ANpC3AQL5pedeWV1y4IJSj925lC+yUdly+MOIT/HMUB4MH0jszNgiNMU
	 uLu5tzIREgH/xOUNOeKZx2rYPmBgJzZjrEqxYhvx8w2ILDncpv53BdQ7Du6/VIkyYV
	 0vaZyD0xmX6SnuDbQLaQpuK3v61ahC8GrUsbyRmy++UlpbWSjlwxhsL5xT2WNq4Ugo
	 cH0vxynaEv3EBi24AfElr7q0rJQDYqC5U1yoIUIEBTy7W4UadJYr+Aq9TZfa1HdMz1
	 1AYZj/7X3DThQ6tCGmaSMpFdhmyw+HA4al5OfysbSUExmIkJ9VQU/P+yn/vBBFlAr7
	 22SBBm3xjs3rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C5F55863B;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:30 +0800
Subject: [PATCH 06/12] clk: renesas: rzg2l: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-6-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1364;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=Wtz7s6MkouGD80iZIEIP97EVSKRXxm3R2fScNNxgs50=;
 b=lgytKlviWulS+ToKYG3rfgeBU7kHsjnZnTQCSSNTPBz7D9mFZptyU66lQso4Cj10oV7E+0+yp
 Li8lzccwwqoB+2jZKDik4ip6dEIxEO85yqB3uSMYd5pw9mBXHdVPtL3
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. rzg3s_div_clk_set_rate()
stores the result in a u32 and writes it with CPG_WEN_BIT shifted into
the register without checking for an error, so an invalid rate programs
a corrupted divider value instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: 62b1feac4858 ("clk: renesas: rzg2l: Add divider clock for RZ/G3S")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/renesas/rzg2l-cpg.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/rzg2l-cpg.c b/drivers/clk/renesas/rzg2l-cpg.c
index f6293c968bcf..50837f003475 100644
--- a/drivers/clk/renesas/rzg2l-cpg.c
+++ b/drivers/clk/renesas/rzg2l-cpg.c
@@ -389,11 +389,13 @@ static int rzg3s_div_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 	u32 off = GET_REG_OFFSET(clk_hw_data->conf);
 	u32 shift = GET_SHIFT(clk_hw_data->conf);
 	unsigned long flags;
-	u32 val;
+	int val;
 	int ret;
 
 	val = divider_get_val(rate, parent_rate, div_hw_data->dtable, div_hw_data->width,
 			      CLK_DIVIDER_ROUND_CLOSEST);
+	if (val < 0)
+		return val;
 
 	spin_lock_irqsave(&priv->rmw_lock, flags);
 	writel((CPG_WEN_BIT | val) << shift, priv->base + off);

-- 
2.53.0


