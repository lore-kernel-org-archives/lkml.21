Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797206618;
	b=q1iiKX3v71dmPlwrhersFLS7wt/E0lcyTVCgMv+sBFhjUzKXVhSRLC0KLK5eSXlLXcES
	 oZsazwptOnF2o55ox3Y44MO20NQsTUXaTtKxkqsmdwk6bB+nfUPgl0UVCROgAuEiXXqSk
	 /j1IzM6F+MxzjI6EIoqIdD2lcJIWyrUSTfdFBb25Uky4g6cFtsZFaHy5Y1s8H7dVXPFUA
	 CgP5ixMjFk4LXikJRHNhJmGer0Dp1P2nGyjHC+PV1FDVkT9/DqDObhGksDvQp4WsY5RKk
	 DoYk1Jwgz6IF97E7DNR+ejzgFAOaXAdyUfQVbKor5TfuuKJ572WGB31hx8+219vbksA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206618;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TGvnT+tdU5/xDCCw4vIfwwF4DYXe6Jd7qNCAHqdagQY=;
	b=TKkt9MDjBWYN0695vU6t7qdBfUa93AB+/ZLU8YSNRKglZxfCUQxccFki8vjvLFGh+rv2
	 +MPwQGdQ9pSKdU7tydOjz5yc2HZoHyx6OoVghOz8il3YzL+RM3VIv/+vtYoffG/E0p4nH
	 qjv4puETRVoX2xnbOAveNvNwjOPRZeZRdBjMt7nMcZlDIca42i6dk/NFdK2bxQaBWc2Me
	 RhtGTqFiNPnyA99HIVYoWQGanD7+EVHTRW2YE07T2+lD2cck3UD+u4gwF4Bo2y7waDU/k
	 PToUOapSk3kHvnyjRb4OHwlXD4IWIMRcUroFcwHvHLSr5Rs4Fws7irt4HZ6qDvR3BEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoTxy2qd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15790606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoTxy2qd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797206617;
	b=fH2XvEw9b17F3uVMa/2CcsuEkboPHofYD6lpgxEtqqgFWyZDEYV9lzgms+KFJnbWY/nS
	 oWy+InpZexJ20+oqbFwwzRNsOkB/ELKQflEXN5O2qPx4Jf6B9oNmAi3NzfjveeYW+/v7x
	 mo8XsPMU/U70SeiofzHFTuH+GLNQfZfTw0ULpdpjtIVP5kHmtBX7VXJiNtZNoA/xWp8mQ
	 lTY66VHwp6bU8YZMRiypVpG2FUtpeS947kX3xD7PdqzNxgqGqPCwN/toJNPFEv/OfFGYV
	 94uNVEI8QTqm+WwQLkQcvkf+0mObhr8EYtKZckaLsBHw3/PpTGZIESFrthBtdOhfDGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797206617;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TGvnT+tdU5/xDCCw4vIfwwF4DYXe6Jd7qNCAHqdagQY=;
	b=oC/T6ISyIB+8AXIDTp3PdeWQw9X+1PhyLPloqUCkuYFgGP9kbA+Z942IgY/JBFdniaoR
	 V0gRP0X8lwgOYzGuj6niwtbbIfTbytJrMFxsNm58CvXsedudN5xx7ncIp13duMl8ICp7s
	 h6jwOssonFtRfD+hg2INn0JDaO/+gupvLuHOak6GzGIBY22wHNfGaapNm8QZmQVm7+BOn
	 g6Dl8kxkwE4eyrtoW0RGYsD9HKgW7Cwka9Z3LyuAZI5WJvK8cqj1tFE5K/ZsU9XzI21Ml
	 PCzbhex32O3uskrgHfFtL+FibjW+waU3YVMzLzgi9t7FqPallGnBHGYZ172wqegpdZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD54D1F01564;
	Mon, 14 Dec 2026 00:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206617;
	bh=TGvnT+tdU5/xDCCw4vIfwwF4DYXe6Jd7qNCAHqdagQY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DoTxy2qd4/xXBoM8xszhA45BEAfmJRvfn6LwK8VQ1UE6jr4u2y/U+GrrL2ANGiKZN
	 KGKbZyfxvo65AlO5KGU45oqbMW97J+yJwSXEvykux0gPqWZhciZV0pqcaL9+9rTU+h
	 6aklF5eK/Yd+DglGMHoECVIhHrH0O4wcmD76cEdXzEN17RBe+8k1mrhMFIlpz51T0L
	 OeiHBsqz2Vt4hCsxLaBS79DR+QKeP0r2Umj1ipaaMclLULIsxK7/1N6M0Wed205niG
	 g9pDIoVF5B1yKlmTbl1lz9oUp2dFXq1bl/lzDdkw4VMQLtkoN1Lt0UnfJ8713uBqqQ
	 M+G/Ibwv4kvBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 36A48537C1;
	Mon, 14 Dec 2026 00:03:36 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 08:03:32 +0800
