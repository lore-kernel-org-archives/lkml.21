Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225757;
	b=Rwim+iDPElpkKnmAjnk5KVhZMjN6WPj2knCiY1UaTMwvELaHqr2SoHNBnb/CTidrObYc
	 rQTUKDHWRL2Q+1G6Rq/UrvVlvAVehZ/CT0t6l0UEtiljp/3j6laEyCVhyllGPPA5HnIP0
	 8qTXwl2kwJKx4+0Jmc8XnTv1+BkZdO0SsCGN8vIsHpHozsGfsAug+opGG8/wrps6RxzeB
	 CG6RYn5FmXSA8yJ3Pac/9Wv1DGT96HlRTovBG3u/P/3sNQU7uxhCCdK5a2VjTphXmH3oI
	 TdjNgHks2q5gfXAmMEGmagckt+ziCb+5h2OueupGSKMJXyNJRVWuRe9y0sJs+eurrZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C8f/nIh52+IsD+N8P5E3J8PQd5w7DKsMlEo3wlf3TW4=;
	b=Xzr/jeMy0cOq1EG1LHprHqZds4a8/K0eJ/w3D88WkHSsbutPixijtLaJ5JazOLlZ86+4
	 Mkudxhc61Gxe/84QZOtzCRq7xluZMNHvU8I+lutsih6DmfN41mA0zZXEnEYqcDgWat/WE
	 1IeK701Bes4wb76FSY5Q6wURR2sh0gXne5ya/by0g+vhXyRNeTVRit1NjKTUMDUrIPp4B
	 ude5umUqjwRr7TV4tKOgW/oU2XXCcaw6ofhxT2Lv1YknALR2oa7KNwzZ3iXJOhnuDTOnV
	 2cNwioY5f42o5wnorS5xG5g1vutLi67/AmU0Iup6UZX5l3i9DDAk1xztQVWvhTteIFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7u+egPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18D1606A31A;
	Wed,  2 Dec 2026 15:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7u+egPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ACA01F00897;
	Wed,  2 Dec 2026 15:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225757;
	bh=C8f/nIh52+IsD+N8P5E3J8PQd5w7DKsMlEo3wlf3TW4=;
	h=From:To:Cc:Subject:Date;
	b=E7u+egPCqVkCb2PdBPTmGmCKpzdc8faS8ihsOLrlILfj1lzMr4hnc+tGkT9xqqrw9
	 tpLFP1LevE/e5FTyiHwgAgAxix49bh2EQx9u+m7MjBA4fWQsQmiC3kV7uQ35573NF0
	 20R5G5spQEP2UQbRyEPFOP+iJZ7wc8Kz6nAIOpdMSCuzOhx5pAqLbT9CMgtWyosOdg
	 yyKkA/Vs4CSg+V6trqqaVxDGyjB/S8un22GfgAhj9wylNln2qiezoARbCScJ4LHcpF
	 AJLcfU0Go7i2/3K/5CvOffE+iJnvSOp2CJgmvwMqM4PO37WxptfqpQjaRqLRUWV8AZ
	 vxKcE0kp/z7lg==
From: Jisheng Zhang <jszhang@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v4 0/2] net: stmmac: add SL2610 ethernet support
Date: Wed,  2 Dec 2026 23:15:29 +0800
Message-ID: <20261202151531.28480-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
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

This series add Synaptics SL2610 ethernet support.
 
since v3:
  - use test_and_set_bit() etc. instead of link list + mutex for mdio owner

since v2:
  - remove sl2610 clk IDs, reset IDs dependency from dt-binding's example
  - add mdio owner validation per Andrew suggestion

since v1:
  - switch to one MDIO bus solution instead of MDIO demultiplexer
  - remove patches to add eth nodes to dtsi and enable eth for rdk. They
    will be sent separately
  - add constraints for interrupts, clocks, resets and so on
  - update dt-bindings example
  - use .set_phy_intf_sel()
  - use PHY_INTF_SEL_RGMII and PHY_INTF_SEL_RMII

A consolidated MAINTAINERS update will follow once the subsystem series
have merged, avoiding overlapping changes to the Synaptics entry.


Jisheng Zhang (2):
  dt-bindings: net: Add Synaptics SL2610 DWMAC
  net: stmmac: Add glue layer for Synaptics SL2610 SoC

 .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
 .../bindings/net/syna,sl2610-dwmac.yaml       | 124 +++++++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 167 ++++++++++++++++++
 5 files changed, 304 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

-- 
2.55.0

