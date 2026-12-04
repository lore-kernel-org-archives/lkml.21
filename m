Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350377;
	b=KIgbTgL2bCiGz0rKtkmzCfQ5hSfjLCUx9niU1e8kpdBxwOZ7kdxvvh/xVNtGn4/rsaVm
	 Pdw7bU++5mxl1BuOq/qClk7irHDGIj0f41z9Ta2WGM7YP1CpDTHKWpFG2orQ/frCNiTdQ
	 Wcrve4ZkpxQDFJ5NXXuChmYGK2jsRHtXnJSQY0hb9pBoJ0llneunTBpIj1sDBffrKh5CJ
	 W8asb9sqx7MgQXJxWBBmUetS7I0VYjMBF+CO+7+rA2N2MKZRLRynmN6IDxniuRk7+MCfg
	 1gv/kqa+fQDYUsjGV4rUYWgMWlDaev3/TNhNxuOJFyxgVp/otlrVVIOZISXoCt+a6MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350377;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=81WX47MIlP9MULV1eW3Zg7uLbg7IaKGmk/3DpgfUlbs=;
	b=Y8D1AhBtuTQlXU5A6aX/xwR1lOhIEKgTNCera4FfpvfWBppf6RCnAlFUNQe19clihdGr
	 eVRhcxzpg0bBDzZwBohTPZc8XARkma1PSzpD47PLK+XPY5n6VMIGsg5YoHTf9j5MQGz88
	 L0gGMUPae9Sk57cUGjQ1FT4YqtZufnxvGBDvpNf7/MZjy50apkdzO53D5i7fT9ljMCHcR
	 STHUMdY24GrWGVBtVqyFN4doxLNBx1tNKyeOtERmGVJS59g9KXPCWyFqHu9BrwjQW8K6/
	 jWrAZ0v3XpWee98vOWiH+Q+uWk8zu4bZJ0ReFJK7171Dj1XVpzaYfLFwhQRaGe25GAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=ihufX0nj;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74478606A339;
	Fri,  4 Dec 2026 02:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74478606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=ihufX0nj
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B42BJNC02474063, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796350279;
	bh=81WX47MIlP9MULV1eW3Zg7uLbg7IaKGmk/3DpgfUlbs=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=ihufX0njxt5veWt4Z9ngqdjPbsyP0TWC6n0AHg2ekItGJ6gVUd/QBsF+aozjGe43H
	 GL/5i8+p/rO5lVC5MvGkAKYHvB4Eh8Rp8R8Bc62DExeeHrFXK3pZVjDSEZ692wO+fx
	 NCmcjyEOf5GjF9ihfAO7LuOdyrI/0NQ40o+QC/2OuFFnjSHAUt0SqZEgQ4o30ZWXEa
	 xzPJir69WSjS93zDl5dbFKYSiFsjfKK7JDZWCYmVypdakpHNaD8PoZuueC0K30Nq7p
	 yQiWDrmBmkFeXCTrHBYo9iEQh0R1ynoEjeakcQHNkZao/7OB3bk8jympHtMuFfovAZ
	 nZaJyIJzZwE2A==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B42BJNC02474063
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 10:11:19 +0800
Received: from RS-EX-MBS2.realsil.com.cn (172.29.17.102) by
 RS-EX-MBS1.realsil.com.cn (172.29.17.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 10:11:18 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS2.realsil.com.cn
 (172.29.17.102) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 10:11:18 +0800
From: javen <javen_xu@realsil.com.cn>
To: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v6 2/4] r8169: hold MDIO bus lock while loading firmware
Date: Fri, 4 Dec 2026 10:11:14 +0800
Message-ID: <20261204021116.66-3-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261204021116.66-1-javen_xu@realsil.com.cn>
References: <20261204021116.66-1-javen_xu@realsil.com.cn>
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