Subject: [PATCH v6 1/2] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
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
Message-Id: <20261214-rcg-v6-v6-1-7e9915cdddea@163.com>
References: <20261214-rcg-v6-v6-0-7e9915cdddea@163.com>
In-Reply-To: <20261214-rcg-v6-v6-0-7e9915cdddea@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797206614; l=9791;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=jRBysLfVM7JgZlL2ThNCOkxcp4zlKUA8JVcDln01ExY=;
 b=a/nnn1gnWkShDiqauHVEMyBmJWeFGazfpCgJ+b8+W3Jgb4d3k143wgxtMEvBImSNH3aBC03fO
 alFg6MNLUfADaIaHDxOZ2jxbL5OrOBj30xpODFPxGJcSN4qtMblnJId
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
PLLs while the PLLs are running, and the PLLs are held in reset until
they are prepared.  The device tree assigns the parents at probe time,
when the PHY is still off, so the mux update cannot complete and the RCG
keeps its previous parent.  Rate changes then fail with:

  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.

Move the reparenting to dsi_link_clk_set_rate_6g(), which runs after the
PHY has been enabled.  The link clocks are not enabled yet at this point,
so prepare the PLLs around the mux update and the rate changes and drop
the reference afterwards; the subsequent link clock enable takes its own
reference.  The clocks are fetched optionally, so platforms that still
use assigned-clock-parents are not affected; the v2.9 and v2.10 hosts
check that all four clocks are present.

A bonded DSI slave is clocked by the PLLs of the clock master.  Its
device tree points the PLL clocks at the master PHY, so no cross-host
pointer is needed.

Tested on the Xiaomi Pad 6S Pro (sm8550), which uses bonded DSI: the
display comes up, the RCG update messages are gone and no PLL lock
failure is logged.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/dsi.h      |   1 -
 drivers/gpu/drm/msm/dsi/dsi_cfg.c  |   2 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c | 134 ++++++++++++++++++++++++-------------
 3 files changed, 90 insertions(+), 47 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index 93c028a12..abf917453 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -98,7 +98,6 @@ int msm_dsi_host_init(struct msm_dsi *msm_dsi);
 int msm_dsi_runtime_suspend(struct device *dev);
 int msm_dsi_runtime_resume(struct device *dev);
 int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host);
-int dsi_link_clk_set_rate_6g_v2_9(struct msm_dsi_host *msm_host);
 int dsi_link_clk_set_rate_v2(struct msm_dsi_host *msm_host);
 int dsi_link_clk_enable_6g(struct msm_dsi_host *msm_host);
 int dsi_link_clk_enable_v2(struct msm_dsi_host *msm_host);
diff --git a/drivers/gpu/drm/msm/dsi/dsi_cfg.c b/drivers/gpu/drm/msm/dsi/dsi_cfg.c
index da3fe6824..ef4250713 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_cfg.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_cfg.c
@@ -285,7 +285,7 @@ static const struct msm_dsi_host_cfg_ops msm_dsi_6g_v2_host_ops = {
 };
 
 static const struct msm_dsi_host_cfg_ops msm_dsi_6g_v2_9_host_ops = {
-	.link_clk_set_rate = dsi_link_clk_set_rate_6g_v2_9,
+	.link_clk_set_rate = dsi_link_clk_set_rate_6g,
 	.link_clk_enable = dsi_link_clk_enable_6g,
 	.link_clk_disable = dsi_link_clk_disable_6g,
 	.clk_init_ver = dsi_clk_init_6g_v2_9,
diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index 78f0fd259..52ae75b65 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -267,6 +267,7 @@ int dsi_clk_init_v2(struct msm_dsi_host *msm_host)
 int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host)
 {
 	struct platform_device *pdev = msm_host->pdev;
+	struct device *dev = &pdev->dev;
 	int ret = 0;
 
 	msm_host->byte_intf_clk = msm_clk_get(pdev, "byte_intf");
@@ -274,8 +275,35 @@ int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host)
 		ret = PTR_ERR(msm_host->byte_intf_clk);
 		pr_err("%s: can't find byte_intf clock. ret=%d\n",
 			__func__, ret);
