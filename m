Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588137;
	b=XpxxX9nC9ByQln8/RETa20131o2Tf+fbwQeiMoSrLAC6B6XkxonaoBVlx2G1ojTEfrZs
	 g8c4ph9imuZ4yNrljBBdZjfpBTpFWtzHSKC4/OgzTGgJHufxE0mqEW8Bu0+PQU7fx/4Wd
	 vEsGq02VtQTjWzoMsRntar5JeN4c33MXu1UXZdy4GaD+P7JoESyFAJeknP4lltZAnzrcM
	 8MKC3f53b9kIFlRF6+BsdDGkdhf24FoNF32EIZiSO+dSO6jsrk6zDLFz6XzK3jitwE2jz
	 UwKRFj5yejXnxg7a8EYCVI2VZgYP2uRWJAEtwNVIFbt4etRaPah3VO7SqpyYysnyqyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588137;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jPdKA7ID+Xljbqs0u6+1NNRq0zgDRaVIr0G5uW0vv3o=;
	b=l1+zR9Ufl/Xv36Ri+OgfsxIXz06XaWT+D4x4neK077uv5cqLs2cl+zAjU17+FGO75KB4
	 KgF3hgsv07k6DzcBRew1sueZX9pHJm2E8mDLbKqQOwt9gNiifxZ7bZBMf/E2O1D/rpv8i
	 t+CZxjIFJoNBDE7PCXbt+ne/kP64/ZKH+Sx+8U3djnD1dhrC889NjIt3h9P+hlepRasZL
	 jI/hbfxxEVwtbma2bDypeboqgcH3LU0r/CY+nITyxGCAah7fNovE8dDOchU8wIrp5sOsx
	 t8GzjWGP1xLxNoPkdTiHMiD0loAr6jt22oKWGPZoXUqF6m5JfTifd6yhHbu9rQHjd6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mfZiNSE/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A66606A334;
	Sun,  6 Dec 2026 20:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfZiNSE/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588136;
	b=wxjBWay5BgyfJSsTpvo47I2lVewxFt9pQFU0MulsUH2z1Jclt8CduPCtqwGbLoXGWhzQ
	 RNjio1kCbovHv07tPV040HYfnZwDxz9J3qJU5c4wiGJSgJfoPTkBjsSU/ckIOqs5VtANR
	 wcip6WaK4Ic/842ngRkKkehBv9pz8YM4pP/6vEnb5Savmf0ukeh9rPttyIDrJoGE63OOT
	 /bV3MIGysMqpHlRQPCw01Bd0fJtJpJg67D28NZEBC7bMzxZUU1kdQnFmQQgyy8ZqlRShK
	 Roj/59X4JtcBAxMk7uwvo8m6pG84pilM2BoDFHB1XdghHhNi/59kYYBFr5DiN5rVAZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588136;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jPdKA7ID+Xljbqs0u6+1NNRq0zgDRaVIr0G5uW0vv3o=;
	b=WKfIIMkSBjTFCg09UduKylQDEWv4CVHiPgyNFEYy8H7H5qedfGvhs2zGo7Xl3+gB0gUK
	 cETJgal5TDx9OFiPaVSFTXiphOiy3ZS66BnaT19JnIuAHqAPz5f+PqqRdxTmL75hrhlDF
	 6C6+fI67wxgHydJRhMtQVE15XwsfU1RXQceedO0NY+VaSPwGHa26V4+d/M9ED1aVqJDiH
	 TSmOjp9dRYS+cbzbsu/2bLjxY5EUZPC5yQp6HJk8sQsKW2qdY3yfZTYlbg6P3YtwLzocN
	 itaDxmdq1x2CrsrqcCgP8pATTtbn7QxD7pnRcFzduzWxR/hvoHfz3ht7VBZ7fbAZXhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67BEF1F0093B;
	Sun,  6 Dec 2026 20:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588136;
	bh=jPdKA7ID+Xljbqs0u6+1NNRq0zgDRaVIr0G5uW0vv3o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mfZiNSE/Jw04If4TUigtz4fZE6il9sT6a0RCQGbGXYkbctWVMkyX7rpOpfxCYh59H
	 GotaE/oRN7GchB/i8qVFdSkw8URS0nymhshI0WIxbdlfLr6v6LHiaEj94Hsukgh62R
	 CONs74t9hcbW9U9eSbdJZ9W4L32v+5QmsctaAV++6Fh4y8YnCiw26rMNGShN4cp+sC
	 RiTGZMYWNpaMTHWNY0lYmg60wNx9aK6vXFqjGTAeY+xOf5HocMVXFeaYtSqPbCYFOb
	 mCXRwx9Ugpc9UocnL1AFvSJBX/Wc2NdJxoEH/kNGfS4TlfXhAtfiB+lmreyaH+UuNk
	 HGDzu46h0LIHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9179508FC;
	Sun,  6 Dec 2026 20:15:35 +0000 (UTC)
