Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544673;
	b=G3CDuax67XvE0gsi1XFaZNIuBBkFSlq1pSxbzhDogjL1WrXC6sjL8828CPywfIvaj1FX
	 /nlATYpI+VradDX9pVxuxNMxo76wapwGhvjkbYk/mgVRsu+YkpzlLO1/Vw+no5q0bTSn2
	 DUznEy6L7g7s19f09b5dfUJIwGe6YJ4XxYieNztO//NsSQIfEEmqKAwu4v3BLI4LwcREt
	 2USsc0v2ZJJQuP6P7NgWUaaY6qgHQ6K/Dxxpb5dcQTXjPxC6sSR133IkVlkDOcWfR63ga
	 TId/RvRi/cD2/6+fEQTw42Sf56a8nsb2GmM7IQuKMMpDxITWz7CQv8brGVpTytr6HwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544673;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IduydKOVtsU4ViV8h/44s+7KDSCJD6iIg++bcYDFGVY=;
	b=1F285rG1MGVr9EIpdHDqdVNpLjcYLrm1wZRoPh0h1j0lrF+oBguWPewrVJutIG298vNI
	 RdVETiT/6+j7NEfZC9lPRkv0XHzc9SisK1IOnK1fYnBp0sIQsx81EAtpjXahLxKNGN3t/
	 WqN3Rjh325RcfK0iZAL8JltBzhx4DDVP8ZMJ8Iuy5Sakds5byeN/Sp9UwPAID0n4Kwggu
	 AAElvUFlc6aWF0FbKDSGWZFmov2/5hU77pZe2U+HBHCzfNcqSHE9nNI7OAXcauh46anBa
	 mNGHZULxBEm9YlvxcOsTVyOSSaLPYE2hXIFpDsU8JJT8XH2Ykch+MEvlzC35CQjtnnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNlFMUIL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D17606A699;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNlFMUIL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544673;
	b=QUh7PdiTqgVYOo9rGHxrbTjfrRpa3zAYt04UOmxaBzTcuAIxSRv5HEfYpOMSgc2Vhtaw
	 Ss6LQRioW7SiwQG9anRxhkqnRkcMR8tsg7YmnnbcGcQapd742Vnp90LmjQNnL8DgEuHal
	 mu+lawgdKlLZrOWMlaK8ti8bGkmzNHMV9R7GlMw/hdjshXIPKncFoPRxA2CjRF5Js4Pfv
	 aASkPpL14MOTLK5LUxsAPWL/wNvsEaQs9CWsdA81vD3LvPBusETwq9jirsE0/Kn5kg884
	 fMT+drIt53AqvVE3QHxhckQMrBoIL4jjkbvh6B7z7UizErIrnrsYZlt9trBreuGuUxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544673;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IduydKOVtsU4ViV8h/44s+7KDSCJD6iIg++bcYDFGVY=;
	b=2MPDgP6Y+SL65TSAl4FX6gMSsT98kXNeZYL/oB7dQTa5+a5TW84WFEeI64mIa3dsz0yh
	 jRkZqc+undqp4Ny1Qi5KKrOtrqv5Bu/A+fzB87XzTPOR+uQDIiY8Wnq8hlycdm1msJaZ1
	 oHMWZMieJRBXrVlWzW+EvNI9xCAUUUTpVmQ8/v3ncjssPYZG53lS35Xh76iY4pVX8T3zi
	 q1d+XjqEKOkpKiWGWHsMD/VW0iarjgps9QPVznGHSvTReQL0f+5zxu8bpIdhqgcLD42nu
	 i/96ooUw3B94ydfuPYPcC13LFn2c08/+lhFG3YWFmzx7Q6gySliHpQqdEuKhUiFHSHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 95EC61F000DB;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544673;
	bh=IduydKOVtsU4ViV8h/44s+7KDSCJD6iIg++bcYDFGVY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aNlFMUILRyI4cXylEOl09RxkcY+8t7Cb3j4z5yFkKMcMQDhj7ipXaQEhSHBh8kal2
	 S+GNTv3AM/goQA1RRv1SEnlkRE8OMbW1rUJ7qOeaQCCHva4Qp4/AddTVKfx1yLH52v
	 F6S+1u100AoK/iWFyXR6KJLIIrZkVA8Gs8gTS05lomnCB5CWBwGpmpAZWrqPpt8JB+
	 mbtdC13DH3h6cIx5nFOPRqQfmGkO7+xCQC80BAxRidsdchBrr2+Ci8Tzl/M7wI8zO+
	 zHuDkOj2AxhAdjWWMwC0IIrKKwdumtTQpFXxLSzrtgsfochCJbnE9CAtz9M3+LclST
	 6m4V0FhXYBANQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 40CFD5862B;
	Tue, 29 Dec 2026 11:44:31 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:26 +0800
Subject: [PATCH 02/12] clk: versaclock3: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-2-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1472;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=k7O1NYnfGzWwePaGmaQsNxK35SBCyILvpi9/YCSEkkI=;
 b=dC+c0XmRlqoCcjI6Dunjskg8uDSHu7vsk4yNpPN6JomOgCqxE9a3zE5+CNUy6hxWsUm7bWT9c
 Nl2WyjAduIFD4LsOizYgZLiDuz51gdtOvY0VtIVVntHOutfjTq/Yf/u
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. vc3_div_set_rate() stores the
result in an unsigned int and writes it shifted through
regmap_update_bits() without checking for an error, so an invalid rate
corrupts the divider field instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: 6e9aff555db7 ("clk: Add support for versa3 clock driver")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/clk-versaclock3.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-versaclock3.c b/drivers/clk/clk-versaclock3.c
index 27b6cf70f3ae..b9919764094a 100644
--- a/drivers/clk/clk-versaclock3.c
+++ b/drivers/clk/clk-versaclock3.c
@@ -532,13 +532,15 @@ static int vc3_div_set_rate(struct clk_hw *hw, unsigned long rate,
 {
 	struct vc3_hw_data *vc3 = container_of(hw, struct vc3_hw_data, hw);
 	const struct vc3_div_data *div_data = vc3->data;
-	unsigned int value;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, div_data->table,
 				div_data->width, div_data->flags);
+	if (value < 0)
+		return value;
 	return regmap_update_bits(vc3->regmap, div_data->offs,
 				  VC3_DIV_MASK(div_data->width) << div_data->shift,
-				  value << div_data->shift);
+				  (unsigned int)value << div_data->shift);
 }
 
 static const struct clk_ops vc3_div_ops = {

-- 
2.53.0


