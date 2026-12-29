Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544679;
	b=VHfibQ9I9h6wbq8K4ng5XaEgeIfmoSSkCFHu/lB5450FFzRd/ZTtfDu3NcAhqiP1Hzxx
	 FFu4PvQ8HYLB6fSPPF4tgMSRdO+V7Ls4pw0Lh2/oqpUll8UG7G+4gd1VooHUgMrhu5UqR
	 RQQqvBJ3UPMFoxB2DOxvNDVa9rYS2+vZQX5p22DeHkXeaMnMYQp6ojLGpfjDpHI2lh2J3
	 YEX2bnCPnPHN5fkuMwPMexfXE0N8IFqPCrZIovRd9V0seEtzfRG2iliqwzEzUn1bY1rR9
	 qT+jiftgtD+yXzUKM28hDO1NwNkdlVS7ELI+nNw0mUe+Ime6rWKFrDxDJfU2f08U3qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544679;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yVXKC1uAXJJEaX+tCtaYs4/77ehWGtgpV1u4k+2HYMU=;
	b=nJI3vvlAPi+zsm4d/tToyoiGaX24pST5IuJpd3Thek0Gr3xhdPouMjxOTCe8ljd7014D
	 +ckxqQy9+rx6iF/aGvaB+LjCuesJYIhQf1AyIzcsyxVh26IBI1EDgqo6t3/i3ZuovyuT6
	 /bRxFeJYaHjNB02SZLIzmsF7V3xKl3pmdgc7vgLw1cgG48bar/43Ty5pjC9ruXXIYJCrk
	 /ptqC7eeFFEqnIcv9y+LKkqtMJ1LSPCvv/1qpZhRuuvpRYPDi4loNBwqAjF7ONc6E++Mb
	 +hjqj/2M98eqfi0KrHuwm/VzmsFjpqtwYsBEThJHTPDXlDuUlxg6dz/J2hWMuHKzIgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGbe0eOI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F44606A6A0;
	Tue, 29 Dec 2026 11:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGbe0eOI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544678;
	b=eNv/lwqzqwOTQT/0+88PnuEDLt1+nfuu5F4WF1NuiTQGUHxvhDGuxGs7EkNA7Jk0mweq
	 SHq1eIYSuisyadbCWWEgoMsh2ZsWT80ZMGmNAJ9Zuq7MLQnaQhbB0R1xlKlxosqnFlVYN
	 rTWKNSxjqRN+I069sygd+96l7b2gYxxGRUw94XIq3U+VwpLQHEeM3g4cwhsyDzRvXM+Jd
	 YUnxFYUMPrXh2jkxT46Ca0xLTJROo9R9ksY1rO+PeiP0u5UU0kPPH4e8k3CmNzGVlu7yk
	 h/jgnV3Rn5BTrPB8EBS3heeVT8QA0xx274PRp+pMxfItgts0lHQWoFRi3ybdvMXnauw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544678;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yVXKC1uAXJJEaX+tCtaYs4/77ehWGtgpV1u4k+2HYMU=;
	b=NcjDBI3LUfiHJCR7MwmQP0krAvoLp8hWaexk0i2pGxHItIoEH2m8D8snta/t0uJI+oEE
	 CVv53ANi3hW1zz0joniRv/Y0SRMtruzVNRq9zeHkR2r3Y1loivEUN6OCD9inO7XvSptpm
	 BbKir+ZfVRQcnyJsHGyxWwcNZy3NAyAjETRWumQR186Ie4w7x1PCz3RUUpt+vl95GIUfz
	 48nzBNnnz0QfH2/aTU/RIUlOBV8ZKXE2d5gfWt2zXTmMFQAK89oX7t+79EWysMYrpiiow
	 PUaYMadVe/UO6wJG+0G8GUXD8/ZfdPFPIQYN7c7oteVx9IML8meX75765Sxl4+jVk3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C91931F00AE9;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544678;
	bh=yVXKC1uAXJJEaX+tCtaYs4/77ehWGtgpV1u4k+2HYMU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NGbe0eOIdmoBviEwqDKzXhwH9k9e/o6Id5JD+NTlyyl28H3zVeYg/7sdJiOOv+QMH
	 yfXbr2kyrKvXjJadY6i40aWTKqjvPZH9b90tCYP/rzx60RcmlQ7vAKMMBLBO8Dk1G5
	 PsJTRd4CZ6f2h83tLrcGfJJNsqy0PNWX6sdNP8FQBlu3DeLJwiJFxN+aqEWX1i5FVS
	 opC6a02YryxAbAZ8jmI8iJ+N7dKnNek79JygFePkUQa75almUXsrTCZUd7PpqVgz1A
	 WA6ziAIyOowKil6n0d1p/hoEnSQaqJIEsAK663QkwilJblOMuOgp3+cgniiwQoZJSV
	 MW/0wnPOuz/dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E4DF5863F;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:31 +0800
