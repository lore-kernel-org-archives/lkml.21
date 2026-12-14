Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230565;
	b=fKrF6itiePALRMrwy7d7TJmvuwIvpAOE2jKVFMTxMZUf1Ahxr2+wmYHbGjNcfieFGSS7
	 or6/hRzRWBYZE93MgiumV9zyGgygqWm9e7xj7eZulniYO3emXFZQUCmOt0iL34X0h5vwO
	 QsihfMWbc+VzA48fKnSxs8fJUKEhm3t8VdUMj0ZzNAP5PGlzoUvVPL0SHKxx9aivDXpge
	 mItv1VpJz8+/CPzOWsbtDMDrx9cfEeLYhfYDHOL+Qy9cYNJdRJlwQC8uAXO/c1dJkVzO2
	 jBZoFD/URaNTevwcTwORNtemIDxJsGj0UZC6nGKCrFIT35Zrnm+OlKOrlM7iUsEi6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230565;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=g4yIasGPG86EeRRFCdawTuFUp8nzeqqVr/MH6pzxLqM=;
	b=5WbX/4a31GVtRwDcn4dkeAwp59qnNuz8oUmkAqpu0XBk9eqU4dEwzfs7LqGFjM6q20AU
	 pzYLFYx5W7F2w1NM3B+pYTnOiTvutz0HA2XafU6KwKBWrb3OAgCATnWw3mEoRbJHFSiQN
	 9QAATbeqrJ6sqHCMRJk8YsgHt1BN9L5WLDFR8nAZv8F8RG4Ah7qAOb3HcpD7Ql3xz8/W2
	 vKMjiZvsgMHgV3HFmrXM1FCKbYZZsO4ExANRncuTxJjxAas1/bAu/Lz+Te8/iNpw6sOO2
	 XKeqlWBjshIbtJc4/GqZGukZl/cbug12kmU2Kn3g+eVsxiEMtBFNkjS6Ckqh1QdWvgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=kyJT9gYv;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882F3606A336;
	Mon, 14 Dec 2026 06:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882F3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=kyJT9gYv
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE6fcS032862843, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1797230498;
	bh=g4yIasGPG86EeRRFCdawTuFUp8nzeqqVr/MH6pzxLqM=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=kyJT9gYvbfWi77d/dPPiD6oxyRQOrVIp7+LhY367AfiyFBd1Gk3dldV2+msdv1rjl
	 RSzS4AHZJ+PcUUONtwFxEDVnDMqxDpU/tEovp3wBIIqnxmDv88QRk1Bs6ojcW0kBBs
	 yVFnwqp/sS+VPRCtNX+w5eZR+exA5eKr9WQH6L4sb5dHeYUqieTVXVZQAgUZT3F7j/
	 ix36Y/DDGuM6U1aox9FXU3K9GW1TLk23nM3IxWL9rgE3AjiHVQqv/lGTFJ6//N7BPo
	 FNpUiW6v6lKOwkHiK1CPOngamAJJpBEE+I+LcNrwYYLXmm1+0zfqQeiF7Lz8ULiqk1
	 5tW9xlmdIZtjw==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE6fcS032862843
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 14:41:38 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS1.realsil.com.cn (172.29.17.101) with Microsoft SMTP Server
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
	<daniel@makrotopia.org>, <vladimir.oltean@nxp.com>, Javen
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v8 0/4] net: phy: realtek: add PTP support for RTL8127a
Date: Mon, 14 Dec 2026 14:41:32 +0800
Message-ID: <20261214064136.617-1-javen_xu@realsil.com.cn>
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
 drivers/net/phy/realtek/realtek_ptp.c     | 875 ++++++++++++++++++++++
 net/ethtool/tsconfig.c                    |  17 +-
 7 files changed, 942 insertions(+), 7 deletions(-)
 create mode 100644 drivers/net/phy/realtek/realtek_ptp.c

-- 
2.43.0

