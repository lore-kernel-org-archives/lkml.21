Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544680;
	b=BEmqRHfSC7kEavm/G8cCeqKxgudiJIBwt0KZllVCGJI7nQJbKofNhjm0q9nNUUqOC0uO
	 CtVcCI54Zc9EhkHFIusGRpX3zIgJO9NuO3li+OaXdKT5/MYw32RCIbY4qPjiZOqChCPDh
	 I0QjNaG6vC/P0ftLk0GwoW4cChhTxDMPlLgc1hwYUgPCXTK68f9hjix9VRmwD20tXxV0V
	 wQcbA9LxIcptxjWuLvAgypm2PpyWFUOOKHmmV/2Ftm+aVOdOvVKhpV0+0SJdBy7UqRfSH
	 yrCO85MYOf9P25yrMD4VjYfLfuuLsX6kZlcbpjwGE/XY8Tu/gmLVMnDJFoBnXitUn7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544680;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5GRNe8PyToI9feTYgXGL3EtsYUYjgXHmWhTw/YPAvg=;
	b=NJXDtcrK+wlSys3Jv+k+GYUSsQN6am474FDqHOGXa/CXcwj3aDJGVso3RluzYo6FuLC3
	 Mi4GM5av6/WlTFlJKuj9tHIn+tw3vRZ/LmTmI52zsqOCXz5U/i/dwfFchxm/34FnsTTvR
	 LUepQTK4CblcHCaeXn3p7upK1dPKixk6wcDC0ySvog35Hn/wXg5DrnMZQynLrxHrWFx05
	 NrjmfTnHcz3SM/Xo0PrkAayiF6NSi3eBBoqPeeh15sUGDMwrc1vItooRekHiPSNgTQBB4
	 RwVc2/dH8TtkuKwvHXN6geGmTemTaTqwtuUbvX0RlW+gTo8J18jKkr0DM0dfYKaUzEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKGr2hri;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54D8606A6BF;
	Tue, 29 Dec 2026 11:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKGr2hri
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544680;
	b=Cv57kVFN7Vyv/P3/49IBWsRwXajLmdwqiN9pZ4BjVv+b5d0cxHhI6Hu+Vl5G/Ge2OpGh
	 Ys9uepaoj7sAQ+6H61opXDdqMVzX1vVNb8gUyntcFRIGYgtHQx0g4Cn0FctiosLUAp5DU
	 Wd6AyN61/Ng0AQGnI2aNvbvfFzWkJzidchRWzcH6OCAPrgtAAZCMfAt4JhpBKOlqniCPb
	 hi759IciWBI10SYbQ9W7to6LBOM/51mS6r5ry1rMgUBehgzL9aUHPDzkmzXz1Gi5/E7vK
	 /hSY0UnULr3Ka7/yBfQhjjDNPXVmdDKUgpkHKCif7B+V0UsvrNAMUaVrIZGCtxIpK7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544680;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5GRNe8PyToI9feTYgXGL3EtsYUYjgXHmWhTw/YPAvg=;
	b=ZTfRaBK9V3c+lWu2/+y4skHwxuk5E1AOn+sionC/bqi/Xx+Ip8na9ut7AoJU6xfUr5O9
	 wQ5GJj/szvQnUlmvkvnaX3CsWYNk4HwPl29EEAGSMZlHZUKsW3Maml8hh0Y/z9erxH8LI
	 yMxTR9KxaSbLgdu3T4FGZXZy+zGNTRQpBYkIvbjertJC+1ZcZH0D0J/1OUDyAV+fQaS5D
	 4MXLT19TJPxJ3P4DRXsZpV8T9etN+8V+taoHKBPWFyPtzRU8Azxs4I4U21OaHqcYphpcV
	 gTJyB3kNj9D9R3drlP8RkjMEy+Vm5GJulND0Ws+T317lSqrmkaJe+6N+NsXK16ShhHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0FA8F1F00AEE;
	Tue, 29 Dec 2026 11:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544680;
	bh=d5GRNe8PyToI9feTYgXGL3EtsYUYjgXHmWhTw/YPAvg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GKGr2hridSfx7ZdlAIhwJwOysgWkS2n1sIxkVAmL9MxFWwvaDQjB1xHA/zK087bDv
	 fJPvmECkmH8nC9CucqsjjZAyT3EnCCrV2fCS00t2l4MTx6MCCc+bKCSJYPDJ7oHBln
	 LDIRO4vmfcBcE/F5tPdX4uhJliJoYUzBhmQ7jlZtvS9tceXY+eKP4w0rKW7nS2utB7
	 VYFnn4Kybxip0OQMzfPunBBlLzDr0cwpmjzbwveDFtElYwWS7jNTpDCGTdga9jiOVW
	 VDIB29Stbkxei3PpSSTpRtvs0w6oD67J1rnqPi267/uFRPiN2gWEH4XFRuBfa/ca2k
	 FKlql4s0E4eew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E24C958642;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:32 +0800
Subject: [PATCH 08/12] clk: sophgo: sg2042-clkgen: Handle divider_get_val()
 errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-8-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1634;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=9Y1ZL5rQo2cXCbW+Qo9Tq2nPcn4l5tXlE9DBPhBeDA0=;
 b=gtalDBJ2DviVX9g6m6oP5KqiWZV0X4reKUhuWsujKheABtmGIqxi3tnt1yFspE/l+nonYoAWg
 axaqWAG7Ux2AVSsQLQNFcAtTHEoOqF2h0XTDWewsuZj5A7qDjxCLYFV
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. sg2042_clk_divider_set_rate()
stores the result in a u32 and writes it shifted into the divider
register without checking for an error, so an invalid rate corrupts the
register instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: 48cf7e01386e ("clk: sophgo: Add SG2042 clock driver")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sophgo/clk-sg2042-clkgen.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
index 9725ac4e050a..1fa8afa710df 100644
--- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
+++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
@@ -205,10 +205,13 @@ static int sg2042_clk_divider_set_rate(struct clk_hw *hw,
 {
 	struct sg2042_divider_clock *divider = to_sg2042_clk_divider(hw);
 	unsigned long flags = 0;
-	u32 val, val2, value;
+	u32 val, val2;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, NULL,
 				divider->width, divider->div_flags);
+	if (value < 0)
+		return value;
 
 	if (divider->lock)
 		spin_lock_irqsave(divider->lock, flags);
@@ -233,7 +236,7 @@ static int sg2042_clk_divider_set_rate(struct clk_hw *hw,
 		val = readl(divider->reg);
 		val &= ~(clk_div_mask(divider->width) << divider->shift);
 	}
-	val |= value << divider->shift;
+	val |= (u32)value << divider->shift;
 	val |= BIT(SHIFT_DIV_FACTOR_SEL);
 	writel(val, divider->reg);
 	val2 = val;

-- 
2.53.0


