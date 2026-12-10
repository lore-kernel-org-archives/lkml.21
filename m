Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920031;
	b=fzofYXbmxMgUGKslPtjVEQtYQG4AeCTb9/31J5DRyFF0BBvx2ugvoW4IG9B5SZ+smWN1
	 AiWUoDIWjTpLW848N9jCX83bSUOO2GBolFEJx4pDQGBeJP5lx2ToqPKLrR2tONrrew01q
	 GXvdHC+saJi7Bii79reS4sboyyDbwMOCmAYPGtubIWFdZdLwrb+eyqpidREpOcV0i+9mh
	 Ridq5Q/M+7F+JwrChcbSRXxiQDF27cBEpi9IKbXwug14teTG/M0LCox4ejjm8pnJiZ7bs
	 Gzs+9RWic55Phzf5cXFF6TlO7QrVafbyq/CY3r6u0wNtTtUh/+OCnGeoPkWNm6w/SEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920031;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=s6gJINMugrHQKpvBqY4sSWxJDoOKcx3goOikm92rnUU=;
	b=KXVh9fadamVga/NnSyI08IiAhFmdoQUoPVP2cjbMvXntyZYtw89pFUw7q7uzC8JgiDgc
	 T8rrEOD5g9JtqNE/Lwy8ja6h39LBbho9j4XU6k+e5FXVMFUhibbr2oD2DYsHPwJIQFXWG
	 paSfed9TKQMUQ1X0B9s042Vo2cU/UgRQ8GcEGowBAcrIGm4CiTLYwNa5ejkAZ8l1RDvio
	 xBz/98D9QI8jtMXUjjd9+L+1ivvckJ5Vfw2sLYuwivyFZWq/ckdMecwmsOKKwoavciPEc
	 4+c/FrXaz8yFNLtRNHjs8VD1+0BxBffdXi7AdhAIXWtyhx+tq9EEa3jkBr0qAIrblJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liwce9uf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E49606A32D;
	Thu, 10 Dec 2026 16:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liwce9uf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920031;
	b=vTQWQ0XrI+6BQWBruSXkiJ8MdqQiGt1VjPsn1IVc975oFRDQe/ra/jJToxnRJ+KdOHw0
	 RfNRI8GcPe9GH5BZ6wobOO0aMQgZPsTXqXH13QQ/rRhnJZFm9DYjsazO+aCEzexwb8isT
	 QUCr2lWU6zwpjfNdl3uc0OGx1LUpsbC9SrQevfV231cYIKLjtSyBRkg4rwqAZCUOUelgk
	 0UTPVAwxwvL+JhyGvWxOSgmCVixqP5faeAMlTLUf0w8y/Q2dP9ofuweKbqmTK+RIf0olj
	 GjKjiMrGHilHNKogbNI52HLnJu4IYt/NGZFqmzJVxhCF5p/OH2VmRBIit7TLKFXHhFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920031;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=s6gJINMugrHQKpvBqY4sSWxJDoOKcx3goOikm92rnUU=;
	b=GlDVc8d8dURPod2FOX2MMlN9f+99lFrtXOoJ7QETV90ukBfRUI/Y6iznAYu/xjOc6af3
	 FMh99E456VqUZYZadnPBZsUVWKHVUZ0Px0qk/VMJstJJVqSG+7/i3puxymsEoFOqHKulU
	 U3LoCA162BKDGz+LgJ+COufqqmvaL5IyxFvrznEK6WoI149OHx344jBaR9ynK6S6PcCnz
	 qTm8KZVgHuJ+qUCftB3rGbK1J4k0s5doaHSiX+0DUrCRKc0q9kdl+pgEuTAtwna5ffPqn
	 F2h/Htn4lQ+k1oiFndUbPgIfyYJS1k6MLW7jkA7wUwoVGm8U2N7OCZSX2XrH000HxVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4BC041F00A15;
	Thu, 10 Dec 2026 16:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920030;
	bh=s6gJINMugrHQKpvBqY4sSWxJDoOKcx3goOikm92rnUU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=liwce9ufugcIFPKIfNrvliaidUMA/9nIvzc5Ci7SQsXIJ39lUnOeO3WvhjpkKZI0p
	 K4k1pGv3cIKgNufRx/Gq7hrWwTZ31wJwIBv6F9BWySVXmzcqCp8sS+an4jw7WxCrY7
	 MntucGXfwBnMaDMgv6/KcvwLokSMBoUugGrgdrJRpwXAgD0Z4Tsagf/C+GyWUEJ5JC
	 CAHOA4h8sKD2qBvhkkXGeZ719vRC+pfVTVsgn2KxboVRzzdLNenl2xxxOux9d+QShX
	 nhRUdpraX79MHderqh+PE6inTJomw/dmp4tRJ3VEjmPqHU0EiJcw2uRjOcy9YSkrf8
	 JlfOnZ6zB6w/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A0DBD521A0;
	Thu, 10 Dec 2026 16:27:08 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC net-next v2 0/8] net: dsa: mt7530: support the switch
 integrated in MT7620A/N
