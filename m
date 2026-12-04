Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399340;
	b=UOK/cTb9gGD+VScbz3TK/wZ6yKs0Juk8yig1dwcfw8SwPGmjHqfES0PxkG0vSl0Lbkw7
	 tjWS8HA6AuBT0FKd+aPcUJUe1PoXtTMhloV8p186nozP7PBF62g0BCHo8t/jFVb1KIFMn
	 s0qQnFyyOIOYUETr6J6K4KPGa4hb8kWKfiBx9Dwla2hVl5Du3ZNYEHIDwmZyrUWEElRYE
	 V/koqtFHaZss8JN3iM7Ds+BtazdjkbtmrLvlFLNuFlhQm8hS8UYh1lHwTNmMSjJ3iHvCL
	 hmWaknaxCkMWXHr/RaoqhoX2zuHjaS6RdrgyFEYJPoDtPnbfH1c0vEs4rco/lT40goQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SoJZeZyBXBX+hlNACxFkjWZZSsEMnodZIYo/VvPeZD0=;
	b=E/dIibvWQNeq7Mck34XabmwOdsa302tGSc3l1gOVNneuidr8bIKqiblPcElnp5GiUUBK
	 Rwh/5OTdWtCon/1Rz41SiPUCebvQdvCJ38zndE/POdDcX2NwRUDDb/fc40oKYEZzjVkF3
	 WL3xG650TYHKVOjQxN6PUA2EwwetL0GQTjHH3fzXGUxx3ESmfiV8PTOUj8RZ8ku4stknR
	 JuTqJDTqfWYwoMJq1JElkDiuBKifoyI23E0fDiHl6YeveYna2Em+1Tj1mdk0hN9y5hSi3
	 flxbhwdOhDsIRsXSBKuQBtGYG//FMcHmOiBsITyylRG8nKPH/K2GlWvlqYElyZrUOEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1DTAp5j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEECC606A322;
	Fri,  4 Dec 2026 15:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1DTAp5j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89EF31F0092C;
	Fri,  4 Dec 2026 15:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399340;
	bh=SoJZeZyBXBX+hlNACxFkjWZZSsEMnodZIYo/VvPeZD0=;
	h=From:To:Cc:Subject:Date;
	b=g1DTAp5jVCf5SD1coDodPZargWRp7lBsHM3XmfhQYStxezqAVdjnrt74MytAVedfA
	 rQ/GvSB4bUMAxAe65TycKjXxUp+JYV9oW/ME8pOhAaJJmocjSJ6oeChobqnGeoMuRK
	 801EEDgLJhz/ay6qNhLW4iDUHZBaWDSZKicuzPpSuwJAzZx/jm9V4otztIFSaqkQwd
	 rttSlhsPSAIfywaeO8CVjOcU4TZRp5T+22fbYLm9CVT0fS/mmxhboKBt6bMBkUWnGC
	 JA+EvnkfMtWpCt89iFcZyGDln5c3QfW07yzMPhXCJWOz3zQnzrXtLwNehIKSPH5fe5
	 eUuUz9l2vw4PA==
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
Subject: [PATCH net-next v5 0/2] net: stmmac: add SL2610 ethernet support
Date: Fri,  4 Dec 2026 23:28:34 +0800
Message-ID: <20261204152836.31432-1-jszhang@kernel.org>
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
 .../bindings/net/syna,sl2610-dwmac.yaml       | 122 +++++++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 165 ++++++++++++++++++
 5 files changed, 300 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

-- 
2.55.0

