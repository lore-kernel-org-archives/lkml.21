Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341171;
	b=MQLLhBF5Hg3bxevHxPyPScPKpf4OPnsZilovPzhu5tAx7KdJ8PoTA2PZXWWjZ1IJgV7U
	 qmiEaX/vaUR5/MUqiWm+dTwoLyyLzoXW8vUiMSggxevQKYKZq7tmziW3T1y7zsMm0j7BQ
	 ADkPU9vteIywcTrmwO7RmIN2+J6vFtbB7oMh4bO/7PE+D1hzFpUbNTfJQw0h/FtXoiWZX
	 ZkqYqbx5Og+YA3t9SXkkX6LlJpAbNO0bRel594bXHGJobUPlhhddeIVBeEfRyYAsxDcsX
	 EnkCTr8t9JKO671Fv8DVnjIH2gDl/95hu2CjkyfUgpWpiMAQ0u9UnzhS6Oq0kVJTvIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=43pdakCegAeiaTLgB9kERhE40+t9DHTMaUADdotf0sw=;
	b=A7uCQL2+WG6BpSq7TC3WPysXwrgW6WAEbKx/1lv2uist0vhhDm/5m9R7P7ruaz9q8oDe
	 jj0mPXuHrr47CC8R9rZ8g5eHBjoYn97IM9b92AuFVqTQ//9qgDcSDa3xGwHTIU+wKQEXD
	 4CtxsCMIFL6Q4guwxeWKCyrpr14iD0NtRcYadiEGimzPjBIgD5xnXFWqusqD7ADrUrrYh
	 7PMcqe00jnBUh2MnOe4j6jvuV8C/ggsLFIEspZR0fQXGmiUiBaK59gN1tySyB8MqyV++S
	 PDsTSxOU5pJ5vJXBjs0pR1+TGUgi5tc1Y45iCnumTprEfqXDD64oVs7R9ktaZ31VTkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDGQPDDq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC65606A31D;
	Tue, 15 Dec 2026 13:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDGQPDDq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F83F1F00936;
	Tue, 15 Dec 2026 13:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341171;
	bh=43pdakCegAeiaTLgB9kERhE40+t9DHTMaUADdotf0sw=;
	h=From:To:Cc:Subject:Date;
	b=bDGQPDDqeRfwYwxgJ/kGD41FW0Kgb1Z719tQc/vZUatRwFRyev8PK9tPID4meaGp+
	 iK04QO7aawYXd+Y6I6reDk3UK6GIN8lNWV0K6rtG/XDjx3oUCDMMg2S8BPwGIdtNiD
	 h2ZPVNPzG8vWZCJ5Ax8CE6YprguOg3Ui6846/vhMMjHAaPtChjMek9U370Dhp0uNb2
	 RKtqEfdDEdi5aKL11XuSmtNnsC44vsc/L/6eaS88NfJpObROe8m6qjpfpaWQ0tSwvf
	 aFN6xudVKtlNjNPgTus8g8zKWV+FJaOX3UXdaopPu5CRlnN99UCzFJC3mIIjRHsiu7
	 YMX9ZJNC10aZQ==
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
Subject: [PATCH net-next v8 0/2] net: stmmac: add SL2610 ethernet support
Date: Tue, 15 Dec 2026 21:05:39 +0800
Message-ID: <20261215130541.17085-1-jszhang@kernel.org>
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

since v7:
  - update the description to address the latest netdev-bot+sashiko
    issues.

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
 .../bindings/net/syna,sl2610-dwmac.yaml       | 134 ++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  14 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 175 ++++++++++++++++++
 5 files changed, 325 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

-- 
2.55.0

