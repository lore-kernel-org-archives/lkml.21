Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797227962;
	b=Ko48ReQm6U9L36TqVDMq443aAkOPm1uy5FokcUptaURMGVELRBzXJGEF5uCLDhWcirSi
	 wQpUKdN1ekigM2vvOju0AdSnVV/QZH0MZouqQY0LzIcxThwGMAzzdLCJxdWA8bbklYfRz
	 NNhzT9sIFhZncy9V7Es4AJje5yWpMnl3CFP3I6Zbi1SKoRpxPWrVoUm2rrJS8EYbIgd83
	 q8UaiqrZCQOirRdvSctT0qHEaipgzLb/vgDvTuMV+ohJDdNbLM8hn+85BK5onesY804ny
	 VIF/99qTbKLR+rwBQvxxpEcuw0ZaLS+QuRXaBNdGwyAwuy2nT62Z059k/MPIMIBuiXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227962;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3+a1OU3l9DdF+o2R07wQbq7elrdiYVfb5BGGy6N1v2k=;
	b=qYEUUNBtjdrHmu/eA2p4mlBRSx92uXAJ9wJyJIKK+NaiqO7l6MUbzljgVa/q5PL5SLlG
	 vyL3qDShwfbg8WEdU+jsZDdAx2jjDYIFgOR2qVuRe6dRF4tIH+4nl+9OjqNbRfZux6xTx
	 55eQrfRMAmrOnF/Ro6DxJP7AkdJt52Ue56sphOURpblH5nz5Nb2VYlrwpsmstMbOugQtU
	 nKGYH7t9JN+euIyMPt4RamNrLbS8bC6sZKeMoet4fJ7rrYy+/HBbaLSnoM5KBOVNvd/+z
	 TK5dX95SrSck12Z1nEFkqpS0dXdK+ZFacuE3H/tDBI30de2oINObFOhayz2u9VKHM0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCdS0hEC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D546606A6AC
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCdS0hEC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797227962;
	b=gXfnLYxxfyZYXTB2NcMtj0B5GNjE+THmhswY8VSzLS1IIo1MWJ7f5ksGqd8YosL3mqUQ
	 stMmvlk0JXdr7LkT5DDne0qiR/TCPxToit4YbxUPEbHV+bDFXm3+PNnpJMu3JR2lnzHyz
	 ozf8+Bfz6MT3b0/X92IOdqXf2fo4N4pgsVs/g6/dfu9LYxw0i8hA0llHXcHzu4j/lHKFY
	 QIL/0w4ZC0ONHNdjawPam5rj1aY7yEGblDiH0+o0T5QTWpJHn1KT5q0jJUrqhCgLAwyjc
	 PmPE3xNm/z6LhCPNhGI40lI4ZO0dKNHjpSH0UJwU0x5SOBLXnhvXMCx96xFoHkD8JNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797227962;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3+a1OU3l9DdF+o2R07wQbq7elrdiYVfb5BGGy6N1v2k=;
	b=viKS501aC4rViDjArEeVhb/azF2JNceJ917GYttxFO1CNGwrjM+LObNNLeg+UaFB6ZPY
	 e0LnXmt8KyWT/efF5dZjbHFJZ42av79WmpfsnJc+w7VqhYdmxSQuaZyDDxDyR6VpzkPLQ
	 C0QZWg249p14NzHCmZHhVQlSruqKr+nB9lTisUvOhckzaW7FG4RXxIVJEivn6oC+TTyk4
	 Lo7SDYgYH9W6DhDzzjAo4ycJGbF7vnru/ZooL225MwHDajVEUNFKf5PVmRLuYI/zByA32
	 aMEVbRqS2lzfbbcbTSgU9a1v+AoIcvfnrUQ7uFiXtjcwh3ZHVrsMPTN9Aosl54onSTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FB231F01563;
	Mon, 14 Dec 2026 05:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227961;
	bh=3+a1OU3l9DdF+o2R07wQbq7elrdiYVfb5BGGy6N1v2k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HCdS0hECnpE/q3scK92qBPrM5LcMy2TCSC7o+L48s9PGY034duwS59Me0g8AzrJYR
	 Je+iWkMnxju+kmrW7W9jpGkCwjo/THfDy/FSacfQq0DviRy/PbUI4wwF0pvcK5zsFI
	 b+0FaZeeIEKq1V3LSy+cMW0ac89cwO8DpIBtVt6RgjcF4ot9WZjoSOQczI6+Lk/sCV
	 Xb0EgbirG8t3mtJHWRTz6r8udVpusBZBrar1XAGrkogsrlsSiQSbet4ej2LF1xXyVp
	 F0ld8RlaqL1+my75ctM8RdpuUm19xLQz6LlvRlpK8PSj7yu4OT7a18SO1bzj9eaVWD
	 M0PAW5RV4ZvCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF4AB539A8;
	Mon, 14 Dec 2026 05:59:19 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 13:59:12 +0800
