Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118370;
	b=BMEISyNhUGf3kWeR9rqVvCnE3ED7GCNwG4B+Nu5TfMu15gQH4Pb11ppCJ9fEhG9qYwYY
	 jpAEDwGZvgcneUtAwpyI060xaEjx2U3J7x1sZTvMOAtSEv3ll1mDIZTzFUkcriWCK7nx4
	 K+OyZfxSKa4gEKfqD9hE9VhfHXzzVPDUY+FXbVK2QGoVRDYAYEwnrq2sN1a38juTwbR6I
	 mfB69ewYNltnPN4nIYiGbtvDH1ptsScxeHrgTpQulJ0OM4Yq6SdXkZbpR7IJRH8jycXHA
	 8TV7Aww6kl4e8sD4NiWSrTddLzxf96B2GaLnNGexfa0qJf+JQKOAWk/iaG5wKAbHMqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118370;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=9qjUV5sVIX1alKcjpT/f9x346CDLb3gcHl4jOAD38Ec=;
	b=BsezqiQWtZkzUTdSGAWOuBvcr5xac0Z6iqM/NOMF+TZepqrTd9UGg6qus7nZgn61cohm
	 t4IPN2uN5WHomTyxXxAv6I2vd98wdLRSL9l0vuz4ITAqlvQph1L83CwJI5UapKQZyk/Jj
	 2puRxz6DBedmURtfaqwj9JBzCXk5sXNbq9Qf2EVLAkQ3in3a/FyegS5j0eKVmCPnVwx7k
	 h3DtvqfXmXRrBLufpZ1tu1zsqHGibeYW2yrIz7wau5PXhGACTn5He8V3RmrzZY85F06kk
	 w6vARejRArECpoxWAkn1GtMJGpMMH69Bex/kLrNaxXy2YCExc0HcEvGMoXDIsOSmULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=t+I3TD4D;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C266606A33D;
	Tue,  1 Dec 2026 09:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C266606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=t+I3TD4D
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B19ivpfF4146949, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796118299;
	bh=9qjUV5sVIX1alKcjpT/f9x346CDLb3gcHl4jOAD38Ec=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=t+I3TD4DJ0gE0E9UFTNU32ZHKwP78pRpBAYv+kZcIFaph8HYuaoYfdOvYATGu6OA6
	 dkQpHs4GdiVxqrSgF1jaP8WcccHH079jvGXkN0AiYLtY35zzba1V7KHN7DDb2a/GVU
	 CDx8e0K2OhWt7Nh9fVcbyphf4u1j1U/qvGjMK9kf50kFdmfAF9pbtGNcoP3muSMtOa
	 ZAJtoOMFtc1J8FeVJWXFSkUA4+DdoJiDrTg03KxMpoR8/twj6GQQ78pzE2dNfSajgw
	 lvYxls7nwT54hKlZo4LFG0PcP0lMFl4pFTQQBL+9WGGSCA8u+daDVSQLmfb5wCBN9f
	 wFaCF79JycZIA==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B19ivpfF4146949
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 17:44:58 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS1.realsil.com.cn (172.29.17.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:44:57 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 17:44:57 +0800
From: javen <javen_xu@realsil.com.cn>
To: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v5 0/4] net: phy: realtek: add PTP support for RTL8127a
Date: Tue, 1 Dec 2026 17:44:50 +0800
Message-ID: <20261201094454.1150-1-javen_xu@realsil.com.cn>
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
 drivers/net/phy/realtek/Kconfig           |  13 +
 drivers/net/phy/realtek/Makefile          |   1 +
 drivers/net/phy/realtek/realtek.h         |  19 +
 drivers/net/phy/realtek/realtek_main.c    |  24 +-
 drivers/net/phy/realtek/realtek_ptp.c     | 807 ++++++++++++++++++++++
 net/ethtool/tsconfig.c                    |  17 +-
 7 files changed, 879 insertions(+), 7 deletions(-)
 create mode 100644 drivers/net/phy/realtek/realtek_ptp.c

-- 
2.43.0

