Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544687;
	b=KvFd0He5qIZZ0zoPZxKSlhZ6gSOGYhfW02JFAZ8k+DuHOap+SQdfhZV+AqyXrcZ5eH+Q
	 QYuwGOUQEsL+yJsnOpdWibinUctmoBNkbuhTisZFh2tktNNbfxov6/Tkni4kUqNXRbhLg
	 Ts6Wf4FUEvrjIsceo4pdw2yxFABo46OyBUz6FFt+1NUlajHuho5gwVDyT6UEZFDrUCnlV
	 WjfRTvH5WCNTmYLHfYRIks1R/Hr4uggBoh6//Gje0AGcG9/xSIEXftMMXOyKRxJbi5AKb
	 kUQhyOW7Kb0gItzalmKECfBIllZqR3k9cz5ZOJW5KuV195XfbBiKyqc817QWinXJsFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544687;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YAalowTMk8MzgBES+H8HMdwqj/JRdEq7MpA9hUGG+yE=;
	b=0fy12kBNKxurXobmrujM6EEUI5b32WDfqpJ2P6yi7/IIXCIA4OKVNnPHneQvDoMyeclh
	 QN4wALa6/zXTeKpphI56ENu1qp3bKw1uQb3wrAyWqIPFovFfeRkKxzOfl1c0ETmuVPaIv
	 fmOg7s0iLsIrxVJlreZrz2IKI6/1FlOl3oj3G11DTTAaw87S59nv6Kakt5JKITLLQOxPy
	 Qh4bF6HrVfxQD1utf1wDdEdGWRJy7KiklnHuKEhVkt9Ef3afl56BCBwgX58IE0kjbpYam
	 NqIQ+CWZ437c7RrIpkn8Lq884N8wmy080W+BCQgMmmuEZLz8SozlgKrmowKKL8G3XKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=id5Mayui;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9468606A686;
	Tue, 29 Dec 2026 11:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=id5Mayui
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544687;
	b=dsafnNsZjaeVktemDnC7EJGgUAr6fxOycm5vEox6MK3yOReWXiR404+fF6kwOfxHB3Z5
	 Q+sRX143DlQTmXDIxtHIXWPyHkK1K+jIelDNJ48l20mzDcDrj1Bm1+RlJekBCplGBXmUY
	 98ZmLdQ9I1E0RPeR/YiPlOVWXH2nGw47PPvmlmGy6OP/kb/L9L1fcMNhE5cFdyPpwo8uz
	 MtlG/BqCUM1d7HrkbpHQM3YjZ6U+PXLhMFSUtpMcqu5eOYg1jTlW87GdOyiqAMl0fwsVz
	 OenJovSOAT0jkdBfH5IJ6sA5ridWXQgOJXsnnTcjmpYbS5IpBb3MLmc85Oa8oopnfow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544687;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YAalowTMk8MzgBES+H8HMdwqj/JRdEq7MpA9hUGG+yE=;
	b=pMrJ9RbRQpF0KqG4DqegOA7PbsqzDvxxB/yzg3rwWyCTJcMy/Ffbx5WxQO7/nETTUgRh
	 DmPsI6KQSnxFek2uTI/pcXqLcSLvGmZylMPNS/eKujNnd51pIkIcj6XQItc06vKEneULM
	 PBjNyE+NdS0n5t6B+DmIcNgz4zjSqLtZBOyNqMPK8rnL/9jQGsClHU5XJhzR4L9yjSqrP
	 GMKhfJvTX7tz7/KUTxDgOzNZ8AB3EVMmKSOMiTRRA9YTmbbcyzlmOPNMyQsBC9sXXpc+J
	 6o/QdKIpEvbKTGGF0gZJsnfPEiG3KaT/E6CWbhWkzMR8d0/p/1gn71HniKVrnJJXBbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BFFB1F00ACA;
	Tue, 29 Dec 2026 11:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544687;
	bh=YAalowTMk8MzgBES+H8HMdwqj/JRdEq7MpA9hUGG+yE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=id5MayuiOdFBi+0K1HNFBqc/leHS/R3aj++iKg85ombyuPcBJyrYUbOQKE+x8V/RS
	 Qe63iAM6KP5kkTYLbtTbBqNQeUDw86r3LomtrL4D4yxESo/3KP2LWtro+nGZz9f48a
	 YAZdQdwCYKPdbeoAqw2JXrwRPm0YlvqO8tXlERQhJdUpwOiGtGcWNgE5ABmFoZ4uPb
	 2plJ4JhnPjUmAN9cTUpRs2h7JFpyu4Cxv88W6lUT806oOHBxj5B502f3Wb7p4d0THT
	 QS5i4qfOIQOwvSbEPJLIx20ILJB7rfxEuLC94muskCipJEpEOJildL5hKiJfnyCM7s
	 V5v/SblJI5iug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B5E405864C;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:35 +0800
Subject: [PATCH 11/12] clk: sunxi-ng: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-11-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1720;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=QLwS+lojQPR2Yz8nCusfSg+1O3138iYCgMX65WHMAGA=;
 b=r9I3PxRmuAhNAetzTLIxHx/XljleSYh2ZeGbQEoEudHLzk7HyojD+zACFN0PV+P/QZJVJ/JVo
 qMdA5wTSW11CyB6b/mSgh2m5cHHNwfiiJ2+utFLIJu9UoR531TvPvG6
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. ccu_div_set_rate() stores the
result in an unsigned long and writes it shifted into the register
without checking for an error, so an invalid rate corrupts the divider
field instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: e9b93213103f ("clk: sunxi-ng: Add divider")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sunxi-ng/ccu_div.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu_div.c b/drivers/clk/sunxi-ng/ccu_div.c
index c385e0160f13..c27be7be8168 100644
--- a/drivers/clk/sunxi-ng/ccu_div.c
+++ b/drivers/clk/sunxi-ng/ccu_div.c
@@ -103,7 +103,7 @@ static int ccu_div_set_rate(struct clk_hw *hw, unsigned long rate,
 {
 	struct ccu_div *cd = hw_to_ccu_div(hw);
 	unsigned long flags;
-	unsigned long val;
+	int val;
 	u32 reg;
 
 	parent_rate = ccu_mux_helper_apply_prediv(&cd->common, &cd->mux, -1,
@@ -114,6 +114,8 @@ static int ccu_div_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	val = divider_get_val(rate, parent_rate, cd->div.table, cd->div.width,
 			      cd->div.flags);
+	if (val < 0)
+		return val;
 
 	spin_lock_irqsave(cd->common.lock, flags);
 
@@ -122,7 +124,7 @@ static int ccu_div_set_rate(struct clk_hw *hw, unsigned long rate,
 	if (cd->common.features & CCU_FEATURE_UPDATE_BIT)
 		reg |= CCU_SUNXI_UPDATE_BIT;
 
-	writel(reg | (val << cd->div.shift),
+	writel(reg | ((u32)val << cd->div.shift),
 	       cd->common.base + cd->common.reg);
 
 	spin_unlock_irqrestore(cd->common.lock, flags);

-- 
2.53.0


