Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544675;
	b=tDFym5w4HnVN46nk0o938svpr8vCorqGlfPCqHQyP6Ll5dW5z8cFLJonKrIBUXi9QR5r
	 Tz+UruZnmbr824K24/QqLog7qiZQ+IL0nL0z2VvWN4DFHNIH+xH+gQ6P57HRRxPb8L9v4
	 prdFrtoigDodwfn4vHV8AB3LQy3nLEL2QesqhUG6rHPjMJiAbnTxSLmZjTeclhorSX/Le
	 SuBR52h9uSN35ohRHsb+6GjpQPMfOmFUjJE8pnwiaw93D/VZOMFxK3wpot2O2RCq/MRUx
	 wg8B5hlYc8qTF2f8ON5itLmKhR8vT5AZd2mCYgfxcd/VGJLIn3k2SOzS+P4k7HlOmGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k70L9Dj9AB3c6xG1l4JV5bLh+npelPoak2dJHx250zQ=;
	b=CilvZx/YbsPFfBKXTU6/p5l/PRjyeQX2b3GYboxdHjH8wZc9jFLGH2nt+SzJvRWxsxlk
	 5+H/FC19fTMDxzL/+EcpfuQebZXBLpuWyCCHaM0OYzQnGbbmIKdzxW/V43WlsFcI+VdyW
	 d1OCz27aWCKnxaEcIrvx8vl98cAucgXKuueA1HaPSubOrbjYyKe/sFDpUwBGR06JLx+SU
	 UbiIQc0JSxVdGEGihzPrZQ67hiaOr+/o6cS3xnKgONQuobpW6dHBN9pe49fH4paX0QKQw
	 Jb+lKzLazG6LsEg6KjJ5Gdq8sfcsRsiejK/QVDwTi28FMj5aBlkF6gMW+CuYvtIV2CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BnOJHwu/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B56E606A692;
	Tue, 29 Dec 2026 11:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnOJHwu/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544674;
	b=yWLH0U4hPvgGdGqAsOgNWr0YcxS4M+09VCNiAMtksVqY12YvDr3T5Xeg9/44pOaAL16P
	 8n2boKGBjHmJH9D4xm/v0DcbwBRt/Ui3MR+cZpqSmdl0rPOSPmZAKMBnWIVidOp9nkWx7
	 plRRUeqT5TqtyBWoYl/pj6/RTN2sRqI1PV2KRJ4iGu+T+b72KjeLf3KDxQoD+9ehrXRWk
	 xzgOOTtG9y0HgMkThU5PUyEh99IfiZTL07o3ILNBYVcT0iwdZveHgZIwCJZYLlUtBJoM1
	 gKSMS+UsW9aAi26kdb/yYvBbdEBZWJOzTE23cne7l0DfU6IVbLi/vb/5gUlpL9OB1oA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544674;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k70L9Dj9AB3c6xG1l4JV5bLh+npelPoak2dJHx250zQ=;
	b=e1Jc4DitUe7Odti1FzRBsPFe3RuiKZdCjfJXQlXBuVfzfIAPkqbq6ZsMjVsC5M1cLNNU
	 LozIq0pZRgBQV8vaZuEvyh3vCuxYc0JG2kziLZauiVY06qC3fmhHKK1u4QFqo/o6jn4kj
	 zRt7JXAl+1PvzZB/iuU/rO8AXmtxRdB9x6zw3hp4+g8QxTnFJHI8xEXElrgYqVKw91quz
	 ocJ/WQjgH9J7zCbnDxeY3/j71md1sd//jXsIXguAPWAClu1bAQUAAZcmiv6e7vHwkPd1j
	 1kn3kYsF5DquK+sjKwegq8SFWcCVteIFeMUmK/llufWlG/u4YtxwKv4aQieZwxNQJYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02A4E1F008B0;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544674;
	bh=k70L9Dj9AB3c6xG1l4JV5bLh+npelPoak2dJHx250zQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BnOJHwu/xSu5CvFoZutunsIsqFAhSzz0zmuvY09e48pDTcsiWpb3g0et5hXG0J7k1
	 S6a7fyNK/F0jLQyEsI4wjm2vNWmJ8pTnkvmm+RaNs0Gn4axcWfePLQ2FtxAWFCtpuV
	 JvSjfLwmhDMwzeFWcs9n30fMpciG32H/QUpittfANdHZW2VgZGmttP0shGdGExK9I6
	 MwG/tyVF3+ncJves4f3+r6+vp/n5LGXGXZ3P8nU1DH3MbP3Ft2Lp+x5McV4g3kJUCZ
	 HiO24qoRP+mfR+t5EErTa+TvoPuM3K15ZA3qIR6BW+mEM7+Mum6w9N3wmkKykWB/W3
	 EnA/QPqzX8eAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8508C5862F;
	Tue, 29 Dec 2026 11:44:31 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:27 +0800
Subject: [PATCH 03/12] clk: hisilicon: clkdivider-hi6220: Handle
 divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-3-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1360;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=lZ44G2xqZmHW4OSv/ylrz7HiP9R8/UxQpwMLeTkHnpM=;
 b=0JZCMtC9YopckvkaKYf5JQFcxAJrBo9uamkcFldA7OCy5h0hEEY1Dbmxhk2p8BRQSI1DqwPPo
 IZtinXLO0EvCtR8i2yh47PO3ov1twkci3lSc4pfHCDmdC7s4lBWlcef
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. hi6220_clkdiv_set_rate()
passes the result directly to the register update without checking for
an error, so an invalid rate corrupts the divider field instead of
failing.

Return the error before touching the register.

Fixes: 72ea48610d43 ("clk: hi6220: Clock driver support for Hisilicon hi6220 SoC")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/hisilicon/clkdivider-hi6220.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/hisilicon/clkdivider-hi6220.c b/drivers/clk/hisilicon/clkdivider-hi6220.c
index cc53d0a33e3c..858348ce2a18 100644
--- a/drivers/clk/hisilicon/clkdivider-hi6220.c
+++ b/drivers/clk/hisilicon/clkdivider-hi6220.c
@@ -74,13 +74,15 @@ static int hi6220_clkdiv_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	value = divider_get_val(rate, parent_rate, dclk->table,
 				dclk->width, CLK_DIVIDER_ROUND_CLOSEST);
+	if (value < 0)
+		return value;
 
 	if (dclk->lock)
 		spin_lock_irqsave(dclk->lock, flags);
 
 	data = readl_relaxed(dclk->reg);
 	data &= ~(div_mask(dclk->width) << dclk->shift);
-	data |= value << dclk->shift;
+	data |= (u32)value << dclk->shift;
 	data |= dclk->mask;
 
 	writel_relaxed(data, dclk->reg);

-- 
2.53.0


