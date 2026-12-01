Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118370;
	b=u0toPFYHvC9Q3cTKTWxLqwA5hmwpW54i/ZeidjQlBEJXFu634khAS/iI3hp8BjYbVFtf
	 EyRVv+SK0ZQlVXU1sCrlcDr/TzSJEaMaaYAbAGVXnx9BIZxMq1aMZjIdqr+soxaag1iJ5
	 cjWo2xTFxpr0Rby3Nire4A4DFJpximsILY4/RV7xvJONl4Cu01KqGn/I/SE++P2njsuao
	 lZgKaMsXf5aAgCbRDOPvS4qEiDxXWltSLq2YoUM4lyZGYu4OufeK+FTUocbIqqYbdJ/BB
	 AUHwc8cD82dx6/yqoxmu2+PW0HTmPwHYVQV8XvwEORQFKQz+YomcMhswzBxTIjTJ/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118370;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=vnkxWYdP0Vr/1QqNac9Z1IImsiIwcerPowWFGb9FhDo=;
	b=2iMMYT50uju4WiOukQ7+OuR6flLPceQwJnpLrGe7hDuDNyvQLr1jOZR4h1bRDu4pFpEg
	 Vghwb8f7as62cUMM8IbaAxbtItQNd+AJfXh0R1jIULSJn3rxVU+M1lJ9GHYCI6aQOIqkQ
	 MTcrwWY+yO/UI1soQlWzt/7fKeNVUv/e898M6Y8Lt9xjAAoCfrbQepQWD8Xzriw4/Czja
	 R+YNRzyb+0038XeZbVMW1mTwOGkVRrMZYsvrfYC+WgBjgM4HVFp5PtVni5mXAaDJTCsTm
	 cUQtF04OOYtJrq2HlxxuBEJYE0sIdICspvzWdg72G+yrBvvYZks8SwLJ8ishG5tReNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=Sh0K2Vfs;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C209606A33B;
	Tue,  1 Dec 2026 09:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C209606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=Sh0K2Vfs
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B19ixpgF4146949, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796118300;
	bh=vnkxWYdP0Vr/1QqNac9Z1IImsiIwcerPowWFGb9FhDo=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=Sh0K2VfsA4yd/WKcCQGfMs3EiO36S196OZdDnUFDzgNCD+PYTrieQjd4P5rT8D0Ty
	 /JIlBA358wyN1CwoiJs4IAZN5cNoBy1oC3PuepuqlWU8WkaF9iY57NaTI6q4+1nCYV
	 l/8ZOlBBsvJQIVpLJVi5wcUKmO2hmb55MVbce771JrQ5j1zVtzd8XwdaI5yXkN6TaA
	 Fhj/zU5jDe7kh+p75m7yh26Nh1cOExfz6IQygBEGEjmzeiP4zLLSQFr2BLg0CeoTvk
	 61PcCDf3bn2Y3qzadexZqjbIMzBFI/R//CAO9pcUj/zlNfGDkT3EjclE/o2+NCI9EA
	 G+c+MUdLXBBEA==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B19ixpgF4146949
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 17:44:59 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS1.realsil.com.cn (172.29.17.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:44:58 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 17:44:58 +0800
From: javen <javen_xu@realsil.com.cn>
To: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v5 2/4] r8169: hold MDIO bus lock while loading firmware
Date: Tue, 1 Dec 2026 17:44:52 +0800
Message-ID: <20261201094454.1150-3-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261201094454.1150-1-javen_xu@realsil.com.cn>
References: <20261201094454.1150-1-javen_xu@realsil.com.cn>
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

Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>
---
Changes in v3:
 - New patch

Changes in v4:
 - Skip the bus lock on PHY-less RTL8116af
 - Restore tp->ocp_base before releasing the bus lock

Changes in v5:
 - no changes
---
 drivers/net/ethernet/realtek/r8169_main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index f151ab681393..b289ff6c3064 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -2686,9 +2686,14 @@ void r8169_apply_firmware(struct rtl8169_private *tp)
 
 	/* TODO: release firmware if rtl_fw_write_firmware signals failure. */
 	if (tp->rtl_fw) {
+		/* Keep phylib users (hwmon, PTP) off the bus meanwhile. */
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