Subject: [PATCH v10 6/7] drm/msm/dsi: reparent the DISPCC link clocks at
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
Message-Id: <20261214-rcg-v7-v10-6-72ee59d0d5c1@163.com>
References: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
In-Reply-To: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797227956; l=7986;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=VeXhBOUlxko/QX75zQHUHcItm8Hs8qDS5CWyMzgniBE=;
 b=y8tStO6AmlnLWCPqNxPE2eydPL7ig4brn+TaVvY0NPSG5CgytZqcHDkfOdFiHaOoZYoVLItiC
 Av7elklR0nGCbjPHUfk8Q0P6GcuzB7lAdjR/QVEI0Rq6a1iyR2ARLim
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

Move the reparenting to dsi_link_clk_set_rate_6g().  The RCGs are marked
with CLK_OPS_PARENT_ENABLE, so the clock framework enables the PLL around
the mux update and around the later rate changes, after programming the
PLL itself.  The clocks are fetched optionally, so platforms that still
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
 drivers/gpu/drm/msm/dsi/dsi_host.c | 101 +++++++++++++++++++++++--------------
 3 files changed, 63 insertions(+), 41 deletions(-)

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
index 78f0fd259..65585fde6 100644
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
@@ -386,6 +400,35 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 	long rounded_byte_clk_rate;
 	int ret;
 
+	/*
+	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
+	 * PLLs while the PLLs are running.  The RCGs are marked with
+	 * CLK_OPS_PARENT_ENABLE, so the clock framework enables the PLL around
+	 * the mux update and, later, around the rate changes, after it has
+	 * programmed the PLL itself.
+	 */
+	if (msm_host->byte_src_clk && msm_host->dsi_pll_byte_clk) {
+		ret = clk_set_parent(msm_host->byte_src_clk,
+				     msm_host->dsi_pll_byte_clk);
+		if (ret) {
+			dev_err(&msm_host->pdev->dev,
+				"Failed to parent byte_src -> dsi_pll_byte: %d\n",
+				ret);
+			return ret;
+		}
+	}
+
+	if (msm_host->pixel_src_clk && msm_host->dsi_pll_pixel_clk) {
+		ret = clk_set_parent(msm_host->pixel_src_clk,
+				     msm_host->dsi_pll_pixel_clk);
+		if (ret) {
+			dev_err(&msm_host->pdev->dev,
+				"Failed to parent pixel_src -> dsi_pll_pixel: %d\n",
+				ret);
+			return ret;
+		}
+	}
+
 	rounded_byte_clk_rate = clk_round_rate(msm_host->byte_clk,
 					       msm_host->byte_clk_rate);
 	if (rounded_byte_clk_rate < 0) {
@@ -428,26 +471,6 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 	return 0;
 }
 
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
-
-	ret = clk_set_parent(msm_host->pixel_src_clk, msm_host->dsi_pll_pixel_clk);
-	if (ret)
-		dev_err(dev, "Failed to parent pixel_src -> dsi_pll_pixel: %d\n", ret);
-
-	return dsi_link_clk_set_rate_6g(msm_host);
-}
-
 int dsi_link_clk_enable_6g(struct msm_dsi_host *msm_host)
 {
 	int ret;

-- 
2.56.1