Subject: [PATCH 07/12] clk: sophgo: cv18xx-ip: Handle divider_get_val()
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-7-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=2304;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=zMlGg9+z+8Fh/zH3TNO8gQ/vLGvU3QnUloDgNUpyhZY=;
 b=dPOWT1awMS75noUWz85nMQPfyw5ChxMJwz2yMyjhJEX0l0q1mtoDpORDbdxrpu7nyRx3wjr1X
 4aDrIqXPaZLBFmDvDzCCba0klo0HgP9gHocBtbhw9SXBMWGjARn1OOp
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. div_set_rate(), mux_set_rate()
and mmux_set_rate() store the result in an unsigned long and pass it to
div_helper_set_rate() without checking for an error, so an invalid rate
programs a corrupted divider value instead of failing.

Store the result in an int and return the error before updating the
divider in all three functions.

Fixes: 80fd61ec4612 ("clk: sophgo: Add clock support for CV1800 SoC")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sophgo/clk-cv18xx-ip.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/sophgo/clk-cv18xx-ip.c b/drivers/clk/sophgo/clk-cv18xx-ip.c
index e936e3154003..0cc6463abad6 100644
--- a/drivers/clk/sophgo/clk-cv18xx-ip.c
+++ b/drivers/clk/sophgo/clk-cv18xx-ip.c
@@ -281,10 +281,12 @@ static int div_set_rate(struct clk_hw *hw, unsigned long rate,
 			 unsigned long parent_rate)
 {
 	struct cv1800_clk_div *div = hw_to_cv1800_clk_div(hw);
-	unsigned long val;
+	int val;
 
 	val = divider_get_val(rate, parent_rate, NULL,
 			      div->div.width, div->div.flags);
+	if (val < 0)
+		return val;
 
 	return div_helper_set_rate(&div->common, &div->div, val);
 }
@@ -458,10 +460,12 @@ static int mux_set_rate(struct clk_hw *hw, unsigned long rate,
 			unsigned long parent_rate)
 {
 	struct cv1800_clk_mux *mux = hw_to_cv1800_clk_mux(hw);
-	unsigned long val;
+	int val;
 
 	val = divider_get_val(rate, parent_rate, NULL,
 			      mux->div.width, mux->div.flags);
+	if (val < 0)
+		return val;
 
 	return div_helper_set_rate(&mux->common, &mux->div, val);
 }
@@ -715,7 +719,7 @@ static int mmux_set_rate(struct clk_hw *hw, unsigned long rate,
 {
 	struct cv1800_clk_mmux *mmux = hw_to_cv1800_clk_mmux(hw);
 	struct cv1800_clk_regfield *div;
-	unsigned long val;
+	int val;
 
 	if (cv1800_clk_checkbit(&mmux->common, &mmux->bypass))
 		return parent_rate;
@@ -727,6 +731,8 @@ static int mmux_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	val = divider_get_val(rate, parent_rate, NULL,
 			      div->width, div->flags);
+	if (val < 0)
+		return val;
 
 	return div_helper_set_rate(&mmux->common, div, val);
 }

-- 
2.53.0


