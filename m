Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797205494;
	b=zccjcW5EChS4I6glBxUNI+zrDxXnwbUykM1kPBmEQnLqG8OHliTaYd9zttqw2d9kQhvr
	 h6tN2oh3tT+Dv2Ew4N2JOznalERCZv8RE/orISEQiigFA95t44rr4NYHVM6aGTH4rc3MP
	 4OVC9a5tyQmcJI3OpYwF4ASh0JH8br8ty/57GhirKlMPObeaQLapMm4dYZnm7fDQQ4X4s
	 Jko1VAWrC+B2TJfaos/UnXW7pvTIs1YrDuMk2OkaqIGxuRPyLksb+38iVd4ILXraswFUB
	 C+jPVxEK6Ne0gV+WTGrnbtVU42sBH/Ml1Lv242NNZtdzhFoyFF6xgfqvo00JbHfh1YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205494;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=zHgw8Mn9Um7uWRaA28GPXCQKC9tCIJVREwpP8ZDUbas=;
	b=e165A6hEQ/WXdxa7ARTuD6m0F5PIkpkiXnD/5/ITXEQFoRBw0jHdlWhhPn0ErVtGuauP
	 Fu8ljQtsqcmatC4JGncAux1j1olS+VhueskPn06xFliMSjQZg7eRDjKkUpFPO9T/TwvBv
	 k48COS8t7Yh6XwNZD9LCCe23r2ZEaBhTBe5qz90WY+vAyVMu7ImC6FaoQLVfNHJKbpLpv
	 gYBkdGp0XtST9pdgOCi9+HA0E7tckXTewe5XWYHjmBdFzsy8im1FJfInWvNfPVhIJvT8K
	 XSY9RdrPw9+ErBQLD0LmkzR6ypk0dW9S8TpKNvcc73bSeiDYAa6HaN9auYy8bNe1uKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WIQoY/hf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A6B606A31D;
	Sun, 13 Dec 2026 23:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIQoY/hf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205494;
	b=0a+EdpEC1ZioN/VslvYOpge/V/o7nonEgfF4fLSEUPkxWDbBsulotl6I1GiwlyNKhMRp
	 rB44cNQNRvRqt3FDasq9Y+d8XHMPC1gJK2O/JD1+KZO1aoNEWZDWxbA/pSWupxMen1DG/
	 HQoKhOHxhAfF/Dbv72m9lyATllvoe7w87+6eNjfM5knMl2Xa1EXJP4PJ91nhJAIrpFIMo
	 bW/bXakYozyNS6YJrkz4r7CruDMYhkZrjdYsc9oONSrQGenpf07NZG0uopw2lKe/Lzaux
	 JnLHTOD7JzS0GIInRcNtJBxUPLkDhIV5XxpnxKP9GmqChnZe1PrwL9IXHALTeokMeLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205494;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zHgw8Mn9Um7uWRaA28GPXCQKC9tCIJVREwpP8ZDUbas=;
	b=N8rZtt+SMrEnD9VeyjWReJ2Ke2GT/+Y9s1hiKnfRZ6Wg1YSyXS9XsFfSOkxy2NEWzyzU
	 +GDMV41QrLBmu7ZNLykbJr1Y5dbT6enFTT12g1UTVsvKdKX+Rdvw1c2FaQAARgv0kRsEU
	 sNS8ApnC1qcGyoo1TQQbz4Dl3o8SDsvBVB1H5KT56za0dxfaxkbszD82KLFDrKDZjstqu
	 tx4fx8Xu2eAEiRFEJpw3Mv6yi51AMiE2JHYUHfJpDsnNBJT6fcBu9pygm5pV4u71l/jGH
	 H+wYFhYnPhI9gHNDwh72ffXmNdNx1/m19J4gpcxnztzo4TssPFS2cUrgZ/XNSvszJZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1AC7E1F01562;
	Sun, 13 Dec 2026 23:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205494;
	bh=zHgw8Mn9Um7uWRaA28GPXCQKC9tCIJVREwpP8ZDUbas=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WIQoY/hfko7taulc/k962mj2of/8gQtK2ivpnioWULmRyuxZCjWd59ryOKX8JhKc5
	 PZ+V0/Aq0feEMos6UaGc+0gGmSHN1rtktydlTWwYuKVh7+Qic+Khz9LVy0uGfSzsg2
	 FjPE6UZB25+565s9Y3TCGhH9WZL3boWekjaesoEgNfclDKknJoWvY/Vxi3DtIqDhAr
	 iTD3QuGLjnxfvmhhT5xYzOwVu9A7sTA5Rza7iAy6CQ97Ac/M+WW09HngRSYrBEL7Ha
	 6q6nNFdHN2UFiCe8CTczdb8xQpFgBG7MzVHXCK+Xn8yR4pmeFmzpfxM2JHqhXnkD5Q
	 bYXF79hkdljGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62E8753786;
	Sun, 13 Dec 2026 23:44:52 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC net-next v5 0/8] net: dsa: mt7530: support the switch
 integrated in MT7620A/N
