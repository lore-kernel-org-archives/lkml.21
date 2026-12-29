Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544691;
	b=Hu9NWZqIW02xioGyLwhbnlRO8Icks5JW8XputXQ7bWdOmW/ByoT6U2Bim+EA6375sQml
	 jLoj8P/c4TEtgkpex3qO0TSMVf0gvO+CG+DL1MkyOWQmoNaVyGv/RjAEl9wBTEQ3AYGiB
	 ykqGnpwt1uVdqvipWVWT+pbl6epVud45KS1ZYV0qh2k5P/jicuzmqP55uMdLpPaiNIifb
	 vadRqp7Use/VXPbEnEKaEnff9K3MHgnYt6rCM2hgF4wzoIgcnjC7ZHoM9dL4ao0B3Z9z+
	 F5TvxX2Dyi/bUoXwywgXezpV9fqdKp6zW6g6+2fglmJR9ExVPznQsbOXaoEmYT8L1tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544691;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cLzJzBeBEjTvTqoEJubBZnmrocnm8pHsFLI6twY98aY=;
	b=r4EcVF443kM56uGEZ7Q/NhPU9Q1l93TwqMGit+hw1n4BJMS4wxFQ42MsFr5Ej41Zd7zv
	 93lxgN/YN4ZRpqnVtmJJlGDAP2aFVGAOnuhWjkmB8UhbPMzs63oweC07QvcarkU928Aya
	 Yr9e4T2u3a8dTpmvOUhCWVBNSiL6UsdeTxNtGSR7WKE5+xWb+o0sZpIw3/lUh9QG3sYVs
	 hcI8j3xSAD6O/Akertr8KpxnbkA3luEiSL2OiuMF7luAYypGObw1adX3EP4QwvwR7trtb
	 pLyr7rlhQEXricYDVhgzmSSyx6IQTYUnAkBnABYHsv8Xc68Wo89PZynVnQzC0wRjszw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6RiUW6m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732CD60A262D;
	Tue, 29 Dec 2026 11:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6RiUW6m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544691;
	b=trpBMkKBH8TeCBM+SsYEDXqH3Wo/EuLZ0XfZtiLgp5+ktzqD0G1+aiZHdwA1dEa4rv8G
	 ms2kZ1ZQ/ITKd88jilaL/xc7f4v+5BPRpOcn5V1QKYpV5V+cWwu0OHYYn1wVmlwOKMCRp
	 OLxE8LD1kkZYGFXcLRIZ85hh7YKJOrn+QR8HUcmv7D1mex54X/16oylTPNu0TiRck6w0e
	 VJzV6yFAXfsECWe7eTln6qtssIYyGmwaLNeIyzYZgNLWwC1N2BUMzWAm46KqtUsRdLT+A
	 /q5Av6VQ71xW4knfUoXS6N27xUwmMNSJySBp3b9dJQC0lNaq0Mx0DQlqWi64hh1f4ag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544691;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cLzJzBeBEjTvTqoEJubBZnmrocnm8pHsFLI6twY98aY=;
	b=o6wJWTXahM51Ld/Nzu7YHdnn5I0rX9JzfMkietj96th15FdLqXb8G7wsOeQdAHPKTxt2
	 HUW8uALqgLR65yienxTIh8eApfMdNZIZzoxt9Hs4TaKlnDO7rbSfbTdM0LMpQAKEKAAAD
	 tIQ0oyY3mAsGVXv+fgAdJijlhKIkSj8RXXrVO598YQqhIWyzfFzsJJe1QHzKgmxoE4lah
	 GEV9JVMIcz9RvqR/W1sJuHIQA7iSRKa0nuJgd893QUieRxqtW/zlWrtdajCGFYHUkU1Yk
	 EddAMLMoLJXx7z6tRFOXzmoQsNXM08Y648Krbc0lKXIhY9SdPRQEquV5X6X9dZWOJew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD4071F00AF0;
	Tue, 29 Dec 2026 11:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544691;
	bh=cLzJzBeBEjTvTqoEJubBZnmrocnm8pHsFLI6twY98aY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h6RiUW6mofvYIhowWTOUn2/7eyTusBAGMOf58zlGOlL2qIqHSiMwfu+NIMoWygFej
	 EnUH0b0YSQm/YFnKfbp9ZbewUUwnGKmCNHD0JV1fo5wdPYOugkDhDK2Q8mjeG5CT4l
	 OI/y6C3363D5gQaKfcbC6mVIr3ZSR3tS0TSqojtAvYNKvpMAp++DnvpdbYtedqV3/O
	 8c9WD3u60teXtbZWqT+2FOc7KTeSSD0kt4F5n2VUaWHSp9yIjjwU0yBf/8t88Pjlbn
	 Mhgf1Q1Nhol4CO9ulxWS2Fd1otkLvZY58oc5SsJ0HGN0nNaUiSyE3CKdxOWqxIYTIt
	 XBYfq0O9BrdgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70BA55864A;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:34 +0800
Subject: [PATCH 10/12] clk: sprd: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-10-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1404;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=cM4L2jaLdJ0ed+jYj550A72wgX60j82caZCuj6dvMb0=;
 b=75lIq7/OzciRny+NXz3JwKqafXNgcDYzl0tvMFfF8lM7FPcdAzMw+ieKAdJCtqzLai9ww76rM
 jKJBdCMjV1+BXD1jPfIWFQDyeglIQg04TCUvl/1CMu7ASBm+WvjJ0Xs
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. sprd_div_helper_set_rate()
stores the result in an unsigned long and writes it shifted into the
divider register without checking for an error, so an invalid rate
corrupts the register instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: e3f05d3b18e6 ("clk: sprd: add divider clock support")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sprd/div.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sprd/div.c b/drivers/clk/sprd/div.c
index cd57163a7204..a00a3dfce76d 100644
--- a/drivers/clk/sprd/div.c
+++ b/drivers/clk/sprd/div.c
@@ -46,17 +46,19 @@ int sprd_div_helper_set_rate(const struct sprd_clk_common *common,
 			     unsigned long rate,
 			     unsigned long parent_rate)
 {
-	unsigned long val;
+	int val;
 	unsigned int reg;
 
 	val = divider_get_val(rate, parent_rate, NULL,
 			      div->width, 0);
+	if (val < 0)
+		return val;
 
 	regmap_read(common->regmap, common->reg + div->offset, &reg);
 	reg &= ~GENMASK(div->width + div->shift - 1, div->shift);
 
 	regmap_write(common->regmap, common->reg + div->offset,
-			  reg | (val << div->shift));
+			  reg | ((unsigned int)val << div->shift));
 
 	return 0;
 

-- 
2.53.0


