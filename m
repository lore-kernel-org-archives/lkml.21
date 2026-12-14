Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230566;
	b=JuF8IbSbFTqvd6m951MiG2djUhZNdCEJk2F0L1arvqmkZLtmp+bxlJwghWnEaQEOemYd
	 pSrJwAVlGME/pZhkZH3pETyfX6+TI8hFagkLum4izN86EBZht441dJ5zsDKCKqW4LJs+o
	 LAzy49PBfJZx28+aF2Xvn3UH2xX5t4/erZ7iZHocPD/0ujbvqmRuiqGr9hTkPB2a4CVKt
	 iwujKmlYcaSWK/G+WT5QduYhkb5F9gG2l6xUs2BcHVo/IfPV6SezWnPwPNlQRYDHUYcll
	 PJinDTd4SlE+lHwSydb/sDTdi/mFdL1K7z9F+YUgAqAJ28cZd6jgB3XweE0WJp7vgDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230566;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=eb1tx5gYqvcIBx0CccM4YRc8p6sGihD2Q5PCur+mlyk=;
	b=fzMZ9e/AwZyvnZIM4Rs2ajPk6FfrM0r/J0IXwiYtqlmmNqm/RSCByHEhmhyD6NZvtEUx
	 /f1Wzxo7m2NAyaw2FIGT1uS5QUB8vh0QXpPV4egeYiY8er0HxkjZEmeL+k3kSzc8Z4Hsq
	 ZrjCvgmBMPtvWgagrCfA2HhhOoN9GnWmp8DQSwjCRwj9Gf/JSFqDfFAZbZxp724sMLB2R
	 A1b7J52/b2n6gAO595MRbtY+wN6JmL5bGNjqAKGJNOsN+8bsvhmO+uBgys71i279/DNQS
	 XMQnxX+FxWtxshQLI361yElnIIRQBqGO3lzKsEJ7HOLRtfwr8ANBlM70WZD9hVX43PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=ZWO17+GD;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF65606A33A;
	Mon, 14 Dec 2026 06:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF65606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=ZWO17+GD
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE6fdA832862844, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1797230499;
	bh=eb1tx5gYqvcIBx0CccM4YRc8p6sGihD2Q5PCur+mlyk=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=ZWO17+GDsh+85Zb//j/K1Rwd1WU33/I7GZFT/zVGT2ckz+e32BldM6plucFRFGEs3
	 NdjJOUCKwZQIAwkbCx3wfaw9mpydKiG+I7ym8nLyuWdx9BDAPzKoI9sEvGaIyOT7R5
	 B7odSVhBc/8rqppel8tZpP5bgW0gTozc9eAjNal5E7ooP9tzs6xNT6jv+ANYUuMmUW
	 8wl2qbPSV4r2Qzgto0iBHdIAHdqbmz05iX1Js4vr/xdVszfDn08yXGTBHt1RejHbNY
	 l8EXeKgvCk9bNqk3+mMVLMPxraeuArP0DjOB+LTT52FTLXKqy14g9h1mt2EEAsn7Xd
	 R3a9un+tmku3Q==
Received: from RS-EX-MBS2.realsil.com.cn ([172.29.17.102])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE6fdA832862844
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 14:41:39 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS2.realsil.com.cn (172.29.17.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:41:38 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 14 Dec 2026 14:41:38 +0800
From: javen <javen_xu@realsil.com.cn>
To: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v8 2/4] r8169: hold MDIO bus lock while loading firmware
Date: Mon, 14 Dec 2026 14:41:34 +0800
Message-ID: <20261214064136.617-3-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261214064136.617-1-javen_xu@realsil.com.cn>
References: <20261214064136.617-1-javen_xu@realsil.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain

From: Javen Xu <javen_xu@realsil.com.cn>

rtl_fw_write_firmware() accesses PHY registers directly, bypassing
phylib. Hold MDIO bus lock meanwhile, so other phylib users cannot
interleave their accesses with the firmware sequence.

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>
---
Changes in v3:
 - New patch

Changes in v4:
 - Skip the bus lock on PHY-less RTL8116af
 - Restore tp->ocp_base before releasing the bus lock

Changes in v5:
 - no changes

Changes in v6:
 - no changes
 
Changes in v7:
 - no changes
 
Changes in v8:
 - no changes
---
 drivers/net/ethernet/realtek/r8169_main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index f151ab681393..b9068957ffa4 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -2686,9 +2686,14 @@ void r8169_apply_firmware(struct rtl8169_private *tp)
 
 	/* TODO: release firmware if rtl_fw_write_firmware signals failure. */
 	if (tp->rtl_fw) {
+		/* Keep phylib users (hwmon) off the bus meanwhile. */
+		if (tp->phydev)
+			phy_lock_mdio_bus(tp->phydev);
 		rtl_fw_write_firmware(tp, tp->rtl_fw);
 		/* At least one firmware doesn't reset tp->ocp_base. */
 		tp->ocp_base = OCP_STD_PHY_BASE;
+		if (tp->phydev)
+			phy_unlock_mdio_bus(tp->phydev);
 
 		/* PHY soft reset may still be in progress */
 		if (tp->phydev)
-- 
2.43.0

