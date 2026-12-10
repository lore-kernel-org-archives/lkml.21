Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864491;
	b=HVY2YX4rA4tXkx1ix88UzokjawzUiiknzi+acqqLYQ+OjM80RwHFHftjmXNwGVAX2cb4
	 P3oFgMeZjY7DgsufW1TyG06Z0JITySSHD/PxoND2ZyHxrXhXF+KeJCSasbw56AmYhg2rB
	 ZFBTc3T48jLbq+ERg8Hoqby61GZdh8Y6kRX0b84Dv6RofiN8oqdNs/VB8H7CmPfeAC8dn
	 GdHJCmIDxT51DWDqwbl1gd+FijdxBGyBR/elCyKI4LJ1Ih4Xioy6FfyjkmGwv6mmZnZXW
	 X04WKnfIIwQHNtusEzIsBdqc++l/+vkZ1yoXQ3dHyr50Eh5Ehx1BBzz0+tx2M5q6esQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ums3pyKYZ571iEGb5svROEIu0PDbxOJ5AW8coqqTK5o=;
	b=bGpZKv08QIq77XPSHYrzL/aJ8f9NkyoM0q8sbxZZQdNv0tsU7hU3i03zYGrWrAc0c9DY
	 i/8K5c8HMmB/jsHbGzb8G5WZff83sAfUeoGEtRWwGnWV4tPR184ALVMIKzgF8VHpqwzxI
	 +bISbptdUw++pOHuficgygMIaEqY3LVRjgo2LKrkThXaO7VINg0uO4OcRyPdh1DQywcw0
	 Vkh3TNndpbTnIfHouy6blAYvWrNOetH3TJvlCI+psqt2dwC0UpD68YyXYdy2OkHUh3YYX
	 jgvhSXOMAQ7BJl2z0oYFfqgCS5Cbu64Rm1/JkHeenFAj2I3By8/UsI9dhCh7DbFT4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhrBTtcv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA4F606A31A;
	Thu, 10 Dec 2026 01:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhrBTtcv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929071F00936;
	Thu, 10 Dec 2026 01:01:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864491;
	bh=ums3pyKYZ571iEGb5svROEIu0PDbxOJ5AW8coqqTK5o=;
	h=From:To:Cc:Subject:Date;
	b=fhrBTtcvIr0+7vN1KFxYW1xUuK8OXv9M2d66EdVDl4RATlQz6AzbTfYyCLb8mTcIS
	 53vkKFhXPXBM0vzN20aahP9oHtJaLQPfxUNzmm578+tma6Id6HPpwCj3KLaNyZk7py
	 sGfq1F0YW2OZG1Q4ylORqOkd+PDqNizzdbbK8COY5iAxujom7a9dPqpJjXlOK48fzf
	 +OkIrfL1mNcUIYDjkhXi+oeGKzxCj7y7kWMlCqwxxr7y2ixmPair0MN9NghRJejvK1
	 053LhblcMyVQRolhoCKe/n7oVNeetv3qRmU6vsOmtZjZNvhZZNhVn7wGJ1lAwuyym/
	 vwPNM/MUlldUg==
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
	linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: [PATCH net-next v6 0/2] net: stmmac: add SL2610 ethernet support
Date: Thu, 10 Dec 2026 08:41:03 +0800
Message-ID: <20261210004105.7311-1-jszhang@kernel.org>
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

A consolidated MAINTAINERS update will follow once the subsystem series
have merged, avoiding overlapping changes to the Synaptics entry.

since v5:
  - fix the latest sashiko issues:
    Disabled legacy MDIO auto-probing without an enabled mdio child.

    Made ownership and routing checks use plat->mdio_bus_data,
    matching stmmac registration.

    Moved offset validation into probe for both MACs.

    Updated Kconfig and binding descriptions.

  - collect Reviewed-by tags

since v4:
  - fix sashiko issues
  - address Rob's review comments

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
 .../bindings/net/syna,sl2610-dwmac.yaml       | 128 +++++++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  14 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 169 ++++++++++++++++++
 5 files changed, 313 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

-- 
2.55.0

