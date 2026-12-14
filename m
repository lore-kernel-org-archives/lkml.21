Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235433;
	b=QvN+MhaVSiEeZLO63SYbCd+zWw6pYCwSPIi8k4/KIC70jZR0F5wQ8pz/g2ioBKfRyEPG
	 F9Pa1PhKKpjCELiww2KV2jWvDjtVN+LVCi2MtDEtdz6fqVP3wd24ME0TQeXQcDvHzxBD+
	 AVi6P1bpK7kXdDG7NKxlmsK+ajWDMCZNENf819mrgz15NNEtcY6ovb4R6S2zDeHD68DBc
	 qBq5yPaz6jKo6Rg9RrEmBxSyUsMsaHXliiLJgg8OwUog52Fm012OqF4lgia0nb7ZXmh2J
	 9UJHtMetJC1B6a3+zGuZN4NtriaWNS0pW3Ni6Kdv7jxWoJM+8jORUpJlL84TXruGbrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235433;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	b=PjfR0zuxWEH8W2BEQWWVRhOx/A+arhjW3xcQLUDTlfQd9Dx+36YGAfrcpzDLrNBRHzux
	 fggifPbdRBkLCOGo0XPtCj/2QiN2SGWAbIySfU9JF1TfZQCklOOmYyvujBwMKhsa1MIw/
	 htCb0sStJFdQ0DAt2nx97cae4H/h9ToW0Uuieq0aRaSR50ogFbMHmNyLqOnZSBe/gkYH3
	 SOHvVj7dfWRJv/6O79SwUjMqBK2y6+91ynbceO66u2mCJuF0KHukErpFZR7P5pUbh5exO
	 QM9n/XGHRb0Row5wxLFMkHwnHc/9uTaauliZ8uvKMm0fxb1JwciPt6GjaDTetdkk/eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt7SXzyE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC2B606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nt7SXzyE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235433;
	b=rTIXaqlp64C01cdbj3uHZWq1phVKrRfJ7B6QXSjaMR40X0o9tVyBvK3F4sH5nskDyB/w
	 qRcWl+jIvGWrr8nqW3fLSM0Ak/+FMSGsOmcWKnogte+MUbKQEoNyqwl2s6g5alm2VLloI
	 J4K7STksYVwkQLdS1435dNIDocO2p7ls5ojqdQb8c1AbXPrNz9Fl94sF2qfC2UhY6abI9
	 g+S4TCa8xDHNo+rJz5L3YkNDt8lGSfzI28tAcCghZUBDosac0XCzqtmUk0DMClpNTbRl6
	 rQ8+B6oi2GKgekikOsEfTJbE0nMdLBHq0jDWD1ZXQpGgUtqSlyZcj7+aQbuNJRMEYyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235433;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	b=K6rbv2qRoDs+rQtTSVbf55vsUIJypVD4h1Bx8hKFqnu6Zc7QlvOfvi/CzwzIgxslJSzM
	 3ADyePy8KpVbmIgE4trw97RsHaRqr0ssl4hFdl6hkzTCO7iDt+xAN5DcD1Ia0Db231NX/
	 FhnsDgwsRf0rJpXTfusBrjvkQTBAPMlNgjJ8lX1W2/D0IiSpg9qu3zLS6ly0mUf0VJz6z
	 AjgilrD5HUuDRizW9rTCWlm/TgZiMfXUuAguIk+hgjHQOmtZ46bmizzjoc5NXBUlCszKU
	 l01RR11q73SzbeqDWOvCMgvI/5O4KdaZYTjPvEg8gBn6FDf/vlOJXCcCu9Gv5hT5x1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 465D61F01564;
	Mon, 14 Dec 2026 08:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235433;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nt7SXzyE5+1cADztN72iT/u6GjC/EfiaOtYQJzz8yZN3B+NvTFk3NGGp8lTnZEMkr
	 c/0JHmwVp7CvmaQYsRp2OnEQ3aUV35E6wlhoGcmFVnJXHoGdsfZlSboQOnbAmtxET2
	 xNQtGkrHLh+k393W16BZKLrcKy9LnSQ1URXHx/8deOO/5/d49p9fOXM/HHwtsejYoM
	 rjdD+rAIYK0iNlrVasOQETN7TxLs9gkg/71nDH09DjBx9vv3ivFGMynqTOi0guD086
	 J5QvXogJHN6xxGPfmITFRG+mkuHC2zsMbnoIClcR0g3kEbCBQTQcu/7mTQgQV1OQ++
	 xH7W2Cst+8EGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CACF153A59;
	Mon, 14 Dec 2026 08:03:51 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 16:03:49 +0800
Subject: [PATCH v13 2/3] drm/msm/dsi/phy: clean up the PLL when vco_prepare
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
Message-Id: <20261214-rcg-v7-v13-2-be20967942fe@163.com>
References: <20261214-rcg-v7-v13-0-be20967942fe@163.com>
In-Reply-To: <20261214-rcg-v7-v13-0-be20967942fe@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235429; l=1347;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=oKIyNLdKTpWgy8Vy/MdQMipxTLvv7zkbQj7UuZpOxq8=;
 b=25wm+A///3RhZbtyRRVg4umRYiGF+SYvJ+z5v74tnbtaLqn7txw67IGZGBdureVRLwdDGYdgZ
 0OeG7K7crFLC+A/7vUcPUqxybMsnXw+iYHh2yi4mov4gzyIw7ImiS+t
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


