Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368849;
	b=Y+BgG6NRH+pxO2IBgWMVRD/vlAtRy5zl57J8IO2aRqD7pVqsxsSCuW2Wht2lqQLMGh7F
	 qBoTOK16nXL05+t85zpyD6Nb3BoHnf7435LwlY60KKDU4LBjdpR4ubaEtsvx/3kSKozIr
	 DJ1TQNNoFpWc1jcuZSpXYzwdAjCErf0b35m2hrK/I2GCJfQZpIOy4D3YD6a246U1jzJKd
	 1fsAq59v5OYWtVuqVjxiXQIxcfxZc9lpQm/P3RJ9GGGsEKftXUKiB8UhoXs/L7lxakFtu
	 C0eFWfSY6+LsLpaaxvdJR4jRakZE69JoCVvAqLg10IBdySaKjx2UPr/WQFLMX3HnsDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368849;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1wE8yTRQuUFAfxQcimBUfXZYhKAY7mafEjH/qNiWXiA=;
	b=BFGXreJjjiCb9FvRttu1H1gFdabnS2YPKPioAbO6veNjiy+hUQ3guILP9AjDWSDwQaIF
	 5UbEUYCdm92U59aBws3IKdZkEe3szik69khht0ERtj9XmiZgeurSJnOISpIK3NaDcE5YG
	 /QAizboQ/K8gosDStb4RHUayyb17pb9ddKqDE9DjWQq4SbcDTrR/bXAuclQxu8DmZpIi8
	 dNyHVnNy2pmuSPaRcmOLHnqyAdCKLIKtkWVVF2Cdh1x84ZkswZz8BGhnfJ6NhX2kBww48
	 pn8hhT0tu/MclCuandsdUZ1cnFaaCmrckzg3xYu9jOh7MFr39tq0lrVQjd4cTqiNSPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxRnUddn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DA7606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxRnUddn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796368848;
	b=P76Y+4PTuUTBg4TQ87c8WdhKVctUkbwq0i8FBcLhoxs8D+v8Tf9niZEMZ022bVfWEuCh
	 epYxXlE7VsBythyn7xewmZxdHYCOA7L/qoAG7Q2hELqXzywUkgsulZ51dWgTc1fsc0ygO
	 krkbYlyq69MVA3j3yCeLCXiQXQ2GaeLw5gHrRyeKJaJGbCfOsMXc/1HVmm/EOp/Y7Diqb
	 5ZQCbIckBkXrH6AHUMIDrJ+ctoFQhMEfs1nGqMi3+WSasCqHhJ5cQ9dJ5glTz5iJv46f1
	 i63M8qqR1o1AZGFLqwz4phjA/CMXWuFafBRpZLdTMasduPVz7YsxA46elsa3/2wtf6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796368848;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1wE8yTRQuUFAfxQcimBUfXZYhKAY7mafEjH/qNiWXiA=;
	b=Jd4J2U1gE2tTVZodA/His0DHMCB6krjMrkjteDKX3xXEDMeItUhanOn/EXkEDeW0vxcy
	 5wKF8BKQ9PM/gx2GmEJ6k6zVa4YZfOth92KcZ2nvQWiwM2qlWv3cqAvSRE13qh96aOPJA
	 L8M3bmuirQdxYYfs74+FM/sGJu9JRb/E/tv83mhkoTgHUXwxVm5XgPKtyjFv/FKYpVbZK
	 378iOT5T+sxaDbd39GHFieKdFr/JKsltQufLbvvmph/nMP8lwGJL8qvvbgXIMexJ1sUlW
	 c+aK/yqrf5DpbyN8w3K+AZ/6c/pPiUDvcFUlxEGfXK4asyhACmGJx7GylsuHBIe3V7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 239DF1F000C2;
	Fri,  4 Dec 2026 07:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796368848;
	bh=1wE8yTRQuUFAfxQcimBUfXZYhKAY7mafEjH/qNiWXiA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RxRnUddnJJ7q9X7pE1hfDi3tlpkiywMFN06NVyd17VmaANavcaqUdmgAL94WixVzu
	 mL84Si7XEQI5S/RqU5XlDflzI/Ic4QOgetdxxNEVAyxQjI8J1b/UGoLx2LWdrCADHo
	 k4ucpoczOmAIVG1Bj8ISo3RgfovP6CYCJ94JfJX+osMF39RNvh1mTejUuSz9IcvqIq
	 X/7LlspmEYNHWW78ll9u21wFRwxJix9KI5bn1m24BsX3TEBmli8AiWtCIZ3AiWw209
	 2AyF615RanNC7QFocnuAhjtM2IHAzc1SST4qe+OmEL9vvFDrCJBrNn41TrE5OjlHcM
	 sC6BFK1965ncQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 769904D98C;
	Fri,  4 Dec 2026 07:20:47 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 07:20:47 +0000