Date: Sun, 13 Dec 2026 23:44:49 +0000
Message-Id: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42S3W7bMAyFXyXw9RRQ1H8wDAUG7AF6W/RClqjGw
 2y3lhq0KPLuld128dIB6aVM+uM5h3xpMk0d5Wa3eWkmOnS5G4f6UN82Tdj74Y5YF+u7QUDNESz
 ri9EILGbPphRYnHwq7G9VIiZlrRAuUVMZ9xOl7mnh3zTXv37O3wYqbKCn0ty+NeTH9jeFMk+Zy
 /sul3F6XhQd+PLjF4cfOANG4AkCGge8vbrrffdnG8Z+mXXAFY3DJRpWGrcpQDCujaDOaWJN45d
 ootIS8AignbLmE02uaXiJJivNI4HiwklJbk07vsU60cNjXWd5D7/1mVit913ZbbwSLVVL3LQof
 QhCBgdYQZYHbVRyPnkNSs/76Clnv9zBbvP9XYH70Hcfe8/mhf4bW0tAUabaYuJJ2o/lInwJ+wV
 GyQmiyEHVcVoKG+d2UsKqmIRGclUKhc8iuHHaaWmMQrlFFGiE2XKwHNE5icpUJwaFPpv8HyNcf
 BihsqdpNjKnfTKj5pxFXZvyrVQRLyNPV5rH0A1pPCNyxhkJEYNFnaxTa+Lt8fgKLFBr0JEDAAA
 =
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205491; l=7472;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=bD9Y68BsumAOW4RSJCUTdPXiPl+MjtkGQU2qtu3MbfI=;
 b=7Suzpg8MG5BLbmF6uy9qdz/cTl36M1oSYXSNLtpkzSxPVJU276bYpXn+6QK1SlZd+isRJVs/Z
 yGs+PQcxn3GBYO+e1EcU5J0cE7NhuDd2O6UVGYbFmdffAyJntZNcfY+
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

The MT7620 frame engine and switch carry the port number in a DMA
descriptor. The mtk-oob tagger passes it to and from the conduit in
METADATA_HW_PORT_MUX. The integrated switch is an MMIO member of the
MT7530 family with a 16-slot VID table and five embedded 10/100 PHYs.

The switch link interrupt follows the forced MAC state. On WE826-T2
the interrupt count stayed unchanged during a six-second loss of
carrier with the MAC forced up. Polling the PHYs through phylib lets
phylink apply negotiated or manual pause settings while still tracking
the physical link. Feedback on this choice and the interface between
the tagger and the conduit would be welcome.

Apply the PDMA fixes [1], required clock mask fix [2] and MAC probe
cleanup [3] to net-next at a53bed0517b2, followed by Ethernet RFC v5 [4]
and the SoC information patch [5].

The affected objects built with W=1 and KCFLAGS=-Werror on little-endian
MIPS, arm64 and x86. The switch binding and the WE826-T2 DTB passed
validation. Hardware testing used the board and platform patches in
addition to this series on MT7620A rev 2 ECO 6. MT7620N remains untested
with this series.

All five PHYs bound. WAN and LAN1 negotiated 100 Mb/s full duplex with
symmetric pause. A link cycle on the peer dropped and restored carrier.
At 100 Mb/s a PAUSE frame for 24576 quanta delayed ping replies by about
125 ms with RX pause enabled. With RX pause disabled the maximum RTT
was below 1 ms. During forwarding from a 100 Mb/s port to a 10 Mb/s
port, the ingress MAC reported TX_PAUSE_EVENT only with TX pause enabled.