+		return ret;
 	}
 
+	/*
+	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
+	 * PLLs while the PLLs run, so platforms that reparent them at runtime
+	 * provide these clocks explicitly.  Older platforms rely on
+	 * assigned-clock-parents and do not have them.
+	 */
+	msm_host->byte_src_clk = devm_clk_get_optional(dev, "byte_src");
+	if (IS_ERR(msm_host->byte_src_clk))
+		return dev_err_probe(dev, PTR_ERR(msm_host->byte_src_clk),
+				     "failed to get byte_src clock\n");
+
+	msm_host->pixel_src_clk = devm_clk_get_optional(dev, "pixel_src");
+	if (IS_ERR(msm_host->pixel_src_clk))
+		return dev_err_probe(dev, PTR_ERR(msm_host->pixel_src_clk),
+				     "failed to get pixel_src clock\n");
+
+	msm_host->dsi_pll_byte_clk = devm_clk_get_optional(dev, "dsi_pll_byte");
+	if (IS_ERR(msm_host->dsi_pll_byte_clk))
+		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
+				     "failed to get dsi_pll_byte clock\n");
+
+	msm_host->dsi_pll_pixel_clk = devm_clk_get_optional(dev, "dsi_pll_pixel");
+	if (IS_ERR(msm_host->dsi_pll_pixel_clk))
+		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_pixel_clk),
+				     "failed to get dsi_pll_pixel clock\n");
+
 	return ret;
 }
 
@@ -288,25 +316,11 @@ int dsi_clk_init_6g_v2_9(struct msm_dsi_host *msm_host)
 	if (ret)
 		return ret;
 
-	msm_host->byte_src_clk = devm_clk_get(dev, "byte_src");
-	if (IS_ERR(msm_host->byte_src_clk))
-		return dev_err_probe(dev, PTR_ERR(msm_host->byte_src_clk),
-				     "can't get byte_src clock\n");
-
-	msm_host->dsi_pll_byte_clk = devm_clk_get(dev, "dsi_pll_byte");
-	if (IS_ERR(msm_host->dsi_pll_byte_clk))
-		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
-				     "can't get dsi_pll_byte clock\n");
-
-	msm_host->pixel_src_clk = devm_clk_get(dev, "pixel_src");
-	if (IS_ERR(msm_host->pixel_src_clk))
-		return dev_err_probe(dev, PTR_ERR(msm_host->pixel_src_clk),
-				     "can't get pixel_src clock\n");
-
-	msm_host->dsi_pll_pixel_clk = devm_clk_get(dev, "dsi_pll_pixel");
-	if (IS_ERR(msm_host->dsi_pll_pixel_clk))
-		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_pixel_clk),
-				     "can't get dsi_pll_pixel clock\n");
+	if (!msm_host->byte_src_clk || !msm_host->pixel_src_clk ||
+	    !msm_host->dsi_pll_byte_clk || !msm_host->dsi_pll_pixel_clk) {
+		dev_err(dev, "missing DISPCC or DSI PHY PLL clocks\n");
+		return -ENOENT;
+	}
 
 	return 0;
 }
