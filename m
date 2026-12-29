Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544688;
	b=tu47y0wjhSUCioCF2lhIWG3HA4hCbVyK20tqEoHMbR1FFBDWxMEWhHujEidJ7tvX/lr7
	 EA8YhQvqdrzOqoTmMdn6bBOXOoQ2dFYLpMTKV3BbDUJOdSjWns5Yhots2ylPESNvzECoN
	 p580QnL7svAL/0lWdD7rb4Ft/AXce8NIvpBgkb9/xcC6jzOxU3jhJyPQFjjbvOnPT6N3N
	 ycHPCanVD1PPPWAEj19TZ4vThuJ4m95SnXiPmtn6dvpidVbf5Yo9uKdyPgLvp3f1M2H7b
	 uVzkkISqJIrnot0sAYFa/f+v5C0rTtSD5Cib14HW0snO28GdTeBLjh24pncpEmatEsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544688;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qGSyihpoor77LWXeDvgE8Ac/8sx8lm//+QWwuF9tn40=;
	b=40s3bRdoFpMgiCoTqfViXrdme8wV4oR6D6muxa7ys+eY2R5v7qnhb4aaLDv1r1nnAHzR
	 aFvg2CMCD5mYmdsV0PPp5oEY0puc0IJm5EoTdq96DDt4upUijtMLMgg98Xd/ztyUYdj5i
	 jQXmdfdUSg+GiKSFiSFRRqpK8ZV9TXBz0gG6PA4vwfnRzAAsIQvHIqVCOwuP56VcltAd3
	 5btnvISfOWjhhuuJo99uNgWnmtoqMI/gjONhmM6mhmynNmc85ee4SXUUoj1lADG2nLH+D
	 ccP3FBRYsCIciLNSlE47tGwSJjERkcodprpR1QibKJdpLtcbVBS//0Ah2CFPynHO0lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/Jl1qWo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D4860A260E;
	Tue, 29 Dec 2026 11:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/Jl1qWo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544688;
	b=qDxUIYhD9ffkvYYWtJLgEFleDwUI6peG9mHOo+QXHejdc23g+zn7zco1loVcU7gAeuIK
	 lDIvH4O++K/2LUwTT+i7NESrPCumr5j6SQQISwYHBIpXuy/KvlYLxMILvRJZypqX3AgXy
	 a9kr7I3vJp+Lsdaa6jq9HGH9nAFSscf4Pe4wY1agitZzZzcv7v44hCWb8OmEvIqbyVpZV
	 f68myAfjGzG6o4u1/WT59UcuC9aXS12ydRLfk/jz/EXDKftdrkUKcIx8Q1ozBtwE1Dc5X
	 PXQPLiZk4vPfN0pek2jpcwSsMVFF48sPdILJPde32wDyf6Z9vioCH9bYqVJF0HHI/Gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544688;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qGSyihpoor77LWXeDvgE8Ac/8sx8lm//+QWwuF9tn40=;
	b=Sv5P/OjLoTog59jP9fRZO6HmIHW8ItxTXC9fI8GX/97vplX+9Pil4UTqmNmM4l/TfFqn
	 SCMqazwBVnh55K04ofsbtoLcdk+jIgQRheb2+A1ZRb1na/wtZxQNK2E8DXk+CsSSO1zS6
	 9bYqSACvEivrXFSHXSngwu16ELmaWrHuAAx3fHNytj9ofUwZ0vL17pbsjVg9j0XAACXYs
	 2sspams+8vd8Y7Y+FKDlsX1WfeZ4XxM+5+8NnXpZLkfSYTuCHqsGmOlj1FUjpP4HS4ow5
	 SEbyjz5d7+gnlrCMEqkVHLZm1nRCw+7pO7612hpWQsV9+B2mmNz2AUzdAWCghG4+XlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 866FE1F008B0;
	Tue, 29 Dec 2026 11:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544688;
	bh=qGSyihpoor77LWXeDvgE8Ac/8sx8lm//+QWwuF9tn40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d/Jl1qWoDVEkKBs8WNlbj+b8ZjCV9E/YOZ7Fg/K5iaJ8KN1yR1tz2YPHhJY49ktEj
	 3iBkdEmLt9lMbN9PNw/EpSoS/sGzEeM6+zr1PI2Bbk9VUU+31/Ib5DR3FyxSKsygvL
	 TxdwBceTG5j+JsxYea4f+wps6VeEGAe6ZplaNaJX/mzxXGXe5oA8uxX3QEd5UALIrK
	 roVXxq6ENwd0relTrRPtrzVsI5ZNnyiOYpoay5aMJzG2nQxifVcTw6RC1iQgB3nZJ8
	 47woS2OW8+Giz9ES/IpEJKD4aACYu95hCzPM5H79fEe08nr22Sui6Y+msz/JUlZoSr
	 xHWWCrA50OKyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E29E58646;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:33 +0800
Subject: [PATCH 09/12] clk: sophgo: sg2044: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-9-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1232;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=X34YJiC5g7/hLXTk7puK+KVCmfpzugFAGSuOkUMdcF0=;
 b=u7LdjFGKIfycQ4pkdVPmHOxoI+3lUOoUxrlVRwWa35JrqgQ5Tw2SRWzwSCWgruErsiyXi9uXj
 B/Dl02SKac7CIy2+tKAtjdv4vFQujQsiGvSAICAGLxMOP1Og0DsEPHi
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. sg2044_div_set_rate() stores
the result in a u32 and passes it to sg2044_div_set_reg_div() without
checking for an error, so an invalid rate programs a corrupted divider
value instead of failing.

Store the result in an int and return the error before updating the
divider.

Fixes: 41b08610dd26 ("clk: sophgo: Add clock controller support for SG2044 SoC")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sophgo/clk-sg2044.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/sophgo/clk-sg2044.c b/drivers/clk/sophgo/clk-sg2044.c
index f67f99c926b6..f031e6e9cd57 100644
--- a/drivers/clk/sophgo/clk-sg2044.c
+++ b/drivers/clk/sophgo/clk-sg2044.c
@@ -178,10 +178,12 @@ static int sg2044_div_set_rate(struct clk_hw *hw,
 			       unsigned long rate, unsigned long parent_rate)
 {
 	struct sg2044_div *div = hw_to_sg2044_div(hw);
-	u32 value;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, NULL,
 				div->div.width, div->div.flags);
+	if (value < 0)
+		return value;
 
 	guard(spinlock_irqsave)(div->common.lock);
 

-- 
2.53.0


