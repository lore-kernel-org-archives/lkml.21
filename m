Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721898;
	b=0GrNzNlzPRVhpHjhdgoIBkK4HiDcgdCrGaOBTWHMMt62tpn98/EnXMbNXJxTuG/pEvTv
	 n5GzATTX6Nl/SG2d/RLMVpukjTUoXDgU6iEejibXtTZrC5yp9Ls3orDVOfzrJKOIyYz5I
	 pm3ARajH86pwtHfToh/05qq9avi7YG+JTDj7zbYO6W78Ec6Kf3503f8zYX2uCyajwTn43
	 XTnq5z7ZgNp/9g5T3fmvHPmN3e3h59src8evCUt5utkBfoCS+JjhvmSGAgN0ZxnMZSusC
	 LGOx988F1qWaCe6nS6N/EKy78uYrLCNZiqLkiKZY60arzkRFrbyAm2OEWuHNd+NHqjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721898;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=slQHVHfS5Lo9WP+v2JEsj5AWgOHpGnPQ6ZmgoBZmwq8=;
	b=GolFKHPxeDX2EVr574ygfn/FCxgOlcRrEeG6n+C8a4PYH26V+mAMjTvWmnDW4EUJhWX1
	 o+v5Aef88JtDAK7TzuigpSND3/Irt6TdIMxD4oe0h4L02HVTBW5XAQpKypw48e/tmF23n
	 FpoSrAcr+SPSzz+2aaDrmIde/3Q/blw+FKB7JhmJFLegaNc0Bs71kH8bHiVSlvWDrDoMM
	 Xs8IUd+jM1GPEajoyWOYETjvCNBl2l23uViEhbrFAwT54b3WK5ZO0Qg5sSg+s5EL4RWtN
	 3TwMf3g59kGC/V4WmBAWS8fjqTBA1Liaym5s+Xil/ICGFe8Y30JjNQtmZdRfJnI14ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=wdtOwFf1;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E791606A333;
	Tue,  8 Dec 2026 09:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E791606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=wdtOwFf1
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B89NjByA1724684, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796721825;
	bh=slQHVHfS5Lo9WP+v2JEsj5AWgOHpGnPQ6ZmgoBZmwq8=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=wdtOwFf1uVGCKkIyds9tottrsejUiaIXX1ZUQEiOkWvMHwoDap27JKFKWbgKmqq3y
	 mivuETYOLqJ2nnp8FQ/bfZSIrjBqIzmFjZnOGaJAIpK1Un2V3IN10882LKKZyp9N32
	 Vqgw0fBV7OLkJ6HMZCbTibixaPdfe/TnDXl7TrlMP/1+Y6qo1uHkjQs55lR5MnsBUX
	 gI+tKEqUllRcaxjhkWZD0nO0A27+HveBx0FwjCf/VrolULIzeNvFzmExi3fFQnlda7
	 ifUGC+c1FzDk8vjg+gox1cRFP/epXgIZamaiGpA7o7Zv7bh1VA6cVH0w35EzRfQeL+
	 frhxcU2b/ao2g==
Received: from RS-EX-MBS3.realsil.com.cn ([172.29.17.103])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B89NjByA1724684
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 17:23:45 +0800
Received: from RS-EX-MBS2.realsil.com.cn (172.29.17.102) by
 RS-EX-MBS3.realsil.com.cn (172.29.17.103) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 17:23:45 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS2.realsil.com.cn
 (172.29.17.102) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 8 Dec 2026 17:23:45 +0800
From: javen <javen_xu@realsil.com.cn>
To: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v7 2/4] r8169: hold MDIO bus lock while loading firmware
Date: Tue, 8 Dec 2026 17:23:40 +0800
Message-ID: <20261208092343.778-3-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261208092343.778-1-javen_xu@realsil.com.cn>
References: <20261208092343.778-1-javen_xu@realsil.com.cn>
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

