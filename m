Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137099;
	b=3Omg1bp8X5T+eAV+z0ZQMrW4UtErPX/Xxp3GwNUBa109ykJg+5MGp0Rz5U++nNmKTAw+
	 j2LM2CM7GZdTtcEusKNth5iD2KPiMxEMNRWxDE/6i3g+WlXXL4T/UJmgm/Wsk2XvcVaIz
	 WXQoAuWowi09pnO5vKdEq3pRo0M5H+msXXNcPdDR16I3sDvMxbaocN9f2Tl7QvuPHlcsd
	 Nprp/RrKViDwRtl0xu4HLDHtlA8oefl7JiFEDChnGCzhC3q8fv230VAcDrBrARY5PZzjH
	 U4YU1LJzwp3CPupqaZRAsWe0ik0nctR8e6dD5kvyhEY/GEPxhzI/HQ4MvxEKpuhgEAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lgDrBgSqT5BFPBpFuD1e4NlzDYjgDJTINC7KNpU7Mpc=;
	b=ZlLLsblgBhTRv/ybepJvRAWlWE+4Xbo71LQKtaGND/W5aWN63dipEIYmN9grKj0dxJHp
	 5WPsn8UzW/i7rL7W3Zr8T2tpO9OZ/vWyaYvPGM8V8VEnAY28O+eObLNT6habuXTmDQQgy
	 sNkjwDvKDJWtAMV0n79D4uK7RWBz9ARgbQET1eeQKlXJjfjyIGEtEEwg73sxGldgyIBZD
	 sgB03xnDlBOFEWLuNIanOdRMpfbZO77jFGZhnkdiS7WNLqLq2cXYbiZhk9Fe9RiUU+STC
	 gt8FjbtqSW52Zvy5wubQz1R5XTQBqMb/aET7Mso0kmOQglH0Yk7Q/dM6EeiRZh7rqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+vl5JER;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C4A606A331;
	Tue,  1 Dec 2026 14:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+vl5JER
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3731F00897;
	Tue,  1 Dec 2026 14:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796137098;
	bh=lgDrBgSqT5BFPBpFuD1e4NlzDYjgDJTINC7KNpU7Mpc=;
	h=From:To:Cc:Subject:Date;
	b=a+vl5JERAi6D9BW4XExG7SOksOLT9dhil5rjsgie0ZjjrPBv/o6QLcTVaHVTToUSy
	 czzhiVVIqshQgM8uOJFWx41UfC7mhYxzb/CnygHOghF+r2zzUZGx8/5kQKgXFqo4s+
	 PkB/bgOY4U71/bp2fAnS5MzJ705Pmc089tQMk6touf2FAZ31aHC2jcgvra74trlJTc
	 mFNvm05thEPyp4HofhkQkDwXTNz88E1TDShU2i8ybMU9jGWDJfogMC4/XaJhC5cRRv
	 TnfPYgDlpDZAfIVc/EODEkeIGG0TYRaeOcxurnVDjfd1tS5Oo6zdj9TpXur0kH8ifO
	 ACZfyJFAuAeLQ==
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
Subject: [PATCH net-next v3 0/2] net: stmmac: add SL2610 ethernet support
Date: Tue,  1 Dec 2026 22:37:51 +0800
Message-ID: <20261201143753.13916-1-jszhang@kernel.org>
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
 .../bindings/net/syna,sl2610-dwmac.yaml       | 124 ++++++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 183 ++++++++++++++++++
 5 files changed, 320 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

-- 
2.55.0

