Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797025024;
	b=eq1/8EhGlT1CKIzvdjUDv+cmMPZqzyS6mMpvmEY0zg7B3QLiIaQMWIoPdJIk9kgF9SMa
	 Gw4N7XfoC3K/7OUDS5bKJi4OYYwMuOBkcOmx5v3R5oHdOBEoc4AfPlxZTfIJ1dwAOQ6oK
	 Yn3pW7F8doGOhghAMKLIx22tPVGrBaFmYtEaAWS2AoGlforkCLN8WMaUlzNPLmH3Rzmer
	 Slfr1/UC1hfC+7kmhfN4ackhkEBpVnmlGNTR3cni/N0Hf81HBR+G00XI8EqhF4R5mCHnx
	 7TqFQXG62bV9FZKy4HSFePbKxdVawIrewpPub1oHDnuS+SNapQehQhwl1nCy/PrST7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025024;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XybtvM9MqMOSpreIGkWFGO1IpQzVWNdS3T2N57of4eY=;
	b=45nA/RSd5EDK7956gxBAA/Be0g//Wcai52JR0jYH/K7+3F1W0PkB/rfw64aAUaZsFjwB
	 DuysqsS//DQ0CcKlD/2WG8+P7NJVOmAbYrnxhtBEM/sUypTEnupE/73tLHA3ngWTyLSmi
	 NKhowwUPt+XVTVSgVOpCPN5Bxm9ACqXouihwm5ZCh0tU/RvYykFF438dGBv3R9AGxtomw
	 DVtOXzNMkyveeB2hljW1tA92tYK1TqDWjfr8W5fIaZnso3nAMGbLuol8kCyEvyOVUvV39
	 tcoKOtepvAs4Pz+wJGCo4xbjoxSQRVNllh/rEeAWyHUGfxZwaeI73GGjqLl3M/CLlqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfvWdsHN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD416606A31A;
	Fri, 11 Dec 2026 21:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfvWdsHN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797025024;
	b=jjBEYhvwA0NzPn8VsCuVeApU3Z26Tt8NbYweVCJciMCU8duEoIRtsYwzsRNowSFcARyi
	 YCedVXl9ijh5LXQiEdcJlv4dH/mfsEeAuWWqQ6agjbG7hSOzRYWsJrQS2G5CIwPmd3xc0
	 ZWtV2qltYYpiDRHQjWMYKpuTGorJKWrAkWd1aMx1yMvW+f3a+H5fC5nUsnWEvauWR8fjO
	 R/RcxVYKaj4Uhwf2kM6izDn4wsdxi30G88hswtmXFHm70chxPUBQlt1AZFA7CMD8l9l+a
	 RjnuF/3uTFjIGYy7a2PxRhxUuxOWiOpffEcACdX9oeylqFwp6hfyfEaqnxVKN3Xt+2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025024;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XybtvM9MqMOSpreIGkWFGO1IpQzVWNdS3T2N57of4eY=;
	b=IJg4heQHeCgy7HgBan/XLDzx9LoNUXdh2YAEdrrI7kBFtEDjGk8+++OBewOtepnnb3YS
	 3xIPiaJU2Ygpx1R+6oPoF0/TlqFuvOvuDjS8mHcWLYFXvzg4cz6vJN8reZDaHO+1kYKWU
	 V29C/s5/eR5S12eEweVlmrrIq4zyDO4WRtGGt4cLHtZN+nyWOa6ZBnK6d2XsdiM/8idGI
	 SVVDTzcUt96suNHJm3kQD8GYlEO+zkofjeq8t+hps8kiYBT7GCwKuOVZCPaUO1BK9T0Rv
	 GiX9pCuNpglBFMEwUO9QsbDS4iMTSRewRO3iijtv4YGRxbtL2gbEWAhzh0yPIM7kuew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 668031F01562;
	Fri, 11 Dec 2026 21:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025024;
	bh=XybtvM9MqMOSpreIGkWFGO1IpQzVWNdS3T2N57of4eY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nfvWdsHNrpDtKUt4LiuNub75uSwOy2sCIDO2SGsoi3FyGz2pgwc7lJWpbaSL5wQ9p
	 CGsG1moQSS2lepeqpEWWIJf+ehwsxoTCHHeu32SPzRZSrzvUoFdkRx2p+kJsgozDHn
	 Mu36+c8nR9wIBbcxH/8eDCFzTOqETP9nSZeMndbWidNOKplRvZzVjS+Z59Xn34S+tx
	 eDqyX08eTpnQs0bQKpr27QU5cbVjc4UsU4VKycuIQjacHtrmH4GXCMrU5HoDjTOOfi
	 5G31Vl2Gi6mrpPaqXSIE4agmNeE4PPjoTtmbSBNfhb09gdxWbpNmpRhJ6gQunfg2MC
	 LqIR2k3Sjid/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B780452AC3;
	Fri, 11 Dec 2026 21:37:02 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC net-next v3 0/8] net: dsa: mt7530: support the switch
 integrated in MT7620A/N
