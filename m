Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216453;
	b=SOtGJEDA3/r2Uo9E1+tV0KkhzTvGF7J4ol1sxdpH7igEQJSREr+rMfb44iBSAf3CepUU
	 A+H7iaIH3il5zYxPTrf5lj3rdMqnHYrbZ4bcqiEJdxm/eNoY2u/eDj02aqvRlAonZ30ym
	 nAeu8fxltx0XtxA0UwNQRunl3OsY/nm6IDpPkahHkz4WUWz3skrPaWt7tDLYRaesJ2cIR
	 1UwdQbJBnQcfwFtqFJymC2sg/BeT2Eg6NuKWXSlVMgUKr5yXz1/E22g3KVGe9Y3O6BUqi
	 r//wj4G6hv6EYYvMe2DdHMXIrAm4eve2YoxOA+rBI3IJxQgPEWz5RasRPi8MJlLsz8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216453;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	b=g/sIIDLUl2QLo3O0Yq2GKMw7pP5OXfCOQJSrj/Oz9pA8syycS0Jy1HwZkbsok8TUCsBW
	 1EfINfANxheMGXRANfa1tfZVHGbDf/c719FMXKoq66aWLtZi0sePPTDwWqamevfw/F3LH
	 HW062TBoJE/fHgSrofrynIi/TAzTl4dhMEW9+GpeLOJMDNR7lsR8xKSS6H7LR2S+m/njX
	 jdKLo+kGFBjEw2puMZSF978H76h+Y5Bnr5q0fgWYDlTTP6hxxhonb5HM2lXb1JrU+Mfrd
	 7iz9XOEvSZ9VUxc3LpPO3yyRdF1EmntoNce6fKUAPTwd+oloO6aewc4ElGAl4nX6USA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kocHvFzx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8376D606A68D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kocHvFzx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216453;
	b=tW87xEP6WjaP25BTSJEOpxqG7IXSOdZFmjotjI96njTUhMrPu/UQc1iDv/qzcCGBO2f0
	 nLxzmwF2pnO11trkT7bEh2gUXzo0kThgrGMXmebuJWVonD+t++rBa3UBoMzU3btlG8is7
	 T6Sl+qfFxrKTMf9loqBval2bdkoaN893tOGAAakLwymXJE+OqIxfIVDwctHxffBis8uNP
	 Csd9Mustj73nZ2mlYieHf3T0qNCIWnePIR1e8Mf61IhGNioOLpoBCKeiAosRjdqipE67n
	 PXeNbBw7AOWDqRyN19qMGRyC82pNyH3IM73YurqrJ88ZPrbLSxwYJqckGqtUvd5JO8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216453;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	b=sEyFQnWLhff48JCy526HWJRR1ieyXGIpMWYw3C2ld0zfip/maJQyVi0DBJZeXaQGUVVt
	 6N2ljwo1gU59nrZQ/DIOjzgXCMCwC3VkjK4SQS/kqmR/ydgj1MvqFtIDLfDQSiG8y9FK3
	 KKGy9B3dK4s7jbhlAz9dThvkX9lAlsLbOmI94ILjzUagPFOoTgahj3QgGym3WijiUz2RL
	 prIZ9YN3vQmmGyL3mLhNLxc36aThoP9wcSxuue2crlW2Jmp0HQfsoOEQW9lYzeoUiCMs9
	 koVBQT2OivfldBoO4W/zb0JUsjA6xssDpUHw42lM+80XyEJYPf1SyDSmdvU5nXbNPuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5247C1F0156B;
	Mon, 14 Dec 2026 02:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216453;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kocHvFzxQIOqbm5a0yTXZz8945U5/ciwRkE0dqxJbZhsd5Tnu0SoPexqAAchVMFha
	 96p1SsbG1xsSN9Cf5U6qzO1WRH0J9H+aEOLWw3MtPh5IkjAzO81a+kDxYY+8zGIMlz
	 1kooum02Z8qa8Yg19Bc5JQXznB5nAXJhdcmes9mrkJ68QFlUDrUxtG3uguPuqRfivy
	 h1nQmAqkH817C5Cxte6ImQ0qYHfGkTnQEmpkSjIT0fBNjhQYxyq5t2qqhaqlKETYb5
	 R6uKXtkE6L/uf+bZsBoCo8tUdjpsDcGAuW9nMsafvVuqbDYv5tmTGk8adeQk8gLpjW
	 E7Gp388QvlIkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD4B853879;
	Mon, 14 Dec 2026 02:47:31 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 10:47:30 +0800
Subject: [PATCH v9 5/7] clk: qcom: dispcc-sm8550: enable byte/pixel RCG
 parents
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
Message-Id: <20261214-rcg-v7-v9-5-43a04ed7c811@163.com>
References: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
In-Reply-To: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216448; l=2431;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=RlOnz4ogGubhK/ByqSsaGkzIEJFy0oDc1DPjB/4++jo=;
 b=1zKL7qTRdpdt0XQgqrPn2wRzCTx8Vad1+AqWkrZHqU0gbkVLzbF7FxMmWPauEFqUJw2xagjHn
 YwYbMUTLjGjAcjJXYD+oznWwY7kHH20MzlI4tBUdIwC9D9RQ8z3ds2n
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

The byte and pixel RCGs use clk_byte2_ops and clk_pixel_ops, whose
set_rate always waits for the hardware update bit.  That update cannot
complete while the DSI PHY clock, the RCG parent, is off:

  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.

Mark the four RCGs with CLK_OPS_PARENT_ENABLE so the parent is enabled
around the mux update and the rate changes, following the sm8750 fix
(commit 0acf9e65a47d).

Tested on the Xiaomi Pad 6S Pro (sm8550): the messages are gone, no PLL
lock failure occurs, and the display keeps working.

Fixes: 90114ca11476 ("clk: qcom: add SM8550 DISPCC driver")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/dispcc-sm8550.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-sm8550.c
index 030fc7ef1..7c7711217 100644
--- a/drivers/clk/qcom/dispcc-sm8550.c
+++ b/drivers/clk/qcom/dispcc-sm8550.c
@@ -308,7 +308,7 @@ static struct clk_rcg2 disp_cc_mdss_byte0_clk_src = {
 		.name = "disp_cc_mdss_byte0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -323,7 +323,7 @@ static struct clk_rcg2 disp_cc_mdss_byte1_clk_src = {
 		.name = "disp_cc_mdss_byte1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -636,7 +636,7 @@ static struct clk_rcg2 disp_cc_mdss_pclk0_clk_src = {
 		.name = "disp_cc_mdss_pclk0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
 		.ops = &clk_pixel_ops,
 	},
 };
@@ -651,7 +651,7 @@ static struct clk_rcg2 disp_cc_mdss_pclk1_clk_src = {
 		.name = "disp_cc_mdss_pclk1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE,
 		.ops = &clk_pixel_ops,
 	},
 };

-- 
2.56.1


