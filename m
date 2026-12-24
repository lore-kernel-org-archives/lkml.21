Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105793;
	b=moRjK5ASQiT8bpWuszQkBS5OZjkNJCfb9HEeAk1nZVWzfzs0e7o+Tw/jGEqjeu/K2uIc
	 M1TiW9UJpYpcD0KQefYbv/UjlUL45bld1glnb2AHEQXY7Dr51g3vxUoBs/sLYiU0K2TTs
	 Td/jFr/8gR25hI3aKKqBeCPwz0Ysgg8t+qPiY9E7RFYkYnxJWQoOd7UHiOLX2fqXK9QVs
	 xYz2aZ7g3mCpNs80AZH1c5mH+xM4QYB6PbwqaTqBgFXbeNUUsZ5GNKRWK6P6FvsPC4IZ6
	 2X8uf7cm9rvPqcIPJW3MLJqpVhlnrFAOZBY2Y/38gR8MwhRTHbfFBRZIwmKFUzX7jCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fJ4DdBg9qL/GmMuoXNdxdepgtDgx9TIv1pSwjXPMXKc=;
	b=x0wsRAq++21PeiKuErr4bjyO4KZFiNF/keX+CzeVrtrAqwSbi0KLZkWlpdeXmXaP+bOi
	 0ra+Gd4ZXCsVjGpj9c6X9star97D2hSPGShhqmGUmusk/yoafJ9z3fvFIwx+v0SuVslGo
	 njAy8NVoC7AhbUSyc12z6a5sJD3ssmK26Bs2g8uIrk7jGLMUIwXyaPbKbMD77M6gBJojc
	 sdkBc47YGaRrf/mIvnbY3R/NoRrT5peI0cYgsVl20bhJckhYL8Ki8g/nI8PDvSYf4JjPZ
	 9O91olUSo0bz1VZU1DqSoo+DFU52VLvlwLsWDdHFHkSxTTkmnNRPIV8xWEcvjFfEnMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbGVi3kJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE72B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbGVi3kJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798105793;
	b=g6xtyxtzViLnzAVatp17MG5oqEtJi0NqzJUmc+zJ+P5o5kUyUWa9YUiIBjMoOdpGh+OA
	 juZj2PmYbiPJy9yhg4lTCod8SiIxZ/5cVkjR81D9jCjP6myHXR/SGXdc0og7MZ6l0w1Ru
	 8oZsbrLZEn/4APmm9JfCunieqXQxp/kkanDKz02w5MTl8185K4qm0g/ihQc2CSa6zySau
	 GCNpWE8psqAvpwlMEM+awHICXiFFz8OxgXI5NyP4PNkZhWZOvltCgp/rYfq3bRU7YS2bb
	 I02nhwMEM33BtGwPgfCyHTxqG/q8af7PX7xOuuMquaWlEBRQscjJ1+2loA38/KN9Vpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798105793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fJ4DdBg9qL/GmMuoXNdxdepgtDgx9TIv1pSwjXPMXKc=;
	b=h1WbOmTU2IsA5817rIXdFecpTJ/7d9lZ1cPFHYpwWpSHRztTbmC/aI88Pd7qa8s+jN17
	 /Wudwa/50ZqVZ1CITpuYDCRc0nehu8mBPzsMBuSZ51xL0ZseZVokfDu0ypfInFGiyAdBz
	 Ftn0jQwHPCcmc3iVInGzF63rV2b1DL70wHmIr1rxReiRx+9OQropY4bKi+4he3cT9e2Uv
	 ttLfjxHKTIPl2HqZuZmSLp+D0NaCELP8By3Z9xQRa+EqjkeFcFk7BEY4vYi5IyXaWV3oR
	 WZ54qo10SNLmkql2VcJ6gmjUQi7Ikyzusd1CPUQ8PzBdWueToXwcltlD/sbLVsNeiYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 401611F000D9;
	Thu, 24 Dec 2026 09:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105793;
	bh=fJ4DdBg9qL/GmMuoXNdxdepgtDgx9TIv1pSwjXPMXKc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hbGVi3kJ4I19jK1qu5XkQW57d+2kDh+XdPYCBwXgqHKTIssViE57EB8R1Ijp5MWne
	 MPkj7M5OzVrMqK3HlCjCftLtNFctPLQd9AYDyvtrDGBNTxHU39ue/ue5roiTnUN3jn
	 XzETxk96M3bhSKA1JdxdVtStv/c805HtJD4IFMoOpUSKDq8uKiZMn88fYuG9hWv4CH
	 Ot0uA6jUHc8xXXPDSnJpN+A+SXimteV2yPtqpMTnkUAYc6Ou5gCK4KhVrtFEIYrVTf
	 CEIEgMpGXKlZkuquP+fpzaDhW12yKK3RWulSaVFfqSvqxyk35yl+p4+DVNOROXCzDu
	 Z74Nwt+9+O4Wg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9538A57252;
	Thu, 24 Dec 2026 09:49:52 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 09:49:51 +0000
