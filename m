Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002409;
	b=ECUIdQ/BEAHfmSV7ruIiSiL3MKDG67hJ1hwnVO6vbPZMMIk6DgnnfCNAA3qoyvf3ljyY
	 VbDvSDL3uGhjGc7DM8rmUUC1eW4/JQKnytFjNGD+H8cJyfRvJN3fRcEGkpr8Foy3nOyrf
	 X3wfMNWSKOji6lzIm/fBQqATtuT/fEXpa3bEU7zQoWft5SAwJSUQ/z82dUkDTOEHITK42
	 o8n9YMpVLZojUVZM/DtLdTNIiYL+FKLz0j37Pp/ZyyaeaI4HvwV2ojNDkmTniZn1kbLSb
	 tzU+G4WHjuZRDSekLYdToO6hQPitV84CJsbP+NJlRraDNyox8AWSMdEdVG3yCpc6Nkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OEWNr11P1os6yV3Hi1I+h0YtYBQ4UlnKDytw0/iPrPA=;
	b=WGuE+1VvgNZ+fpAVWc7+P/7XmYvg1njD57Vwz2LQy8t9RsyN42pzDc10MHpOZ7GnVMwt
	 QoM6Y9aiuKtN9agQADLgOFNxD2EogAjzjlA9FGDL6zedtJnHBuMYkLCPUXHi05DOrHB77
	 WfHj+ILaQ81XJTtCMD/3ZzTGsD2I1WzicyVXqGGo7LSDavGZukQFyGo9i57zsGit4douB
	 r/Kg2boeYX2QruuMIkS6BzpakQ7hKGtyYY78/+eFCPCieQXQQw18lG5xlRa+rv3jnMLNV
	 JuM90TRT6ntm4rpVxqti9PoJvqaKSPTwaFtSPH6L+Dp/YVp+jh4mx6XVoqTMJ2GSjTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUTxFkjA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02851606A31A;
	Fri, 11 Dec 2026 15:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUTxFkjA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069C01F01564;
	Fri, 11 Dec 2026 15:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002408;
	bh=OEWNr11P1os6yV3Hi1I+h0YtYBQ4UlnKDytw0/iPrPA=;
	h=From:To:Cc:Subject:Date;
	b=YUTxFkjAi0vuHb1GB5wZWKV9iBqqwTW6yZPiEia3tRVlHMvQa/NLK5old8FDqelNh
	 xzTScIYdNK0j+PehWuTjU1BCH2/6WxA0ZX2mlwznbfRUuQ44Sxnv4mNlUnzTn95yM7
	 x9+5aGoDP2rLAmAqm7tIHhKcWQecn5NJdZUJDCJyLG6x/aSBxpvFL5Uw9tLScIK3dj
	 GC8CUyLChwjq+UzBiZA1CRAfq+0F9GK2ikbgUG7eA6iUYnl4aaBs5BGzEH5rtXMHNY
	 VoApCvhLIPM0Lyyn1Dm93z+zQd8RJnpRWgZOIl657upl6FcRRItClNMBwORxPQxyUR
	 W2i8swr9hco+g==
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
Subject: [PATCH net-next v7 0/2] net: stmmac: add SL2610 ethernet support
Date: Fri, 11 Dec 2026 22:59:38 +0800
Message-ID: <20261211145940.9010-1-jszhang@kernel.org>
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

since v6:
  - collect Acked-by tag
  - update the fallback compatible to snps,dwmac-5.40a, which reflects
    the real IP version.
  - fix the latest netdev-bot+sashiko issues:
    add description to dt-binding to say how RGMII TXC or RMII REF_CLK
    is generated.

    address the issue in syna_dwmac_probe() if the MAC has no MDIO
    child, no phy-handle and no fixed-link.

    add a comment about bit4 of PHY interface selector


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


Jisheng Zhang (2):
  dt-bindings: net: Add Synaptics SL2610 DWMAC
  net: stmmac: Add glue layer for Synaptics SL2610 SoC

 .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
 .../bindings/net/syna,sl2610-dwmac.yaml       | 133 +++++++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  14 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 174 ++++++++++++++++++
 5 files changed, 323 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

-- 
2.55.0