Subject: [PATCH v3] phy: rockchip: samsung-hdptx: Power down the lanes on
 phy_power_off()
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
Message-Id: <20261204-hdptx-lanes-pwroff-v3-1-541ddf143bb3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NTQ6CMBgFr0K6toa2UIwr72Fc9Ocr1CAlLVYM4
 e62uGFhXE7y3syCAngLAZ2LBXmINlg3JGCHAqlODC1gqxMjWlJOCClxp8dpxr0YIODx5Z0xuNZ
 acWBGSElROo4ejJ036fX25fCUd1BTNuVFZ8Pk/HurRpJ3fwORYIIVNadaNlByUV3ah7D9UbkHy
 oFIdwr2W0GTwgCwpmFlBYbvFeu6fgAIqCKdCQEAAA==
X-Change-ID: 20261110-hdptx-lanes-pwroff-5ddc6e3fabb2
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Damon Ding <damon.ding@rock-chips.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796368847; l=3065;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=aITniBwEgcW5PcGEfehFK8+qmJwp9S8x2P1tWe+Tkcc=;
 b=YL6a00WgfrOoybqpYKuAQfmnZhTdli/B6dUdjcY6+8knT6dZYnnswZ4lWWneR9TLi4BEM20kX
 5YiZFAxtH3BBru92SO7bYIsA5GPKa3TJOgQLwVeK0LGXm6Zb5jUYBlq
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Since the PHY became a clock provider, rk_hdptx_phy_power_off() only
drops the usage count, which the consumers of the PHY PLL clock hold
too. On RK3588 the VOP holds it while runtime active, so with another
output in use the HDMI lanes keep driving the link after HDMI is
switched off.

Disable the lanes directly in rk_hdptx_phy_power_off() and keep the PLL
running for the clock consumers.

Fixes: c4b09c562086 ("phy: phy-rockchip-samsung-hdptx: Add clock provider support")
Reviewed-by: Damon Ding <damon.ding@rock-chips.com>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S), HDMI only, with KASAN: 20 HDMI
off/on transitions and 6 mode sets from 1600x900 to 3840x2160@120,
picture back every time; two s2idle and two deep suspend cycles resumed
with a mode set after each.

DP mode (eDP on RK3588) is not tested: the Orange Pi 5 has no eDP
output and I have no eDP panel. For DP mode the change is reasoned from
the code: the next link training re-enables the lanes (set_lanes) and
deasserts the lane reset (set_voltages) through phy_configure().

Developed with Claude (Anthropic) as a coding assistant; I reviewed and
tested it.
---
Changes in v3:
- Always disable the lanes in power_off, drop the DP check (Sebastian)
- Kept the Reviewed-by tags, this is the only code change
- Link to v2: https://patch.msgid.link/20261130-hdptx-lanes-pwroff-v2-1-fee377304ef6@gmail.com

Changes in v2:
- Shorter commit message (Damon); no code change
- Collected Reviewed-by tags
- Link to v1: https://patch.msgid.link/20261110-hdptx-lanes-pwroff-v1-1-c2f85b7e06a4@gmail.com
---
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 6879eecc5a9f..14bef86635d8 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -1768,10 +1768,24 @@ static int rk_hdptx_phy_power_on(struct phy *phy)
 	return ret;
 }
 
+static void rk_hdptx_lane_disable(struct rk_hdptx_phy *hdptx)
+{
+	regmap_update_bits(hdptx->regmap, LNTOP_REG(0207), LANE_EN_MASK,
+			   FIELD_PREP(LANE_EN_MASK, 0));
+	reset_control_assert(hdptx->rsts[RST_LANE].rstc);
+}
+
 static int rk_hdptx_phy_power_off(struct phy *phy)
 {
 	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
 
+	/*
+	 * The lanes are owned by the PHY consumer alone, hence shut them
+	 * down right away.  The PLL is shared with the clock consumers, so
+	 * leave its fate to the usage count.
+	 */
+	rk_hdptx_lane_disable(hdptx);
+
 	return rk_hdptx_phy_consumer_put(hdptx, false);
 }
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261110-hdptx-lanes-pwroff-5ddc6e3fabb2

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