Date: Fri, 11 Dec 2026 21:37:00 +0000
Message-Id: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42QTU7DMBBGrxJ5jZF/4sTOCgmJA7BFLBx7pjUiC
 dhuVFT17jgpoqVCguV4xm/efAeSIAZIpKsOJMIcUpjGUsibiritHTdAgy81EUw0XDBNh9w2glG
 fLI3oqI8WM/3u1kKg0lpKg0AK4y0Chv3KfyKPD/fL2wiZjrDP5Pk0kHb9C7i8bFna25DyFD9Wo
 5mvH/+5fOaUUWAWmBOtYby/2ww2vN66aVh3zeKCxtlfNFFoXKNjrjW9Z+qSdjypR3jflcjy14G
 9TUBLfwi5q3hT10IL6bRDlL5nbaOl0k4bz7Cue0SFAqxabh4gJbtm3VXXepC3EJfMFseznSx2a
 KRQplXcMHth9yvwnF6aXBhxuuJxyilI6Z0WDWrz89rjJ/izBgUoAgAA
X-Change-ID: 20261208-mt7620-dsa-rfc-draft-20261208-422f588339fe
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797025021; l=6863;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=HRO7U1Grd87HLxXO1cZhLSmFt/jaaD+cjUFJsCwWSfI=;
 b=jsqcLVkJdqg2jxdEdCvwJWsrGEntRy+xKif1cp9/+3KqVIOMduiTW08R5Y6iQqM9Uy1gkOtxS
 8CCxGtDhSX9BLlvVQ4LDA8GklaBekhbm3LnWBKcIeyWZyjAmsIeg1Fa
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

MT7620 carries the switch port in the DMA descriptor. The mtk-oob
tagger and the single Ethernet conduit exchange the port number using
METADATA_HW_PORT_MUX. The integrated switch registers as an MMIO member
of the MT7530 family. It uses a 16-slot VID table and five embedded
10/100 PHYs. The PHY driver uses the package identity to tune them.

This series applies on top of the MT7620 Ethernet RFC v3 [1] and the
MT7620 SoC information patch [2], in that order. Both apply in sequence
to the public mt7620/fe-prereqs-20261208 branch [3]. The cover lists
the base commit and both prerequisite Message-IDs.

The shared MT7530 changes cover MAC/MDIO operations, register and frame
format differences and per-chip counters. Feedback on this split and
the boundary between the tagger and the conduit would be appreciated.

The affected objects built with W=1 and KCFLAGS=-Werror on little-endian
MIPS, arm64 and x86. The MT7530 binding and example passed
dt_binding_check. A kernel with the platform patches and WE826-T2 board
description booted on a WE826-T2 (MT7620A rev 2 ECO 6). All five
embedded PHYs bound to the driver. WAN and LAN1 established 100 Mb/s
full-duplex links and passed bidirectional IPv4 traffic. The switch
forwarded within the same VLAN and isolated ports in different VLANs.
Broadcast ARP requests sent by the standalone WAN and LAN1 interfaces
were observed only on the corresponding external port. LAN1 recovered
after a down/up cycle. In v2, immediately after moving LAN1 back to the
common VLAN, 3/4 and 2/4 initial pings arrived in two runs. A subsequent
100-packet run in each direction passed without loss.
In v3 all four initial pings arrived, as did the following 100 pings in
each direction.

On the same board, uncached reads of SYSC RSTCTRL (0x34) showed that
EPHY_RST (bit 24) was clear before assertion and set immediately after.
It was still set 11.019 ms later and read clear after explicit deassertion.
The delay was used only for this measurement.

OpenAI Codex (GPT-6) assisted with the driver integration, series
preparation and testing.