Date: Thu, 10 Dec 2026 16:27:06 +0000
Message-Id: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42QwU7DMBBEf6XyGSN7HSd2T0hIfABX1IPj7LauS
 AK2GxVV/XecFCggDhzXs555syeWMAZMbL06sYhTSGEcygA3K+Z3btgiD12ZGQioJQjD+9zUIHi
 XHI/keRcdZf6lVgCkjVHKErLi8RKRwnHxf2KPD/fz24CZD3jMbHNZSId2jz7PKbO8CymP8W0hm
 uTy8Z/hk+SCo3AoPDRWyPZu27vwfOvHnm3Ol7CIr4dSMn8gtS4hL3of8nol66oCA8obT6S6VjS
 1Udp4YztBVdUSaQJ0eqbsMSW3XKccawGQ4hMP8w7j3HJmvNKpQkdWgbaNlla4b3R/Gl77ptGHg
 cZffpJLjkp13kBNxuofbc/vDw2nltoBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920027; l=4881;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=YsjNhAQb7xDDOJOJ+92LK3Vi8vhOdPjN/+MyIvNH6yg=;
 b=mNMbKcW4kgPC7o55ZEPtqYmT7AubNuRCb7M0ptOMg8n5K/hfbQKDBcZ0D/xlajZ03RSTzdFm/
 GzIhrhQyrXPBiGAVz5bkz377OND1CGvy7Dn+4Ad4MwRchEkstzy5Qfx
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
after a down/up cycle. Immediately after moving LAN1 back to the common
VLAN, 3/4 and 2/4 initial pings arrived in two runs. A subsequent
100-packet run in each direction passed without loss.

OpenAI Codex (GPT-6) assisted with the driver integration, series
preparation and testing.

[1] https://lore.kernel.org/r/20261210-mt7620-ethernet-rfc-20261208-v3-0-f9325975190a@gmail.com
[2] https://lore.kernel.org/r/20261208-mt7620-socinfo-rfc-20261208-v1-1-e33dc826f895@gmail.com
[3] https://github.com/dormancygrace/net-next/tree/mt7620/fe-prereqs-20261208

---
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

 .../bindings/net/dsa/mediatek,mt7530.yaml          |  50 +-
 MAINTAINERS                                        |   2 +
 drivers/net/dsa/Kconfig                            |   3 +-
 drivers/net/dsa/mt7530-mmio.c                      |   5 +-
 drivers/net/dsa/mt7530.c                           | 844 +++++++++++++++++++--
 drivers/net/dsa/mt7530.h                           |  68 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        |  95 ++-
 drivers/net/phy/mediatek/Kconfig                   |  10 +
 drivers/net/phy/mediatek/Makefile                  |   1 +
 drivers/net/phy/mediatek/mt7620-ephy.c             | 171 +++++
 include/net/dsa.h                                  |   2 +
 net/dsa/Kconfig                                    |  11 +
 net/dsa/Makefile                                   |   1 +
 net/dsa/tag_mtk_oob.c                              |  96 +++
 14 files changed, 1273 insertions(+), 86 deletions(-)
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


