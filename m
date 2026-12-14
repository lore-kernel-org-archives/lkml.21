Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230054;
	b=PNuZW8+TXLu6oPUb938wXl8e8pklnNpeshXIRfDR/QqRB3L4lFWiooZwCFfOebbHxDUd
	 W1R4nPSQNuzdko5SXtXU0tBYmQ7xO6T1BlKoeDy5eOF3rBdHEp28SxPAGx3ZTLW8aDzMS
	 7DR+KvV9zutm7gpx28iGfLTqqOK23u6E2pnMg4dVKobS5fyD4HS+I+/I/bNngOTxmsjj+
	 X5eIlvee2U1piWG/fhAC40p1jJwdTy09ezUAcWwjDgyQ3JAZF5xQ7hhkZGiGOG1S9xCsC
	 qmp8G9ghcuUvPq8h/0ZVzgTp4o3s+ZJwWUdhje9avRd/Tz6HEld3pSakSWWUftiFQcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230054;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	b=FdhGw2n3b8pMv7nU4G5pmGTmbg5RYLKAkdqB9x/1LDfFP1tBsy2V8+bjTA1vLAhsgOdB
	 AlHZ1jwr9TI3w5NDZFMPJOZRiGuBUhpVNNb5RP3BmkLkuzvsjedwyf80CUgaS6GF4A631
	 gExOsmxZ0GJ3Y4lsSSFVr205wGztCZ1lCXq7hDL/oYGF9O5zxyUztMTE144CCUdcyDymU
	 5WRNdamOMvT+9tUtnFoI4bb6Lq/erUA3UyPnsn0+8sIUw++WVgxqNz+2d685vPc5Ffqhk
	 GjtByddazvO2I1wgt8Z2XHeTHx+VyJtAzPWDPRKkq5gNEUQZfu1IySSV7v6F7wgomDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbJcNimu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB50606A691
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbJcNimu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230054;
	b=Elv52DlKalSKTGNIbu9KqUYC7C/5u8oqf4qKE1IGn3W5/TiL5GkqHdBBlLJUw62CbjEP
	 nNR6ECeqNoKH64If9zZG+RPG1INFYI0yargrcLMVz005hu7J8T5NvaZ63SF3/GAIDPvmb
	 ZYwjYoAY4cEgI752b95p2ML/O1Ci1Rt0mZzR+XG4Y5DwoQNWfieOJ7GSTZ3ueVke4RxmM
	 3/gpTReOkOlsFnIMweC3hv+ifYPbAH7BwarCDRZ2W1CKljcBSxYg7wqOJsCmBx28vzF1z
	 DX/BQHVy5gQ6HSWa58H0cK5eAKPdrbYm03pbbk8zJdPrZ1qTxWU6SOEcpYD91i3KYsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230054;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	b=ybkQgupuQz9rBI+Jc/jZH23jDiK9+tFJaLXZRPVsvA0maa3UTwO+dkCi2uiU5LyBPObI
	 hVi0tOCUts7vSVpXFX1yo3OPiGAOMbRvQHD2CdpDQxNAsRp803e+8buzwgL758uYiQzIO
	 Zl7V+w6E/6ADbT0NBblIwmxljbcEfHlpa3YWZgt3VQ7M3wyC3nanTCpJOdVVpEtmQVStB
	 TNG+/UGWKeFm4tjhNgiEUV6ZLM32sJrfsnrZJStKSgwneLUgx2EWjgY3AEaR8c6M6ipjD
	 EnYIu86UoZvd89N0hN9qCUtZj3/FapJjPW1UCvh8qFffT/ngErBCgLeyAqbxEc/Y1vw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F32071F01565;
	Mon, 14 Dec 2026 06:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230054;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VbJcNimuhNRUgDyLRgYuHCC1pph/Y8yR3tngR0qLsJGmdDoZMmi6EO1WCLdm6TX6E
	 05SfoMhcL+dwPk1a8ImO/n5KeGqJWrABQlCm0CAxzJA75LTaUwMvg+Yk+CHigXmUkY
	 kdPFqZifmrpDhAlANAQBy5zJIlh8RMbZEqy79PwfZckBPgggO1eWJEqIMGP491qrUv
	 kS+4bZpfS/l+Uk161olBUWRcG6+QfA3w6hxaB/zGC5HTkm1CZFyObEflPFvFChpsB1
	 MLbezGzv1C43gqrqSB8JZOo1vrr9N8p7FyRROy80lNnHrE136z8yamIQwFJx0xrwx+
	 UEnZzrGA3O8HQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E87A539CB;
	Mon, 14 Dec 2026 06:34:13 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 14:34:10 +0800
Subject: [PATCH v11 3/7] drm/msm/dsi/phy: clean up the PLL when vco_prepare
 fails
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
Message-Id: <20261214-rcg-v7-v11-3-dde6d57773d9@163.com>
References: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
In-Reply-To: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230050; l=1347;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=oKIyNLdKTpWgy8Vy/MdQMipxTLvv7zkbQj7UuZpOxq8=;
 b=5ti5YtKTFeyXJ8lo/XX/tepFMGAcIRUqgwTxBvDoKmfaGVOIiz7d5RMjTF3z+XUF9sGRUKIuN
 U6BGTz9LJJxCWP+j3JCyVhA5BosjKJTyv0Hj9iEzkk6eHgrMkikYuzq
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

dsi_pll_7nm_vco_prepare() takes a PLL bias reference before checking that
the VCO locked.  When the lock fails, for example because the PHY has not
been powered yet, it returns with the bias reference held and the PLL
control bit still asserted, so the next prepare sees a leaked reference
and a stale control bit.

Clear REG_DSI_7nm_PHY_CMN_PLL_CNTRL and drop the bias references on the
failure path.

Fixes: 1ef7c99d145c ("drm/msm/dsi: add support for 7nm DSI PHY/PLL")
Fixes: cb55f39bf7b1 ("drm/msm/dsi/phy: Fix reading zero as PLL rates when unprepared")

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
index ce86dbf61..25f7c2570 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
@@ -513,6 +513,10 @@ static int dsi_pll_7nm_vco_prepare(struct clk_hw *hw)
 	rc = dsi_pll_7nm_lock_status(pll_7nm);
 	if (rc) {
 		pr_err("PLL(%d) lock failed\n", pll_7nm->phy->id);
+		writel(0, pll_7nm->phy->base + REG_DSI_7nm_PHY_CMN_PLL_CNTRL);
+		dsi_pll_disable_pll_bias(pll_7nm);
+		if (pll_7nm->slave)
+			dsi_pll_disable_pll_bias(pll_7nm->slave);
 		goto error;
 	}
 

-- 
2.56.1