[1] https://lore.kernel.org/r/20261210-mt7620-ethernet-rfc-20261208-v3-0-f9325975190a@gmail.com
[2] https://lore.kernel.org/r/20261208-mt7620-socinfo-rfc-20261208-v1-1-e33dc826f895@gmail.com
[3] https://github.com/dormancygrace/net-next/tree/mt7620/fe-prereqs-20261208

---
Changes in v3:
- Use the explicit exclusive reset getter in the MMIO probe. Keep the
  embedded PHY reset handle local to mt7620_setup() and explicitly
  assert and deassert the reset line, propagating each error.
- Link to v2: https://patch.msgid.link/20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com

Changes in v2:
- Move the PHY driver and its Kconfig entry into the MediaTek directory.
  Use phy_package_init_once(), propagate the shared MDIO result, simplify
  the package match data and keep calibration bounds local to config_init.
- Move the tuning tables to file scope and sort Kconfig by prompt.
- Document the port-number interface and switch-index limit of mtk-oob.
- Rebase on Ethernet RFC v3 and write the MT7620 destination bitmap
  directly to each physical PDMA descriptor, without reading it back.
- Identify the Ethernet and SoC prerequisites for b4.
- Link to v1: https://lore.kernel.org/r/20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com

To: Andrew Lunn <andrew@lunn.ch>
To: Heiner Kallweit <hkallweit1@gmail.com>
To: Russell King <linux@armlinux.org.uk>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Daniel Golle <daniel@makrotopia.org>
To: Qingfang Deng <dqfext@gmail.com>
To: SkyLake Huang <SkyLake.Huang@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: Vladimir Oltean <olteanv@gmail.com>
To: Willem de Bruijn <willemb@google.com>
To: Simon Horman <horms@kernel.org>
To: "Chester A. Unal" <chester.a.unal@arinc9.com>
To: Felix Fietkau <nbd@nbd.name>
To: Lorenzo Bianconi <lorenzo@kernel.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Arınç ÜNAL <arinc.unal@arinc9.com>
To: Landen Chao <Landen.Chao@mediatek.com>
To: Sean Wang <sean.wang@mediatek.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Cc: devicetree@vger.kernel.org

---
Gleb Pesin (8):
      net: phy: add a driver for the MT7620 embedded PHYs
      net: dsa: add a tagger for MediaTek DMA descriptor metadata
      net: ethernet: mtk_eth_soc: carry MT7620 DSA ports in DMA descriptors
      dt-bindings: net: dsa: mediatek,mt7530: add the MT7620 switch
      net: dsa: mt7530: describe register and frame format differences in chip data
      net: dsa: mt7530: select MAC, MDIO and TC operations from chip data
      net: dsa: mt7530: separate counter layouts through statistics operations
      net: dsa: mt7530: add the MT7620 integrated switch

 .../bindings/net/dsa/mediatek,mt7530.yaml          |  50 +-
 MAINTAINERS                                        |   2 +
 drivers/net/dsa/Kconfig                            |   3 +-
 drivers/net/dsa/mt7530-mmio.c                      |   5 +-
 drivers/net/dsa/mt7530.c                           | 848 +++++++++++++++++++--
 drivers/net/dsa/mt7530.h                           |  66 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        |  95 ++-
 drivers/net/phy/mediatek/Kconfig                   |  10 +
 drivers/net/phy/mediatek/Makefile                  |   1 +
 drivers/net/phy/mediatek/mt7620-ephy.c             | 171 +++++
 include/net/dsa.h                                  |   2 +
 net/dsa/Kconfig                                    |  11 +
 net/dsa/Makefile                                   |   1 +
 net/dsa/tag_mtk_oob.c                              |  96 +++
 14 files changed, 1275 insertions(+), 86 deletions(-)
---
base-commit: 16442823c8cff3db0768358c89d0f44bff5f2ea5
change-id: 20261208-mt7620-dsa-rfc-draft-20261208-422f588339fe
prerequisite-message-id: 20261210-mt7620-ethernet-rfc-20261208-v3-0-f9325975190a@gmail.com
prerequisite-patch-id: a96d2f299753ed7629faedd63b37d3e91d418af0
prerequisite-patch-id: 06529a380842f0e199b0779263f7d5068e6a077c
prerequisite-patch-id: d598ca743611f59ff72046565d546239bbd9c4e4
prerequisite-message-id: 20261208-mt7620-socinfo-rfc-20261208-v1-1-e33dc826f895@gmail.com
prerequisite-patch-id: 5694f4399e0ea540495bbbf6ddd467fed2e8102a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