Subject: [PATCH v2] phy: xgene: Disable and release the optional clock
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-xgene-phy-v2-1-eb1f7f86ba0d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAL7qLGsC/yXMwQ5EMBRG4VeRu9aES5B5FZkF7Y9r0ZF2SEW8u
 2L5JSfnIA8n8PRJDnLYxMvPRnCakJ46O0KJiSbOuMqZSxVGWKhl2lVhauYGbIzOKfaLwyDhebX
 f137tZ+j/PaDzvAC03s0ZbQAAAA==
X-Change-ID: 20261224-xgene-phy-3d7228e2ddc1
To: vkoul@kernel.org
Cc: olteanv@gmail.com, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, mani@kernel.org, neil.armstrong@linaro.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798105791; l=3202;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=rKEqyukngxG7W6YV8gEhNwOr5bOgQo7eJP30W9yQVyI=;
 b=MR5bSbVZPRWhJ5rV4U50bpXNehYaT3O2sXbShqKX0GG65IIqFe+PyKIi8F6pM1xs0HJsdpe6d
 03r1D//QZ74BSkFnWyXevd4V/OAuFPukzSkKST07KHxaRqcQEstgKWN
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

xgene_phy_hw_init() enables the optional clock, but nothing disables
it: the driver has no .exit callback, so the clock stays enabled after
phy_exit(), and repeated init and exit cycles keep increasing its
enable count. The clock is also never released, since
xgene_phy_probe() gets it with clk_get() and has no remove callback.

Add an .exit callback that disables the clock, and use devm_clk_get()
so the clock is put on probe failure and on unbind. Check the return
value of clk_prepare_enable() in xgene_phy_hw_init(), so that .exit
only disables a clock that was enabled. A missing clock still returns
an error pointer that the driver ignores, as before.

Found with a static analysis tool and checked by hand.

Fixes: 88e670fe9d24 ("PHY: add APM X-Gene SoC 15Gbps Multi-purpose PHY driver")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Changes in v2:
- Add an .exit callback that disables the clock, and check the return
  value of clk_prepare_enable(). With only the devm_clk_get() change of
  v1, unbind would put the clock while it is still enabled (Sashiko,
  Mani).
- Change the subject and commit message to match.

I kept ignoring errors from getting the clock, as the driver does
today. Using devm_clk_get_optional() and failing the probe on a real
error (such as -EPROBE_DEFER) would be better, but it changes the
behaviour on boards I can't test, so I left it for a separate patch.

Compile tested only (arm64, W=1); I don't have X-Gene hardware.

v1: https://lore.kernel.org/linux-phy/20261207-xgene-phy-v1-1-1ebfb7eedc49@gmail.com/
---
 drivers/phy/phy-xgene.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/phy-xgene.c b/drivers/phy/phy-xgene.c
index 615e9fca97a2..45bdb489c8ae 100644
--- a/drivers/phy/phy-xgene.c
+++ b/drivers/phy/phy-xgene.c
@@ -1592,9 +1592,13 @@ static int xgene_phy_hw_init(struct phy *phy)
 	/* Setup clock properly after PHY configuration */
 	if (!IS_ERR(ctx->clk)) {
 		/* HW requires an toggle of the clock */
-		clk_prepare_enable(ctx->clk);
+		rc = clk_prepare_enable(ctx->clk);
+		if (rc)
+			return rc;
 		clk_disable_unprepare(ctx->clk);
-		clk_prepare_enable(ctx->clk);
+		rc = clk_prepare_enable(ctx->clk);
+		if (rc)
+			return rc;
 	}
 
 	/* Compute average value */
@@ -1605,8 +1609,19 @@ static int xgene_phy_hw_init(struct phy *phy)
 	return 0;
 }
 
+static int xgene_phy_hw_exit(struct phy *phy)
+{
+	struct xgene_phy_ctx *ctx = phy_get_drvdata(phy);
+
+	if (!IS_ERR(ctx->clk))
+		clk_disable_unprepare(ctx->clk);
+
+	return 0;
+}
+
 static const struct phy_ops xgene_phy_ops = {
 	.init		= xgene_phy_hw_init,
+	.exit		= xgene_phy_hw_exit,
 	.owner		= THIS_MODULE,
 };
 
@@ -1667,7 +1682,7 @@ static int xgene_phy_probe(struct platform_device *pdev)
 		return PTR_ERR(ctx->sds_base);
 
 	/* Retrieve optional clock */
-	ctx->clk = clk_get(&pdev->dev, NULL);
+	ctx->clk = devm_clk_get(&pdev->dev, NULL);
 
 	/* Load override parameters */
 	xgene_phy_get_param(pdev, "apm,tx-eye-tuning",