@@ -382,16 +396,60 @@ int msm_dsi_runtime_resume(struct device *dev)
 
 int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 {
+	struct device *dev = &msm_host->pdev->dev;
 	unsigned long byte_intf_clk_rate;
 	long rounded_byte_clk_rate;
+	bool pll_enabled = false;
 	int ret;
 
+	/*
+	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI
+	 * PHY PLLs and reprogrammed while the PLLs are running.  The link
+	 * clocks are not enabled yet at this point, so prepare the PLLs here
+	 * and keep them enabled until the rates have been applied.
+	 */
+	if (msm_host->byte_src_clk && msm_host->pixel_src_clk &&
+	    msm_host->dsi_pll_byte_clk && msm_host->dsi_pll_pixel_clk) {
+		ret = clk_prepare_enable(msm_host->dsi_pll_byte_clk);
+		if (ret) {
+			dev_err(dev, "Failed to prepare dsi_pll_byte: %d\n", ret);
+			return ret;
+		}
+
+		ret = clk_prepare_enable(msm_host->dsi_pll_pixel_clk);
+		if (ret) {
+			dev_err(dev, "Failed to prepare dsi_pll_pixel: %d\n",
+				ret);
+			clk_disable_unprepare(msm_host->dsi_pll_byte_clk);
+			return ret;
+		}
+
+		pll_enabled = true;
+
+		ret = clk_set_parent(msm_host->byte_src_clk,
+				     msm_host->dsi_pll_byte_clk);
+		if (ret) {
+			dev_err(dev, "Failed to parent byte_src -> dsi_pll_byte: %d\n",
+				ret);
+			goto out;
+		}
+
+		ret = clk_set_parent(msm_host->pixel_src_clk,
+				     msm_host->dsi_pll_pixel_clk);
+		if (ret) {
+			dev_err(dev, "Failed to parent pixel_src -> dsi_pll_pixel: %d\n",
+				ret);
+			goto out;
+		}
+	}
+
 	rounded_byte_clk_rate = clk_round_rate(msm_host->byte_clk,
 					       msm_host->byte_clk_rate);
 	if (rounded_byte_clk_rate < 0) {
 		pr_err("%s: failed to round byte clock rate, %ld\n",
 		       __func__, rounded_byte_clk_rate);
-		return rounded_byte_clk_rate;
+		ret = rounded_byte_clk_rate;
+		goto out;
 	}
 
 	msm_host->byte_clk_rate = rounded_byte_clk_rate;
@@ -399,17 +457,16 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 	DBG("Set clk rates: pclk=%lu, byteclk=%lu",
 	    msm_host->pixel_clk_rate, msm_host->byte_clk_rate);
 
-	ret = dev_pm_opp_set_rate(&msm_host->pdev->dev,
-				  msm_host->byte_clk_rate);
+	ret = dev_pm_opp_set_rate(dev, msm_host->byte_clk_rate);
 	if (ret) {
 		pr_err("%s: dev_pm_opp_set_rate failed %d\n", __func__, ret);
-		return ret;
+		goto out;
 	}
 
 	ret = clk_set_rate(msm_host->pixel_clk, msm_host->pixel_clk_rate);
 	if (ret) {
 		pr_err("%s: Failed to set rate pixel clk, %d\n", __func__, ret);
-		return ret;
+		goto out;
 	}
 
 	if (msm_host->byte_intf_clk) {
@@ -421,33 +478,20 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 		if (ret) {
 			pr_err("%s: Failed to set rate byte intf clk, %d\n",
 			       __func__, ret);
-			return ret;
+			goto out;
 		}
 	}
 
-	return 0;
-}
-
-int dsi_link_clk_set_rate_6g_v2_9(struct msm_dsi_host *msm_host)
-{
-	struct device *dev = &msm_host->pdev->dev;
-	int ret;
-
-	/*
-	 * DSI PHY PLLs have to be enabled to allow reparenting to them, so
-	 * cannot use assigned-clock-parents.
-	 */
-	ret = clk_set_parent(msm_host->byte_src_clk, msm_host->dsi_pll_byte_clk);
-	if (ret)
-		dev_err(dev, "Failed to parent byte_src -> dsi_pll_byte: %d\n", ret);
+	ret = 0;
 
-	ret = clk_set_parent(msm_host->pixel_src_clk, msm_host->dsi_pll_pixel_clk);
-	if (ret)
-		dev_err(dev, "Failed to parent pixel_src -> dsi_pll_pixel: %d\n", ret);
+out:
+	if (pll_enabled) {
+		clk_disable_unprepare(msm_host->dsi_pll_pixel_clk);
+		clk_disable_unprepare(msm_host->dsi_pll_byte_clk);
+	}
 
-	return dsi_link_clk_set_rate_6g(msm_host);
+	return ret;
 }
-
 int dsi_link_clk_enable_6g(struct msm_dsi_host *msm_host)
 {
 	int ret;

-- 
2.56.1


