Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216454;
	b=3CDfLeV8bj5YMiPUQfj4pmp1HqWiiAzIdz1ErkcS1377Neu/pnqK5nkGDD7IhqLqWHJN
	 BCQnyNsm6/ZDwo9gtH3bTfGTY7nRZoGgiQ+W7QlQ5fpZy5hPa1A7wSj98+JAJeCI5a/2U
	 CR2g/LGTAW2oF9Xc5uE/gfI1q0TtHUYahry+0mDmoWBdZtyG8gE/RPPLo95OnIznxQBtk
	 k0e/eTuLkZUGuZRplrzetAeoGlrMTHMH8yx2VVQuHQMOyPdPXd2Hy9AM1DXiO2ehalNLb
	 oiPVD9MA9ufwEoXO0tYB8RCaBa747c/6ChfUDzAsyaw05+j78DJVpWhMHVpTWcYrZdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216454;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3+a1OU3l9DdF+o2R07wQbq7elrdiYVfb5BGGy6N1v2k=;
	b=5R1adaGRDW9BYLGHPts2j+6mD6COK5SV3Bg10Q2guHaI6RHnXi5tJqcBB2VjE2rG8uV8
	 GN+PHvNqzBDTnbExnNjpWTM1RVRaP++1XAFC9n1O4A3b3ThDz/C/gRr87apLXwxS9tVa6
	 W0TdEr3MvivNTSLgRVM7lXQYjvU5G+4in8CheLEvRWc9sytrjMVFSzzea3cSoZAB8O+Ie
	 hgMVZzjQODaNiJwpf5j9iwPIyj0EA4MKmK9Cqd5rl6p8LphpINsqFkquNCKPW16zx9c+7
	 oxuyP5YGzyO3Ifv6tfwC5s9KUmHTl/hCdNazhIQgL/W9DCBb/jVwI3reaszhAPx7/pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9sjMC3V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E620C606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9sjMC3V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216453;
	b=WE3Zh788r+Ty1WJ8r1klX5IbeALCchRaCc9J2XzP+/Lys3ufIUzJP82dGDU2YFFm8xCz
	 a5KmxfzFXakOuTjX+yjx05Mdoh23YPKoC1idgdKpfC+YZWXJFFD6jF8w3GBlgR8aMy4wN
	 CPT9vyq9K30jJjxrJExkb3GXx395oGgoAVNdIPEo3qjFq8vDNAD2bklr4ikRy1Y01o3BA
	 ZM9iyIbR/An20/pjmZaIGi15uDKVYSDbWCDklYwMQVS3DxaLRm8SNlk/l+fsddMXiQL9c
	 3lAetlgnMZ5flUc+JeH7RrpfXn8Z5iLdkhdBHydeTlJ7oILAVEc3JXw9Ol5XuPtHxrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216453;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3+a1OU3l9DdF+o2R07wQbq7elrdiYVfb5BGGy6N1v2k=;
	b=uFNuWWDBG5fvdbaxcWW4PLzNqWiA7lAVNHdUHAchY6jWedbPur5DATN/mtuV/OVDJR1i
	 jGaiULyVpOrkKRqXYBrRuR4wc82gYFlZeKVcKv/duzkVV5W/qkUKfCHkeS+8h6DnEMV0I
	 z8140JUvqBNqUnaLmpHXaXNsy9PLBxVny3IHz7rnEwDq8t5nC2/G5fLMb7IGyZ/PusZ20
	 BoU2457isovQgP92HokER+fc/KsBdkfdbnKYIiCvWwofSlsOf0cza2APrUI6Ow79o7or8
	 sNp22k2U0AZeF8CtaQXvax7r/FhMjhmF2qRYpUS3g5OTe1M2uOEYTe4ry5KtgY5/V0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6ECB91F01563;
	Mon, 14 Dec 2026 02:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216453;
	bh=3+a1OU3l9DdF+o2R07wQbq7elrdiYVfb5BGGy6N1v2k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n9sjMC3VhqzFpcdO5Mo31yBhf6mrDgQLjKYIE6i59mMoG/PG5vwy2Dv6VtmjioW3v
	 1qeC0avYMwwXHPPos522tH/xx7SpIibf9uEubyMZWJk/8lhxTvLoC72COUc3FqClzc
	 SNIR/IWYwMzqvM4zpBzbMkQYd6Lj0WxKZFYPnPd5he5NpldYle2dXxKGsvLhfV9KBf
	 j0aoEw7zeSpuNjJTzfeM5YUXgkuRzPYoq+VJ4y46MqV2ln339XXKWCqMnf4ltJudNL
	 KKZTrckIVV9yTD35tIS2pnyBtB8rQ6zuUf7MkuJYlDf98B/bs8roC6CmJA81jWxCej
	 vjPjtPvC8yZmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F03325387D;
	Mon, 14 Dec 2026 02:47:31 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 10:47:31 +0800
Subject: [PATCH v9 6/7] drm/msm/dsi: reparent the DISPCC link clocks at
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
Message-Id: <20261214-rcg-v7-v9-6-43a04ed7c811@163.com>
References: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
In-Reply-To: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216448; l=7986;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=VeXhBOUlxko/QX75zQHUHcItm8Hs8qDS5CWyMzgniBE=;
 b=2dxP0njscA3M8gqATiUng+qd8eKnd52nGIEGXnK8iXjvbgfK9Ptrz2vP4rCUAGf05Ki4i3l4y
 Pm3kE73gnrSCNL+qD+zOZNaG2JS4GRJxxcUNHUPA4k0rj8tzr95Jp7t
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