From: John-Michael Mulesa via B4 Relay <devnull+jmulesa.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 15:14:52 -0500
Subject: [PATCH net-next v2 1/2] net: phy: realtek: rename the 0x001cc862
 PHY to RTL8251BE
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
Message-Id: <20261206-rtl8251b-v2-1-754bb4264ad0@gmail.com>
References: <20261206-rtl8251b-v2-0-754bb4264ad0@gmail.com>
In-Reply-To: <20261206-rtl8251b-v2-0-754bb4264ad0@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Daniel Golle <daniel@makrotopia.org>, 
 Markus Stockhausen <markus.stockhausen@gmx.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, John-Michael Mulesa <jmulesa@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588135; l=2855;
 i=jmulesa@gmail.com; s=20261206; h=from:subject:message-id;
 bh=Gf1juX95l6AHzKg8YWW8+mJYJYRqGGzk59OC/GOBesU=;
 b=3Q5g0+hc6o+Ya6J6pKg/h4kJpGsxTXzse/UH/wwKxAsXwE0QHvYWITreUNqYI+mFi62H3xCiX
 3GREy4lBsiXBb012ZasBeQVwI9MxWnkVfAB4kmrug89EUA1rIbJw1BX
X-Developer-Key: i=jmulesa@gmail.com; a=ed25519;
 pk=hDIT5BRaH6tSc8yLh0uxKDfmJnrTP69RaxfO3tW+YME=
X-Endpoint-Received: by B4 Relay for jmulesa@gmail.com/20261206 with
 auth_id=1769
X-Original-From: John-Michael Mulesa <jmulesa@gmail.com>
Reply-To: jmulesa@gmail.com
Content-Transfer-Encoding: 7bit

From: John-Michael Mulesa <jmulesa@gmail.com>

Commit 5befa3728b85 ("net: phy: realtek: add support for
RTL8126A-integrated 5Gbps PHY") added the stand-alone PHY with ID
0x001cc862 as the RTL8251B. Realtek's own PHY driver, as shipped in
their SDK, names this ID RTL8251BE and marks it as an engineering
sample. The mass production RTL8251B reports 0x001cc86a instead.

Rename the define, the Clause 45 match function and the driver to
RTL8251BE, so that the RTL8251B name is free for the production part.
The RTL8126A-integrated PHY reports the same ID and is still matched by
the internal NBASE-T driver.

Apart from the driver name, there is no functional change.

The code and this changelog were drafted with the help of an AI coding
assistant (Claude, claude-opus-5-5).

Suggested-by: Markus Stockhausen <markus.stockhausen@gmx.de>
Signed-off-by: John-Michael Mulesa <jmulesa@gmail.com>
---
 drivers/net/phy/realtek/realtek_main.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index a39ad1838..ece327d3c 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -264,7 +264,7 @@
 #define RTL_8221B				0x001cc840
 #define RTL_8221B_VB_CG				0x001cc849
 #define RTL_8221B_VM_CG				0x001cc84a
-#define RTL_8251B				0x001cc862
+#define RTL_8251BE				0x001cc862
 #define RTL_8261C				0x001cc890
 #define RTL_8261C_CG				0x001cc898
 #define RTL_8261CE_CG				0x001cc899
@@ -2907,7 +2907,7 @@ static int rtl_internal_nbaset_match_phy_device(struct phy_device *phydev,
 	switch (phydev->phy_id) {
 	case RTL_GENERIC_PHYID:
 	case RTL_8221B:
-	case RTL_8251B:
+	case RTL_8251BE:
 	case RTL_8261C:
 	case 0x001cc841:
 		break;
@@ -2918,10 +2918,10 @@ static int rtl_internal_nbaset_match_phy_device(struct phy_device *phydev,
 	return rtlgen_supports_2_5gbps(phydev) && !rtlgen_supports_mmd(phydev);
 }
 
-static int rtl8251b_c45_match_phy_device(struct phy_device *phydev,
-					 const struct phy_driver *phydrv)
+static int rtl8251be_c45_match_phy_device(struct phy_device *phydev,
+					  const struct phy_driver *phydrv)
 {
-	return rtlgen_is_c45_match(phydev, RTL_8251B, true);
+	return rtlgen_is_c45_match(phydev, RTL_8251BE, true);
 }
 
 static int rtlgen_resume(struct phy_device *phydev)
@@ -3399,8 +3399,8 @@ static struct phy_driver realtek_drvs[] = {
 		.led_hw_control_get = rtl822xb_led_hw_control_get,
 		.led_hw_control_set = rtl822xb_led_hw_control_set,
 	}, {
-		.match_phy_device = rtl8251b_c45_match_phy_device,
-		.name		= "RTL8251B 5Gbps PHY",
+		.match_phy_device = rtl8251be_c45_match_phy_device,
+		.name		= "RTL8251BE 5Gbps PHY",
 		.probe		= rtl822x_probe,
 		.get_features	= rtl822x_get_features,
 		.config_aneg	= rtl822x_config_aneg,

-- 
2.56.1


