Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230055;
	b=m5qZU1DCiUX7mDymQW0j0xbJgnttbhO/rwzqsvWDxczlZJwXx60P1IY81fCulTbDsiv5
	 3AJmB9J57d+Ay/hR9Q6bpdIj5DXCbbTmoLM4kZRgdI97BlXiwFOaSPkZYVo4q7df60uB5
	 lBgcADePcI2Ivnk82RrzZEPvbxhihycPKPoI27YweN1I9ZHk2LTPdlcGNsngNE/nqGoTZ
	 liJcHSLUsyXJFQic7r4eBKaFOVnFaUu9DU3gzbZKzR/vT2n+wGSYyV1Cr7jxoO9KsOdBd
	 9T8Xme5CyxGSf2nLhVROOKx4kck+YMPPQoY3ExArzcdOihO3Nz3Gse6JMUB5nezcCjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230055;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	b=SzFSHqhzxev9lI3Oi2/+0RdE+SV7py7+DgVmrLmgocDRLLhJ2xICIjIlYp7eUDRXrLtc
	 evQRrR7WdaqiW8ORn+P01xQOYMEvONx2FUTCgR8iu29uF8IFLjs7oO8PdB778ft+vgGlu
	 nFwqdvmP1/IwN5USvy13qT9rnAnwAn1c1tR4WqIrcWEduduoUylFTSpXFfeILYfefxkGT
	 o4/16M8pNNltke2v6i01y+AiUWqqzl4qByudU8nbQ4HedgrzwIAMAeKa+U+QcRNeawUAs
	 xKAhOq2Mg7cSPNGwCNbxFpogCKdrRqbAlvAiMwyu9mhe/xXte9U28QV0Q2UnbUi5QnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WznuaohQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF63606A6A8
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WznuaohQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230055;
	b=doHggUgYl8J5ecWqwL3lq2A4Zcg8lewaSgldUANob7SGYw76hjxOF34gCIoHy3wsZJFt
	 D0UX/dp+MZgUjMBKWycK3nuhi1WbcmY+plfsYre6KL5B4TEa80ev69a683AzcPaWCeMod
	 AyM2xTlxuJVV7xR2w1ypwXIpihwhAERiBPdUjFX2tWQB1vJ+Qrgs/yXUfJvcvc/VIAhJN
	 aVuF0WhVeWM8iDZ6pgo6iiZw86g5ktQAzjcMQA9PwgiteVdGevNh2IN/fA7EFaHLq73cu
	 iqrZ1ELGltDMUpQjT0l7rwKMd6NR2Fz1PBXqm7qplkXjP0js/GhHlN2VZJB2aNv13ZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230055;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	b=dCiB/R5cNb4gD4lEDDLuXngjcNO3vgSIRiJaSod3TGLQZKyqwhaohqLdhElZGvyeh6rQ
	 im3U6W/lKykAQpwC+inEgc7E3bn6XzSGw0aRiOaosFHIQlc2wWkFIIQt9Hh5DFzLw2EiL
	 QbeGZ373AvFcHCFkHrR0azjOq03d1dF1yZ3dMKxNPAAbybnmV6PyMWHvOJ374PsK3SyNQ
	 TGB+Hicw9VeW8Pn7VKbNXItqQWGmyXP6qENOg8fhjnhvqL1JwIahGJIIbLLmiMvrNACFj
	 Se8Cu354V5J4nEqjHOfnsPH2chRh4dKjh/ARELzKgIeCvdL1dLN/w4aH7xyhWLMjYeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B19B1F01569;
	Mon, 14 Dec 2026 06:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230055;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WznuaohQVzm6mcWbtaRwCF+XEcDNsreC8vhkfVczgGjWkaOzQ/tih91iYbatCA5KG
	 6DvEymk+i7sv18C1WkgGLMHdeZjhdwmKNre3EXbMWefK2Yxfi+eWjO1fdBryAglT8w
	 E/vj6kIyK7aQ7Tvwmn8g12qGx9FcqOgYVOD97k5XkjfjMu59BT8AIE+Q25haMzC+fc
	 nno94jPGhHtb355Nk1mROUrkjFbqKUk64cE/jH/3Yf60+hYgCxIlgVxdFEtKfflzqY
	 sDiAqzCphWwsXmiAAoT9u25qAou6C7RNQSw2gvFlyhPAX8mZd7Pp7g49PgSwdF/4tm
	 V4SeZlnGixoDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EAC57539D2;
	Mon, 14 Dec 2026 06:34:13 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 14:34:12 +0800
Subject: [PATCH v11 5/7] clk: qcom: dispcc-sm8550: enable byte/pixel RCG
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
Message-Id: <20261214-rcg-v7-v11-5-dde6d57773d9@163.com>
References: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
In-Reply-To: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230051; l=2431;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=RlOnz4ogGubhK/ByqSsaGkzIEJFy0oDc1DPjB/4++jo=;
 b=495nijzrATtNxS2OXN2gXbn4BLylyIGs8yzDMZE78Q16LOL/84YMoGAVo51qluXUtWkZJiYN6
 v1NcKfOyYnJBHxKuju/r+SixKOxrj+dMJHxxGbgCq9elw5tOftnB6xc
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


