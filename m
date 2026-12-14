Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211268;
	b=Ew+gmIDgbaapK+FUfsIkR5MBUs1G5wAK+IrefJXYDik5lk7yHccq260+65LY6uM6ifAt
	 tgrra0D9cHiAYdMxsNi6IJ/RYWj6xYPJ8GqDsMtRsKf+xvcAJzbaHPVwBCK3YgOtsPm/d
	 OBI0Mlh2GQYrBsERaVFY5P3A0GSS4EbbIYmWVF50BDcEnABRxs0bqHGmU7gfXZQEJoVeZ
	 qgLnSouojDJAREorrXtjiNZeLg4U3TFvMoM64ELKq4D3TeQX7wpESo6zvKurctW0soHu7
	 8qASINGocSFQskVra7CaspHeMUkySGSTPReB5+5717zAkyjnrlgUtz9Det7eI5rulcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211268;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	b=YWJWsO6XiAMaiE91aefyAWSqgOgLkxTazg/wU6Fh7GgKb8Tbo7+hSw8hNCJlg63QdJwI
	 ppKsYfIA3/kj+svcUSXWiG+nhDQ8Rjo+MxdRXKrrodFpoM7v7TvTdc/YzeeE3rQQUGNwM
	 j1T6yoLZw3AITc1CD2YnddBst0eQJeV3h6nVOlZECRTYcLstM444UpR6OEfT9T1r5QFB3
	 hBMPmD78FFWAsSbZIYTi3aQ1YPCs3hiMzuS0JhDggCphZLSEkvgCv4gyWjeIRUFQAfHIC
	 lkAy725rksE8ExuURwpV9TFwbPcATOIagfxH1zINAaO9XhLHaTKBAHHa+M9BgZ0T0IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8lnCWvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3219606A681
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8lnCWvj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797211268;
	b=bEky9I6B/idQpHELWpGktDHhF9dIcFeSWwBadTGbTm19hRGvcEVI/k6hMhxyQQCBA+MZ
	 7Rqphl1RC7tGmfn8+uL3AnGZxdMF03zfTybdJ52jrTLyTzIysGxMqpv7QixZPthHIYnQu
	 oaEJgYGQgc4JHgy1cPu8Zr9/LZu9pnaG+QiMoS1KoSygbcSKfgDziZww4UAVcH19GnI5q
	 kwHhd9h1JvXyQdB7WKNdANc+ulH1+Pjl4QrPpGbcuXvLHt+qyccwkSYv0xvsTNx9AGkQO
	 Ybftxlnj6THerbSLK8HrrHoSVAWDW78rvql0ATJKBBlP1TsLY2lWng/gb6yx1TW5N+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797211268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	b=HM91/ocJ9DjlTGCfp3SngWoRzpFn0he9axW+iM3MOuiftYoNyMdIjjVSjbsN2O7PV0fI
	 /XFu2WjKmf9DQJPVZYde6uWGxm5EquUwt2d72y5jE2JuPbtMOYA5EuBnEKPlHAixOWvyE
	 NF/8zUEuYVWXiVcnpWyPl8zkrZmqoY33hXI3jyYjZa+xYQ3nF/1udD4Adws9NgFUyFwdB
	 5TQ8sX4aEZL0m0ERaPHLEFOtsDpV6vxlhdy0U/tk1wo673ASLlFCK+znWnY4ZD8H+FiAh
	 zHfrfZgL8Zs6E/I+Ab3dYTaTuYh27r9blI96sz+Ww95RTaim9Qzi1879ZTDA65AJ3PA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF5F11F0156C;
	Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211268;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N8lnCWvjvCdxRYjEVk0IRRKUajXPWkp+xHHUI6fRbDzyqIhUyZ6vYF1oAEEWc1vWZ
	 Lt66RzpsivUL8JwJJgI0smiGUoy0HlJ/PoJOgb349lhV9uQ68ER3SRaKLWUewUzECv
	 yPrzQNEzsIYyvmVNObdQW+/F9OEzUabj2oL6PqMw6u5h/9n+W0/GaoGJ28A5SxZS3p
	 BOoeCFAfSiC3wTM+8+UkOVNd+vvRY06alI1uQjiUNncOTk+VUHgim+XNr/mT1MPD6e
	 a531ZkJ64WGYRLEU/QU16EoRsLq4Abb3n9h5KBY3OGTD8MZ7y7Td1Jt3d4BEA3vRHn
	 ntwMQeOer0Kdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77B3853834;
	Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 09:21:05 +0800
Subject: [PATCH v8 4/6] clk: qcom: dispcc-sm8550: enable byte/pixel RCG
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
Message-Id: <20261214-rcg-v7-v8-4-a404ce074255@163.com>
References: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
In-Reply-To: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797211264; l=2431;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=RlOnz4ogGubhK/ByqSsaGkzIEJFy0oDc1DPjB/4++jo=;
 b=ARv601hkqKc5rtw1pZETWrNXwsp25xeAtrCfwIMMAMCHutiXa2MyMXIQ2UPQGkoAwm4mDaS93
 brR1fiYkhBPA0WyxjPq12USJ6pmHmhBN648j8uDpkjrhdR1wILYwDsf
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


