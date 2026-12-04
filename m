Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350377;
	b=y7nlruNEHVt+oEYu8gJfK2tjSNxrPyBYxKktZw+wocR6paarWjBP6dP34vKAUtGVxHOr
	 DdYJbYBAiJdnqobY41bk+j8qkbF7d9hLbfOuQa2JWBKh2NBrkJnaujkkYGEl7G0WTIyqm
	 B1oVoz1iJgm1Fihe1zZKAENpE5fU9Q7Vj4eKVr2nQj+W6l4dJe4cJkGT01X8mpZDJghap
	 92vRdlz12TjEzEfm7J9bA6P9M9BAUcW36ETU9BLVt70MDP4fBxq6GWq6LFzJbbPUSuAKz
	 NDgQElXcUUr248HlutNfdIcvy8wQugWED5VpDfQtUccxb6gbShw8YJGH+CJYeaf5J9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350377;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=QNKr3HChoxfRy1VV9E2QST9GvzoVMvQZoh4lAoMjpHw=;
	b=INyCZA4Hypc11m34rS1uAqfVaGxNNz4XVtf4mi5yxBDEOzxgPpaL0oUkXbij5undh/Wt
	 siDTuuNcfNaw/As0/JpoFONhiT3lUWTDDMx2alFXsXMSI+8eI0U7Z64BWhgPrRiEYQCEH
	 ttgabaiCztn7oqakxyEdTHiHZATivaRNObpj3CgrbV8q1A/g3gQ19FKwnEdpMOeMK3qWA
	 a0zoDuVBJWJ238Wigm4c5pszM+OnpHYPyaKkTIUZGLj+EYVD89Xa1lCJKyCV8Whb11FJG
	 A7ejFcc0v6GAnoMGzktQgYRjjSK7X5otcRvJ1UmmifuAno1JL0Gcjer4UI7jSKGVqMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=GMIJH9Pi;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744FD606A33A;
	Fri,  4 Dec 2026 02:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744FD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=GMIJH9Pi
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B42BINC02474063, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796350278;
	bh=QNKr3HChoxfRy1VV9E2QST9GvzoVMvQZoh4lAoMjpHw=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=GMIJH9PiqU5CzpKrs2XfvRbjGXK148obYj84658XkIUTgjaXWXgzqv8p8hzQP/liE
	 49C5DMks3OieNQ6BemPnHIMkpVoeNwiSn0l7t+1vyExcarnhJfUfsPnRHujdahHWOr
	 m/xliN0Jknt/9LMuQczAptGK4dX8J/htsvzJ4+A5J94tzu+6xK2lOKOLymy0lt0PaT
	 tyxVgh8sRCuAp44wTVUHXNccL35q/C9hu7XVnvDDm3dYrWvQRVF5MS7jjLBR36Hjx9
	 3Sbp+oNhI4PcYOURyKUMjK3S0Zqfxw5GpBphnl6v/MrUZCklf0Y4U9dOgUbnCy7utz
	 F6V119z6m06Og==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B42BINC02474063
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 10:11:18 +0800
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
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v6 0/4] net: phy: realtek: add PTP support for RTL8127a
Date: Fri, 4 Dec 2026 10:11:12 +0800
Message-ID: <20261204021116.66-1-javen_xu@realsil.com.cn>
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
 drivers/net/phy/realtek/realtek.h         |  14 +
 drivers/net/phy/realtek/realtek_main.c    |  23 +-
 drivers/net/phy/realtek/realtek_ptp.c     | 836 ++++++++++++++++++++++
 net/ethtool/tsconfig.c                    |  17 +-
 7 files changed, 902 insertions(+), 7 deletions(-)
 create mode 100644 drivers/net/phy/realtek/realtek_ptp.c

-- 
2.43.0

