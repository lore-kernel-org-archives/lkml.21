Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797227960;
	b=q8pZpz56mhkFkeoSD3KpcpOw+GnJOvigByfdNINK7GjKaUKyRAu4a+rczIdWQO9QoX7X
	 e7kLxcgvPyb0jCtscjKh1sNu6OjsmBACie8UmMgTAGTL6JBsDuPvZe4wpKK/+1+uvPh0C
	 31AowS7dpZ9zG05ZyLQGRdpgtouY9yFf43zvIAAoEsKDRjsEx0JVxXLxrb+3dHRGIwaDS
	 RXG3nGCA4zangLIGRNHQMIkIHvL8BH5LH8U39ckAhwDNXZFQkWmGtmu3llzM4063dJqDo
	 spdqENeXjAQQCR+siARvFRKg1QtEChUeVLOFaN4FF9hQoP2t+sW299iN8Uw+HasZzEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227960;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	b=BGQfJBJGa1Ri+1Ig1DWfbluZPwlFp2uRZuSTSL93mHheyotSryN10EUjkNnZLqojwpGi
	 WZAiTYzuWqvNRch1/MpcH8W/tzqfTqcxAdFREQt2U7eehN5RzmvEGIQV/9KHbiETP1RU5
	 QL2fkmdHSDNCTxzApuHAsQEIcW19lOlgDj8XyhkzHe3/YNpshmAtxoh5rUeaUP4KFjgtt
	 gvrAwpV9lPGD8YY9vV/idzIj4ihR7fyv2zv2r4jub7ftaCa2se8WQUbc2qih9EPb9f/AU
	 4TjXmgmXfizVn0mahaoHBQGe1BasdYB2RYaxHNjLmvbi79mJvArNatm+LeSZghCypzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5gmhiLv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5587606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5gmhiLv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797227960;
	b=Mhg0QB5mMdXTVxuWbD01iP5r3dWpjylHA1iQNdL5wtPr/jpcev/i28vCE874B1lON8jV
	 RO0f9Z5NUQq9zS67na0YK9iAs1XV66VT3KLH5nQ7IQ2qaWXo3lK6u0U7j0ZGHbABPvJZL
	 eFxLEgCRZ2Hwa2Fw3RbzeIiqn+xfxbfJZb8fMIWzfzLnFLZMOOI2RDThEK5DnpH+nZ+YA
	 69DgPSuKlLZDp7eF4Bg0APzHTKHfJ9FVjT8CI40bIG8/6KrTRqxxLJQekrs6RXEVpuuGe
	 ZMFPFSTwCG2EzfZ76hdKlSFaSqJVD1AXVl3N0RQuZmJ7yztUuIuqdqK8XE6T7PJss6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797227960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	b=thHWXj+87DAsaVOBck43q/vzCIm/abNn4CKM9he8g8c3q3CG9uxRaYFlpkMc2OBmn2dr
	 hxG7bcy4WaxlClAAXpUN4CAY3hq2kqUSN+TkDZvvGcrx/BWhdIy+1AVdokVAqr6sUcgqE
	 0oYwGHoUKoKTFMRt/I/kgR+m7n10QUkojXEhvKkRIgV3dvdQe9YMkfSmSjUOBvSotNXzG
	 9EBqr2tuYmBgFuKYRmybLbe8a60IQMP+mWNeaebuwM1A/tie9q8qaNrbKk61Ql8G/YFvH
	 jo4AElyZJClSds9uEu2ET+GtWDezYEHH/BwtRCfzAtFyySSiuE0sZkcC04EPdKQ6h5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 943581F01565;
	Mon, 14 Dec 2026 05:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227960;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b5gmhiLvzg/eWmIOCniknF/U4UPNukVm656bbRy0OZD7+0m3663xowCZodBcWupQC
	 zKdaXhSNkCt8rLKdLd9f95Axyit8JPzVJtJvOdpggwxlh5Esb3HBI/TorNRc0VVGYF
	 vf8gF3o1GWcfROr8oe0+IRAjJFbghCo2g9cu6ronWcJxJ2zytxNqSw+YbKDndktC75
	 CvQHt2zC3GbDgj5WTqIJGpu3Z3zl8v7md4FVre61nWi0uUsyJnXJLKGnV4AYe5Rm+C
	 DN3MgEKeI9BfuDZYKzbIV7jsGhj+P9E763q6SIzJGrgKFvWgCPGxSnPsizC/BIhJQl
	 Yr5DNLhlBsjAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19D165399C;
	Mon, 14 Dec 2026 05:59:19 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 13:59:09 +0800
Subject: [PATCH v10 3/7] drm/msm/dsi/phy: clean up the PLL when vco_prepare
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
Message-Id: <20261214-rcg-v7-v10-3-72ee59d0d5c1@163.com>
References: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
In-Reply-To: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797227956; l=1347;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=oKIyNLdKTpWgy8Vy/MdQMipxTLvv7zkbQj7UuZpOxq8=;
 b=NaoXZ0cUv37jxdi+7fI4FzfCKixfVX2Ld09xcya+tLTBo+zAdrFRDRpjsY+2JwRcjxyWjs3XC
 5Mb5C1jAKHHAZsZe9RTMIpVOiXJhAHMZkAv6OS46uWT8Sb1N3IMiy0s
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


