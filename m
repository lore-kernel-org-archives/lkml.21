Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233399;
	b=fLN/JxzaXfEqYcx76R5T2osvwJ/KldLftVpimzTtRiFdUEZZFd/vPjz4z70bE7Vzhqew
	 jbRaDC/CYUDcY6AFAV2ih0pdx57MCnHE0Y1TOfO8q2i7pLx5zUPpiGadbAEjl4tCY5vlY
	 7YXRR+72kTaz/qZ/yzcxzpzB+C+84/gEHHNakVEq7TavcN3Nfc1Kkb3QiZBfWtpjGDjY3
	 N7QORYCFccCpJx/58VGYZpyplM78TsAIAiEq4otCCtqZuOZii8jkDaUYEjRC+Z/yx5OKk
	 qiRqP9Xn7MJOgvsNvyzTA2gAPVZoh/4VrcFjJH5OY5klfFMnGA8+hThMIMeEwKesl8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233399;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TGvnT+tdU5/xDCCw4vIfwwF4DYXe6Jd7qNCAHqdagQY=;
	b=KaK0wDWzTDTTo0mm+yylow7xH0tw6CYbe5P6uIT4zIeU4t9MoswWC9UP/O2wMZO5qt0j
	 3TFQBnAPWuHXzJNHYu9SClwY3sThRazW7Mg4K0bA1tbFIq8bsFn04dUlycQRdUtJcILqB
	 ICo7hs2erjMMQ+wtKLcPBaBwMZn/TaRijeIWkF64OvlsmRAjljfyD6VCm6Ztt50baDdLk
	 143bHDA07HsFMbvpDlZ6z+UO2ZoDbe5kQiaYV7ZPD5f1p17SA5gpI7PgARLwAMFwLRbpz
	 V6eQxQCyBi4L6+SXKGEN08w9QeW8AjxJMucu1Y/+6ibiJm9RdGMP/PQvVQPwbCgAWLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwS0CITe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99951606B301
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwS0CITe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797233399;
	b=xk7meOGUoKuP76CP6mRh+9wdCUCgmPJ2xJ86fd28Zc0CSctGspF0hvCtLHyguUGu24aY
	 B/2FnbmyVxC1KtxmlJQNlxI/Nvud+nYMqpZ41U06ST6+322DivNrPToNSRf1XDQHtO7sE
	 q8dw4bbu5Z1IrDWSl1IrnhYeRlpjiRD69J//6IaOqYxzOAmVRwswYgxTjASkJ3ONUv82O
	 YG+9vJck4loPIZ04442Yyb+dpzQEDUtqMN5iReWLdo0OeLIb183hRYrvLY1MVMqf1dywe
	 tUe90Uby1/IrNZkEVyOc1RqGkWzqYqm157pm6F43oRPm61yyWXiGm7blZQ+yLRVIERA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797233399;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TGvnT+tdU5/xDCCw4vIfwwF4DYXe6Jd7qNCAHqdagQY=;
	b=EKG57pUrFf67iLWqO9phEoAdRoF30xmz3zvkcGu8qVmALLmjn4Bd974m22fKLKAb6tQh
	 +Y043jKylE8VwGdTa5kMXHdm27i8U44J7rB9XChPKwD7zTt3v2YhW720MltlDXpE3QS75
	 5gqjVPNGNw0ZWtTNKphpmgDEYcpHBLunBY8LC0Al5jb+gB9WLM3gkqiA5NHFGC4FkRP6T
	 mSQMcRTECNMW7FpD5lTM0uzV/9md/w4j/Sr6Mzuxfy59TeH7FPZ4oViNdkGd8hUSEvgAy
	 H/qr7GLxwgOkX0yBWP+IgZ2DnELuHwEV2v3/+3GWK0VuTWBSMgbmBu5anAGqeWLyhaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14FD21F0156A;
	Mon, 14 Dec 2026 07:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233399;
	bh=TGvnT+tdU5/xDCCw4vIfwwF4DYXe6Jd7qNCAHqdagQY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FwS0CITey1R5wgRxsUPkA+0+c2mW66JpTURv0D5g41lAXUpYS5auLHio11tCiU7wB
	 FQZ2BuzNB1ixDEIMfz6IUFyKfRAjP/sRCquZ6lnnjUf5N/NdL8G13rDKXOV+QL6mTC
	 9okLtYHEG6oEF3BsDGktCvA5mBb8UaScqf6qVl2Yy0tbSsLXG3dE2cz4XgFJR0erLk
	 MNrLirpB0goz8m4OA2Llr2uloJCg2ZNzKqdIK/83TTWEUvd3xcWoqkxKWiFSOMN5mp
	 NPBCfm0jma+9SvaBJITIOlckYTq7/I3tGIs+aO2PPkZat213XXTIDnPR+4u12EVZ7x
	 lFSRW3Wy++nPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 938A553A3A;
	Mon, 14 Dec 2026 07:29:56 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 15:29:53 +0800
Subject: [PATCH v12 3/4] drm/msm/dsi: reparent the DISPCC link clocks at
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
Message-Id: <20261214-rcg-v7-v12-3-215de15749cb@163.com>
References: <20261214-rcg-v7-v12-0-215de15749cb@163.com>
In-Reply-To: <20261214-rcg-v7-v12-0-215de15749cb@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797233394; l=9791;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=jRBysLfVM7JgZlL2ThNCOkxcp4zlKUA8JVcDln01ExY=;
 b=wwL8aHV3/MQrC1Hd3ae0X2Na24benAZJ0qkNmZ62WWyxMMtaLL2TCK68/Cj65N4QsorwK2odu
 /jyMgFDlQmmAsBYG8iZV768IJFs4kO8/Ij0zg8WB3gDMdRN6UrLeUyM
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


