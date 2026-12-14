Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797227961;
	b=HDRi8tIs9G2cIBDxGWTW+ErH0gAPh7fex7168ep+y8I751JRs/PE9+pHrxwQtw3PSIFz
	 5wMfRZtm68glUo/GbG3sAGftx5/GGxKGoGQ5CVBC1AWx4ltPsNGFa22e6ygeDiIbal2zt
	 xiBG0f0XFkv/EH/9l6vixyPaecN0jgaX976V4bHk7ZmoEZYKxLFw7ZMGPhFRP0iKXWph2
	 fSZ60A/P9M9q/OXmRIwJx/CRJ+UfPlBJDBF13jEfLD0PLOw4RhimFZxy2zMPNe8tRFd7Q
	 19+ggw31tbiek9TfhQgCrq/q9GuJY3sL0mZApze3LEGWey9N6RberNLtvrb/XAR+1pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227961;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	b=S0A4qynQ3s4dpyIDD2wUDC3TqZNNkQ1b4bPqtuc4o5tz7Ufhvsp6v9+z0u1VP7FOey1E
	 9+6ZOrZgy03aBPtDfs9VEzlNA5bRdBu0cYXbLJ10O9RIssLHFXUUpiKxqde8pu293GfE+
	 ec4rjtdh+D3G+eU219eXu6CxdILUekhg+lcfJJWSg4ldMldWk7v/erq9rUeumP4XOCiEr
	 1FaFxLekpiDQIL+1kyl4dZTI8//RpezZJptkSp3S7z4sEwE5koDNNH8V/OB6MNwOcuZ3a
	 DNhgQ7qI4nHpSqEjHEAP4KfxusgmLzy+VsXYBFXr231oMWfvqZPWW+WE+SNiCIJI8Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVqNC0ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63E0606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVqNC0ij
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797227961;
	b=qldCXec+lFumntpFHBtzQOX/T0lyvyVZnE1eIuztioK+ZuPQOYMmDB550w2e/lwm1moI
	 zwkYTrirOssFX0MzxP+dNT4bVqKqHTSGRjF2yxN9awsJjxyAzhCjRKgpv9vIYaLbMT91h
	 Hlj1kMNsfTT3GkOKtllWHds1FozWxjXaM3qE9cov8IWcda5XB3hGISvHKPJP85jSrOCJ5
	 bKAdXla+GmkLxxrjXDvmwmrlfTlbW7i4EelyrUjnE4serb0rjwkwKpEj4Xihpv2rwQUNq
	 RnTBlI4g4ogYHbXBriUjt8/Jjbg0ScHxLkKNEmD7UrfFH9NwlNAoEEzgi9heR9bwOtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797227961;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	b=sV6hErJd/Xe575XUaltVYpMMgm2EJdueyWJq8kaiw5AOefK/1FSy23W6TAC/KWiOoapN
	 bZ/TJThk6L8pn8qe7b/GrYetVuo2cgaRzc0Uo3EoMmpMvS/TimjWVEnC4aaAGepmdl135
	 hFM82oND4VkCNDrWjhvxbCsGjLuSfu+9+101qozhbpG1UG6tutlpKHa9Q93Fm7USKoG8L
	 ULjn1o/QUR70q4dhEBRyooUdzFjTJ265wkDU/XyjdQXduwhg6YE4WzUNhVBfO7xHMMOpD
	 cjGA0ih6wQ1iMrDM2pjqHNwZIJ3CObWDjS7oLj9ngt5uQPJ7EbyaeMUTrVGk2yVO60A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D4621F00936;
	Mon, 14 Dec 2026 05:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227961;
	bh=4U845N1Yz0ziXODyLNYG6izohSdvsrxJFOBK1F3M7Oc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UVqNC0ij3aEVATCCBGwrtmJ3FhcseDNLDZJpwlJGZkDGOp13O9XGURESNPmfnYsYQ
	 GPieYEWw+mI/di7mECKFNSxDE6IsF4GpQfSWxZmSiio+5mlZ3rcm2SZwxZ7U55yKkY
	 YyUXq19zVNtBE61H4r7ck3RrlwjUNf90bNb6HP4FL6RFlD63Dh4Xj6d1bOcCBm9i4L
	 QYAUv23UOvNYlwoaRrEJfmSxRqqxnYja8S7AynkEJnWrys8qXVVlrZyV4WpDpH7b+s
	 yJZlxbAiffZ/qG1/JEyl0PFGpjtn2hJwZcrwDV1h47iGkhnGV0f6iZLqpAFZ1gF5o8
	 haGN7Dgrgt9Lw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7FD86539A4;
	Mon, 14 Dec 2026 05:59:19 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 13:59:11 +0800
Subject: [PATCH v10 5/7] clk: qcom: dispcc-sm8550: enable byte/pixel RCG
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
Message-Id: <20261214-rcg-v7-v10-5-72ee59d0d5c1@163.com>
References: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
In-Reply-To: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797227956; l=2431;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=RlOnz4ogGubhK/ByqSsaGkzIEJFy0oDc1DPjB/4++jo=;
 b=kSXmuGmRMjxTnW2mnwjzSHdMWoY0KyX09WvAYBXNSSqlbHj8Z/+gK32Qcn9UHQyG0T8bbLxW0
 a+wL6I5vviKCmnHr56PhVv219iHlTYX6FhepG3HscvGEseUKygzhi/6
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


