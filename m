Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721898;
	b=ax0p7KVFvS3aTIyAxye0FOgcUfB8RQDxT1XIRe1nDFoqglf0CmJX6bAC7SKjtXn8k9m0
	 +rr8G3/FF4f+xO8QigxFGHflRxuBMaTDRoRXCncc4HdluQdjZJjTQTatTrONClRfVzWZ3
	 T3JHHuB1siBNW5/7DaJSM4WNKOklgrJgH02MVFj2GqKMc8S8g0zEHvueaiFTPvpr4LckJ
	 80OlltPyiOIvs43J6yqmDDf+FZGHDDjKHG7RVji4i9svRnADkWP5JMRoLbUb9BfnLPuEI
	 XTpkVcAOmxQvcRNGhMLmtvvnBKfrCe2ORhqOITO0K0UIO6swMxC4+j0Md7C+Pn/SLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721898;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=mUsQGRA3en8HqW9jb4RfvNaTgHPbyc5stLaMl+mhj/4=;
	b=dPqIVTgKLZrGV6L//1oaR3N/DzsbZ9SAj6wuHQ7ulDbkPyk0oPLJNSG5K/h73+jX3OvL
	 VtSmWtmERg9vapSFKhFT6F/9TDoqG65vzLs3uobwqGHbdhiuwyS33h0mkEy1KCpO1IE0F
	 AE+5Oax+48LIlf7HAWzX3q+eOOw61PpMVhYxRPSNypApF8KnLl9VecG4jK2Ure6hkzCgm
	 OioFB8bI29vrTuwZRHA48xbBaNQLwyNYSWyAX65ZAEXwgoK9aW4nODtW1OIRUKfSWmfPa
	 LNndqI+g265p5tpEOFu5CmGumQXzX7S7X4d0ftKQZGFewIj09RwzBXemDY53hcUiLtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=YcSueZO6;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6D1606A31D;
	Tue,  8 Dec 2026 09:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E6D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=YcSueZO6
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B89NiBxA1724684, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796721825;
	bh=mUsQGRA3en8HqW9jb4RfvNaTgHPbyc5stLaMl+mhj/4=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=YcSueZO6DkBsEIfFV8LiAgf/Ds6F7yigMGrWCOJ16cC5QErE7RpF/IP7iwrdm00Cs
	 gH996wR0HvIrS5K++11Tecry2XYZkbHs2C0+Tw4lp5JdqxDKHnst6DKjDtZi4lvRJr
	 9iwpmHGcFLBHILrMEk4apcBXHPka82Rgf5u45vr9LFRlPZG0Ros6TXK97XF2tPZOwz
	 chOG+SZ3FlC0q7sWKTAdvNVGyPUkxkH6ib23Jwv8N6xv/vBnV6LUhf2LhuwDwNGBf4
	 lOk5N2AgF1DQBorIKMWf8YKo7cPJBwrOvJGtMHBLd4/Iln1SqtnATz1M3B0aBBZDsD
	 DyA/WEKRiDnVw==
Received: from RS-EX-MBS3.realsil.com.cn ([172.29.17.103])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B89NiBxA1724684
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 17:23:44 +0800
Received: from RS-EX-MBS2.realsil.com.cn (172.29.17.102) by
 RS-EX-MBS3.realsil.com.cn (172.29.17.103) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 17:23:44 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS2.realsil.com.cn
 (172.29.17.102) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 8 Dec 2026 17:23:44 +0800
From: javen <javen_xu@realsil.com.cn>
To: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v7 0/4] net: phy: realtek: add PTP support for RTL8127a
Date: Tue, 8 Dec 2026 17:23:38 +0800
Message-ID: <20261208092343.778-1-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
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

From: Javen <javen_xu@realsil.com.cn>

The PTP block of the RTL8127A resides in its internal PHY (RTL8261C).
Therefore, this series adds PTP support to the Realtek PHY driver
instead of the r8169 MAC driver.

Javen (1):
  net: ethtool: tsconfig: allow selecting a provider

Javen Xu (3):
  r8169: hold MDIO bus lock while loading firmware
  net: phy: realtek: add PTP clock support for RTL8127a
  net: phy: realtek: add hardware timestamping for RTL8127a

 drivers/net/ethernet/realtek/r8169_main.c |   5 +
 drivers/net/phy/realtek/Kconfig           |  14 +
 drivers/net/phy/realtek/Makefile          |   1 +
 drivers/net/phy/realtek/realtek.h         |  14 +
 drivers/net/phy/realtek/realtek_main.c    |  23 +-
 drivers/net/phy/realtek/realtek_ptp.c     | 849 ++++++++++++++++++++++
 net/ethtool/tsconfig.c                    |  17 +-
 7 files changed, 916 insertions(+), 7 deletions(-)
 create mode 100644 drivers/net/phy/realtek/realtek_ptp.c

-- 
2.43.0

