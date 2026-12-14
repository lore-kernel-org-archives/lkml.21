Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233398;
	b=4P93+B4ewXPaiCqQn/yWsdIngkbreYwwMCl3aR7vMLQaNVgsxZKwbTtObaDhypRB5YVV
	 /NrKHDUZOu76J5wJ6o9HX+uv1J4wg+/6Pp+kX1OrfBY+M+GHZ0AqZRsr6ZzZrTdR8IX7Q
	 cNr2+3zETvHK0tW+lTY0vuAyDreR1QiN0SJRPADKSkUblStzYOepcEJ43tbW549jaDx0P
	 shnunvecsHqNziKeUH45Msb3axizSWwg0lcnMajTcf4pd00fnRPJk3UqnzQSLxA4X16os
	 YHMcwytmJ008nwfuChcn76XC2PUKwKzj5sGYmAy4Y2LKtRNMMiEeTJpm4ZFC4p8gnNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233398;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	b=BCbxkYD6jZFEOv4ZFn95jkrlWV/hJpEeQOAw00DWgE0C+6OiKLCcrF1hQqYP4HBTKnYK
	 +3dCMzq1LetLprxKNf65FUt85lyN83Yo7KJJlHenOR5YJYR+XhoRB9qDWdi0P611R8jel
	 iaC9ckY4i7PvnRIvh0Rb34mL3Lh3g/LRLd1ZVBrFioXGi1MrL0zeIljnzUYs2zn7l8Bdz
	 Q8SdT6pkpKcsDM1NuIUvtt9UJCkh1/ylN7OEtVtj5PlTzcyBJIBCPHz+W12QTdHDoanAF
	 8kx7/cr2ZOqCZpW85Oj/9+Vhcj6AgyjSL6pskYleHx65vJZ3/kakaymMOhrBfMxPhLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv5kBxuh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353B4606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv5kBxuh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797233397;
	b=aVpBIIRdsdw/W7GK5+7KZ2VrmwWlGjTFObYKKbkOKQTLxxy3AOHbpuHvtuB02oeESf1h
	 9hAOaqD13bwESfep9CG+Wio0YKgqLJtvmlVj+k+cGM94+B/FdpGfxxfdDdVOlG9P0mNpe
	 nAWC39bBtdOZynuQ3lgdJ70NhrAGe0BGK3igmOGKik4FnO4He1HHZ906UiWC7+9+bR8wq
	 hJRtFRL9ByKzxqW0LhO9pEQPDc7fQ2e7/5e2gum2q55UhpUn5F2fHPe2MWRqPyBCP2apE
	 4b63ZTl1hlBC7L3c5qQv05HS3QvOV0pb5ncVwhrve6bb54/lKUzY6jWo7k2wtbc6qDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797233397;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	b=MWzDF0nNcmKAfC3Ute56o0FWUZ/yKNxK08yq+BVMxel0EunA4pjTQQRiofBBDFNebVxD
	 NW5S80kvb64Rjue3aKhicoozhUPCCSoNBiU9U7dWpcG7oZ2UshYglBK92conLsC9fTfjb
	 9Zfv7AIVrkdyA6XSpBUSPOwozIgQ64ZBIRtal8/yqNCAvZx0lnmWSnQMrC4ZIPD14Tibv
	 SvcQjNg4+oG8wfYbhvz/oUrZYFIzR6brDLgYom9Dz7candxOypT81NGXNij9DRczAz7vz
	 Q5DDCzGdM3hBLphnh7CXJSFpZxbNq1mwnfZF542U/JlFahJ79uRrwwM0dkXGea+DFJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D11D21F01567;
	Mon, 14 Dec 2026 07:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233397;
	bh=sR6au/2xVknJZwP5B4vQYukJEno3HVX7ew7RDG+UCWQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fv5kBxuhGQuLzEIgBqJhgeegr5Tcbre40DQ83rqM2r9PczyBGgkfICp9wKgsbhng/
	 DCbH9mpyWqHwTpQyWGo3ggSuywKhDSTkPOXWR2epnUiZD/ZlIsKVKcGavadGGFT4T9
	 ci8p6mr1DQ1+B9TI/K2ML2A2FJxPEWK/757AhekYVbR2Qoj0OwLGnXkpbC9qjmBj5b
	 lwUVyv1MsS76hq1kj6gbxUHWMAjEqpaT2dPM9WQKZ1myVi980gUN07g9L6MfZ3C4vH
	 hfZQeV1Xjox5e4EUjL6aH+ATETB9XmvYfQ+RipVxdrtQFkw//A3vSfd21vL4gffY5F
	 kPP1524rA1lMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 605F053A36;
	Mon, 14 Dec 2026 07:29:56 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 15:29:52 +0800
Subject: [PATCH v12 2/4] drm/msm/dsi/phy: clean up the PLL when vco_prepare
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
Message-Id: <20261214-rcg-v7-v12-2-215de15749cb@163.com>
References: <20261214-rcg-v7-v12-0-215de15749cb@163.com>
In-Reply-To: <20261214-rcg-v7-v12-0-215de15749cb@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797233394; l=1347;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=oKIyNLdKTpWgy8Vy/MdQMipxTLvv7zkbQj7UuZpOxq8=;
 b=UTdddGpU7SsaNdS72wRo4E1YGvpKWja9Kbj7B3U5zanHKDeyoYeYrS9cvwk2NJlg9oCmVmsHy
 mPIXc3DHkFIDM+21rKiVF/tqCJp51eGCY/prj93xwzi4RW8yw68J+aM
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


