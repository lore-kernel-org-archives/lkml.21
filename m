Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235433;
	b=caICkuwvyJYp1rOzw5vKME9/IV5aKZLEMOlemZKuc0Gu2AkNQJMGvm109/6SFhw6KVty
	 oDpu0qDL8uK05ptyh7tEvJEPdDQVP6K9UHuXsWJER9hrmSO5CimmE+eVHZYdbhXRCXQvF
	 3lc+1SowvygvWTdcSSpu85HGbS8Ow8yQsIxb6Oslha68oYxlY2EI7DtZhsPt5K1QXqMa3
	 8ISXv9oDEJoVBhKkQKNLFtOcmzd3phBzX4Z6ilfoZB1xtoJRFqIL1H9pKh/lxmvwS/OYx
	 7GcZX/l1Qa7YyJEA5TXgWryJM6G3HOTCwtteGMTKDEJLiu1xUzzg01Cc2c6oRXeUC4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235433;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TGvnT+tdU5/xDCCw4vIfwwF4DYXe6Jd7qNCAHqdagQY=;
	b=1jO7wJOIXGAh09NqBRlfw7Hy+UWT0kKloSrXS+iRHoblWbyxgKk7QkumQWGTiCXb9vGv
	 nyRkNUonP5jU1Nq1x1vJwZDp9mCVyEVimfOtMlMZpR6P0pfRF5LPqyT9inQQvKv+Cgy1t
	 uNIEYBVtqPp5XXumc3qVrwo2QrKyOtegsFtWB/1UM0w8pK7YciL1zZQ8pMqqQ3j3ZSLto
	 BMzpTGFpNC6KhjSoakTrlk8rj1FkrCi5qHq3+/YcFBddjEu8J9/8B/ON/M/MrM2eJVXFk
	 4JR0sox8d85P8M1MtMWMSUKsHzxvwu5Ks3OBvX27WT831T+IO6AThY7ftQZClW9OPyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3oFSkSm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB39B606A680
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3oFSkSm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235433;
	b=PwuT6XLJl4I0a5WAWxR+E2JUap7PNOMSlfYZTYacq+o3aHCDEVdHeSroh00COQpTolAE
	 j4oULJbfQToSqJLFHIOQ2Yv+jhr6S18dbEyX5UPhaD7uf3zqEV2m4W3XTJg5fUEqMycZI
	 kYivN+UeKqd6XNhO/jk/vbcItqRQNXa11CMD1oeXJDs+efhanwu/8vMhIpQK44oTAS7au
	 feyMDPWCDRKFaDqWYEpSsLlV6aLZV+2OgWFx1zEZMStTV15jOCUnUGaTek8pqi6NP5uXa
	 El5dBhgMstMJuHo1pXQIYkmGk+nye+hUpXtEBR2aiCDG06KwKG40MDLqLVRtSJSWL2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235433;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TGvnT+tdU5/xDCCw4vIfwwF4DYXe6Jd7qNCAHqdagQY=;
	b=jxD0UuoNvR7sSvTyaaTqjgMrsh9H33Kgag3ddm27Sid8o9v7v5OzfdKSSLt9hAgd9xvt
	 UjIlgS1ORGRGov6FzJDrw8BwcKkXD3EY/Mhbi/mv8Dp364cx0BoAQaY56OAMgH2YZpruY
	 Kl8pLUtyaRGCSMDD+D/rGRBPE7Ox9rfXmowNLNC3HTOGJqRlc+QQ2AAG5WSMQ5rXVepbK
	 gbnc+YmTjBH+OSVRoAIr6Xy156ssesG60onwuCg33kexcQ21rnc9aDu/09B+Qc4JN25iE
	 6vzRAtAi2eA2th1BTPaoVqc/TqrfYpIkHvsuO2Gz++nKU9UWlLlek3cZc6jEjXBqdBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79E3A1F01565;
	Mon, 14 Dec 2026 08:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235433;
	bh=TGvnT+tdU5/xDCCw4vIfwwF4DYXe6Jd7qNCAHqdagQY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m3oFSkSmJUUVUrjuI37ohdVtBOuwGWR4VD8YqNf+14N1C6TEIT+8mhgBbwZ5LbAAo
	 G9z6hN+/X9ccN+gFOO2paBgpTGdvY3BGEw189GeUgkWNR4ahEsMdH2NYvHc2xdn6Ri
	 F+He3FFGCNDCRMCtRvqnv6+I5/Z7DSDLf+MVPTsFmShfLBJ92bzGTiq3m1ywE1PL+6
	 47XPTt78I+W89kxsjn8SJp3Ft3G2HgS1NHZ1fpUQ7gFygDcXiefVre3q9PuvMdml+J
	 hz0MQU65l3wiCVaU3ETBpKLx2OX9ykgORsb8B+UUU52XsnRS1tMAYge80hoQDwB6Hv
	 z6kh8weXBsgpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0907D53A5D;
	Mon, 14 Dec 2026 08:03:52 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 16:03:50 +0800
Subject: [PATCH v13 3/3] drm/msm/dsi: reparent the DISPCC link clocks at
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
Message-Id: <20261214-rcg-v7-v13-3-be20967942fe@163.com>
References: <20261214-rcg-v7-v13-0-be20967942fe@163.com>
In-Reply-To: <20261214-rcg-v7-v13-0-be20967942fe@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235429; l=9791;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=jRBysLfVM7JgZlL2ThNCOkxcp4zlKUA8JVcDln01ExY=;
 b=g2nG1sLOhiri6WHz3qpI98fbApMqriGe5r+CzX6L8eHFVP1ysz43cWZV2M21dMcACADx7Q7ts
 9k03i+XA0q/Bnxfx8QpCwi8XPg9Wg24NgxMJz8kCHyiBZjll/dJe/cz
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


