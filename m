Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797209398;
	b=0jhcF3x7dVHYr4VzDJrqXtMDrMtBaKV67rhZSnJ8cjB8s5g6w0LN4xqJoJ/gHdlSlUR+
	 LD+6yCHViRN6CdSXweu2ohi5cC8/9FxvOBKPS+J9kf0jXY26srvsdnllEKWPC7XKw26cU
	 N0pYGJ5l1QqHBnMhYrU98fBzVJZZzdlPJy00gVe341oU91ei6hNiPx4tNT43lV1XTRRXl
	 VAL/NunUZ7gzlVCWJ4nNPPsdrMc6Qb47R6ewcMkHx918YWnW0Tstz36HxKPPxKXSRHC4V
	 CKMGhL3+gXdzkO8HmVgeKXglvBJZqILGdsB8oH0wv+y/9tI0SwNg0dpT01ymlmwiR4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209398;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ocRUvOFMpr1wv5YQ2fWkl8P9xl4ESW8MpEwHK8RtqsE=;
	b=duPdu9PGCaZgdfhJyp+2gPDc/yLdO7YlMem/N1KAQX2MA3lrHefoJktJPhQNC9S/FM0U
	 FIis0g1+17lGjwfys/5/L2YQFhBwKWV6s/DR5DSVtiwaqa0JeN+O0crOHfb3xFBx5qgv0
	 f26t3fmwHlRflVQ3JEhOJFPYQxHQZjR3D9EgQvza3T7z/Wu08rYDj0hfYpMy1rmiogx4z
	 3oPUrMJJNnjd0Plikozup+ff2PACZppVNFM7zvpDOEiPxB37+OAqFLAsTsHvulytLPCty
	 8RpeS1/nmi3DhOr0kaFuh/OIzQPDyQByYas3eBPeZ5zwI7mqdjoIRGThRv/OHjha+BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hc/gDYRi";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F4C606A685
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hc/gDYRi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797209397;
	b=pSLHhZV1llf6PLXvRmyHyccWkgiYphwQ2cmiv3/VT59RuSh564TimkpjeFGbLf4TeZJ1
	 uzH4m9J3sASsWlfTLLxpPMtpTAG+LWUGSRIogrKyCGp6KkP41071kErFTpkqkK31uQ7F0
	 xR2iUKWdCDufmixDy23OoVYTmm/WzNmMt0STudXalHFa26dt/MRZpDA0aVhaYZUKXKt6n
	 GdtjovqguqlC6BnQXKl4CyfH4HYCk/NwSVjOgxhBixb9dbLRb1C6e44PRYr9Fl83vbW4H
	 +/+8kd9KVHdYoi/Kp1n4yC4yK4v4IPeGjEHCcmoWqDpEsDB1CTHICPxN/e2QHwpsB1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209397;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ocRUvOFMpr1wv5YQ2fWkl8P9xl4ESW8MpEwHK8RtqsE=;
	b=lwfs59fQfgMrdB3hoYpYD2t/Ek6NybtNvemVdc2k2PZfEc5VPEyizXrQXCDky1txHx3H
	 V/+JaIlFgKfOStbQuyhNX/Rs402wrP888eF1WZkL5vvoXScQ8ozaj7Z88heGtLlciuPFk
	 io7iXW81GZYeSaV4S5GGJ7k1+g+DAZAlsBpGhSN1nFP9xUwpAjt4Jn1I41GnlFxfHgK2g
	 H22YeaLybQCJAZOI1Jc1rA9D/erAHY8fkYmApYYD1WNSDpTWUNc62EIaXTj/bTzZ6+D1b
	 yF5leISDtyS00UmN4qemBzSjiVIqz8Qb6tzfvRjgIkqDsMaOykk4iGk3CerKmO/LBXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87BDB1F01567;
	Mon, 14 Dec 2026 00:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209397;
	bh=ocRUvOFMpr1wv5YQ2fWkl8P9xl4ESW8MpEwHK8RtqsE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hc/gDYRimVvNF3LbkRsfH2hFUhli1bzTwyvv8LMonZ6cutgDlGrTGZdlxOEoRJqSQ
	 PK5EShsguahlWjXzlaDrTda23XWgNfnj7Tk/H1upL3k5YZ3j5ALi5iCC8Eh9AyS6eM
	 EZo5A7IKRQuFdLai0UZg9lmxgNrE7SJZLKGCoDGaDj7eHdOP1vT486N8MMN6Mn9QDz
	 B4tLKoMKn9a29n8n5/UJugDcDs2BEoIYqEnCV54vpWMwAIUWTGo7MSwv2PAE72+hBm
	 JIH8tRW4XC3BvQrWY1SC8cuZGfwLoGoMmsWh1+IVAJyM7Pm6PwRRhtDOKZqU4fp0Hm
	 REuuvSBPcuO+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1656F537FF;
	Mon, 14 Dec 2026 00:49:56 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 08:49:55 +0800
Subject: [PATCH v7 4/6] clk: qcom: dispcc-sm8550: enable byte/pixel RCG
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
Message-Id: <20261214-rcg-v7-v7-4-b9e0a38adbf9@163.com>
References: <20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com>
In-Reply-To: <20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797209393; l=2655;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=TRsrr7W8MAIHTzqPCfjKA3ARZi7A3vMGfW8vN2s/Xsw=;
 b=nweWtLbWEFZEBgppAYYOgZ6T2IExub+Ev5LHcn8slUicszORTd9zJ4zYDvtmp35Q+0rzvzZKa
 wfpoJ4MywbODeHy0/PP13aQaCk3ky92NmyiO0uT9Il+O1EnlDQdPyq/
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
around rate changes, following the sm8750 fix (commit 0acf9e65a47d),
and with CLK_IGNORE_UNUSED so that clk_disable_unused() leaves them and
their PLLs alone when the display driver has not taken over yet.

Tested on the Xiaomi Pad 6S Pro (sm8550): the messages are gone, no PLL
lock failure occurs, and the display keeps working.

Fixes: 90114ca11476 ("clk: qcom: add SM8550 DISPCC driver")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/dispcc-sm8550.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-sm8550.c
index 030fc7ef1..cc668097a 100644
--- a/drivers/clk/qcom/dispcc-sm8550.c
+++ b/drivers/clk/qcom/dispcc-sm8550.c
@@ -308,7 +308,8 @@ static struct clk_rcg2 disp_cc_mdss_byte0_clk_src = {
 		.name = "disp_cc_mdss_byte0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -323,7 +324,8 @@ static struct clk_rcg2 disp_cc_mdss_byte1_clk_src = {
 		.name = "disp_cc_mdss_byte1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_byte2_ops,
 	},
 };
@@ -636,7 +638,8 @@ static struct clk_rcg2 disp_cc_mdss_pclk0_clk_src = {
 		.name = "disp_cc_mdss_pclk0_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_pixel_ops,
 	},
 };
@@ -651,7 +654,8 @@ static struct clk_rcg2 disp_cc_mdss_pclk1_clk_src = {
 		.name = "disp_cc_mdss_pclk1_clk_src",
 		.parent_data = disp_cc_parent_data_2,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_2),
-		.flags = CLK_SET_RATE_PARENT,
+		.flags = CLK_SET_RATE_PARENT | CLK_OPS_PARENT_ENABLE |
+			 CLK_IGNORE_UNUSED,
 		.ops = &clk_pixel_ops,
 	},
 };

-- 
2.56.1