Standalone ports sent ARP requests on the expected links. The switch
learned both addresses in VLAN 100. Moving LAN1 to VLAN 101 isolated
the ports in both directions. After rejoining, the first four pings
and two runs of 100 pings in each direction passed.

OpenAI Codex (GPT-6) assisted with the implementation, tests, review
and changelogs. The v5 changes address Sashiko's review of v4.

[1] https://lore.kernel.org/r/20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com
[2] https://lore.kernel.org/r/20261205172152.3142989-8-hjf3108@gmail.com
[3] https://lore.kernel.org/r/179696477524.2232737.1081229942572447236@gmail.com
[4] https://lore.kernel.org/r/20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com
[5] https://lore.kernel.org/r/20261208-mt7620-socinfo-rfc-20261208-v1-1-e33dc826f895@gmail.com

---
Changes in v5:
- Retry PHY package tuning after a failed MDIO access.
- Unshare the skb header before replacing its destination.
- Avoid a second DSA pointer lookup in the DMA path and guard OOB
  metadata handling with the tagger configuration.
- Describe the reset lines and tighten the switch binding.
- Select the tagger in Kconfig, omit unsupported C45 operations and
  manage the internal bus across DSA teardown and setup.
- Use phylib polling with the common phylink MAC callbacks.
- Read packed counters once, poll active ports, stop the worker at
  shutdown and avoid exposing duplicate user port statistics.
- Reject port 5, unsupported EEE and mirroring to the source port.
- Build on Ethernet RFC v5.
- Link to v4: https://lore.kernel.org/r/20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com

Changes in v4:
- Use tag protocol ID 39 in patch 2. Commit 96a7c38bfe06 assigned
  ID 38 to Renesas RZ/T2H ETHSW before v3 was posted.
- Rebase on net-next with Ethernet RFC v4 and list all prerequisites.
- Link to v3: https://patch.msgid.link/20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com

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

 .../bindings/net/dsa/mediatek,mt7530.yaml          |  58 +-
 MAINTAINERS                                        |   2 +
 drivers/net/dsa/Kconfig                            |  15 +-
 drivers/net/dsa/mt7530-mmio.c                      |  14 +-
 drivers/net/dsa/mt7530.c                           | 826 +++++++++++++++++++--
 drivers/net/dsa/mt7530.h                           |  64 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        |  88 ++-
 drivers/net/phy/mediatek/Kconfig                   |  10 +
 drivers/net/phy/mediatek/Makefile                  |   1 +
 drivers/net/phy/mediatek/mt7620-ephy.c             | 173 +++++
 include/net/dsa.h                                  |   2 +
 net/dsa/Kconfig                                    |  11 +
 net/dsa/Makefile                                   |   1 +
 net/dsa/tag_mtk_oob.c                              | 105 +++
 14 files changed, 1271 insertions(+), 99 deletions(-)
---
base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
change-id: 20261208-mt7620-dsa-rfc-draft-20261208-422f588339fe
prerequisite-message-id: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
prerequisite-patch-id: efc6e57c5d10296fe37ff4a0e75e02fdd9f4fc1a
prerequisite-patch-id: 8c2861e231267247e1c92facc4f5a886251e3fe4
prerequisite-patch-id: 95d9279c2fca034932767eb14e44e09f005e6e98
prerequisite-patch-id: ef93eed1059af6438d627de5385df362e9675ec6
prerequisite-message-id: <179696477524.2232737.1081229942572447236@gmail.com>
prerequisite-patch-id: 9cb3729316ed811c6025c3df5c192cab59912daf
prerequisite-message-id: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
prerequisite-patch-id: e8c2ea64e3712b6c76fe0a28d51f90879013f91e
prerequisite-patch-id: 1605ab8559b98bfb38f16963e3fa387c6e414fb5
prerequisite-patch-id: 17e5bfee8d17091e01fef9de55ca10d97c75bc73
prerequisite-patch-id: a96d2f299753ed7629faedd63b37d3e91d418af0
prerequisite-patch-id: 1c6b1ecbc390e71261778cf0f814b8d9355c63cf
prerequisite-patch-id: 106b83e061d42e8e9bd3462a753e1ee7eedefc9f
prerequisite-message-id: <20261208-mt7620-socinfo-rfc-20261208-v1-1-e33dc826f895@gmail.com>
prerequisite-patch-id: 5694f4399e0ea540495bbbf6ddd467fed2e8102a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


