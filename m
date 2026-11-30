Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059023;
	b=RicUxydYP5SRSBc3g9aYm0LlTQWhKt/gzDci0mKQVl8O4/wCXfV+VPvCAGAxK/CAqrmJ
	 n3o0dKG6zrIsy4I5hK6hdf1MQAAPgcIz/qkM/WSFfpp9VN8Z8tyqnTO9dk/bcG/XVa4SN
	 284ZBnQ50Ut1UeaMErheEHRrOM6P0nxTx8D+GF4dTvBD+xWVipt2/ifImzsk+Uy+XI9uW
	 lXMhdhMlu8m9JXXGBXCdbKHLXQK5tGEEI0NFn0GP332qymrGWyYJr+zZuMfWIH3F9tl7/
	 gJrSDGkelU9KdfenSXzRI9Gi4kWi8nTmir5wJ4YhxA3p8P0j8cIt7yMDVhp45dbSBUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IdiKyj/iQUYlf3a+nF3Gr8bU2lIcHolwWMgTwBYjx9E=;
	b=HUX19l+6hUG/zyeWk9ADPnpWFHclrgzFdtIa639zYeCLiNRwoR84p4kXlTEs6bRmSH1+
	 EN5yLcCJcjGjktkwtnBRlJJ6TID72vJ0/a8V+9gk+HK/hpcnFofILo5KcvO+BLaBVG+xu
	 R5DiZNp3ZPFFzfKSy4pKzGdxl/pdUlpGIKg3on9EPmu9ObskKd+nWVVJjhaHu6upday1F
	 uen6VsTs5WiyzSxd1xP3hH7bGCUo8CP0dH7boLzgpaV6eAPYYJn4aLzJbTt6D1rG1g5Dh
	 o9sn/y1uUnOJfIcxQlmfNHwNUOrno0wuKKCYt5Ue0bytgFZxN6ugEc7KEPZIm8ONobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLMwqwiJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D27606A31C;
	Mon, 30 Nov 2026 17:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLMwqwiJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3BB1F0089F;
	Mon, 30 Nov 2026 17:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059022;
	bh=IdiKyj/iQUYlf3a+nF3Gr8bU2lIcHolwWMgTwBYjx9E=;
	h=From:To:Cc:Subject:Date;
	b=nLMwqwiJCrkBNRG7acBmLYcRJH3PITvTf7Xjb8lDkcgltwhfBsnbWJsYuH43yk87e
	 NloZxKOSWHg0Cp9MAb59x9J03pW7MWAoaha3M2wpbvK+2jMpvA96mlyq9zkE68DtsH
	 ByH30GRum+Zgg2Q5+WPFDyUyEua2/7cXRvVsQqd47oSClAEOFjLw7yiAnTh0vwDW6/
	 LKJbbpzpVPQSlbvlyIuzGuIqOAqNt2yivjUFqk7jQF3AJjREvI2/xs8p/koK5LD5cw
	 1/1vynEx2iRhTGJRA2ZHZw6g80azgS2YfZc+iehyv/Uul8juYrp3WA7ZaS3CoqneFi
	 UVFUoBngD09uw==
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
Subject: [PATCH net-next v2 0/2] net: stmmac: add SL2610 ethernet support
Date: Tue,  1 Dec 2026 00:56:37 +0800
Message-ID: <20261130165639.12839-1-jszhang@kernel.org>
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

This series add SL2610 ethernet support.
 
since v1:
  - switch to one MDIO bus solution instead of MDIO demultiplexer
  - remove patches to add eth nodes to dtsi and enable eth for rdk. They
    will be send separately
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
 .../bindings/net/syna,sl2610-dwmac.yaml       | 128 ++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 141 ++++++++++++++++++
 5 files changed, 282 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

-- 
2.55.0

