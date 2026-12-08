Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762367;
	b=MvQomr9rcXGdDyFYBTSTk9yd7w7Yqh+1ootFqE/kXlvUC7t9fDI2o+ua3omkA/ttsTTO
	 lQ4WI520cREyfMDp4cmJL6rvpt4GkBIC4hWR1Vu9+/QFCciAdOCvghoIUruFKtPfLOe1n
	 qoiVfcc6Cp2B2xXAfGJXpLA7kxmg7DS2u0gbWGT/ufB4MPPK/ZwDF/KXBI1dlTtdU4Lr9
	 i+dt/Tke5J3xLvn/VG/UyeNrta+dM8z1jTszuodCa1OVv3AXj4jfhpZ9VU4J+loP/6Qgf
	 oOSHj4j6XbtB9pG9R2WF+JxuDT9UobXssgc5b7DUugo8nhmTWWJynWf2kCpFEaKIpBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762367;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FCPDQV+jKZ9Hu6dUsFnmjePD5S6ggZnF2Xa+DnQhhyA=;
	b=tj7NM/2DZHcpzQ+kPyjVNa7JPM0+nFPdUZyuETyfRMWSA5p7d8Iw834shk/hN+73mtiS
	 0yi8J9sJT60nQ6VLA0SKY+T7totUyxtA5sRlSy43/2jwBNnum7OtpwkaQ6jakhkp51IXs
	 d68rkXZSPeJnzBobDcFtzSckYoT569mD0gsTmpRpiXIeZ2JJQ0k0NaveKkUKhcPLqR7FB
	 SRVAk7f/nNaxWW1ceKQx1K9RWePVtTEpQgT9yfvKpxfy382SrpcWj8uRrnZbaxGdSuMBZ
	 y4RpoLjQBbu+o/TUzuA7A+UzKrVu6qq6+wRM2J8K0njcl6okui+Rj6AXRJnfwEStVTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P18uD0Iw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2D9606A31D;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P18uD0Iw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796762366;
	b=XpKLQgbLhCdKiZaeEZHDeubWJT+VqDIpwgkjbKW03kHQEh4Fb8+590+B18bhFWcLCrc2
	 eG1wGieifqr0i/mhe8ZHwmRIph35QOo24NMnq4uzy3d8wv602ER1/7a9g6MVJfvre757C
	 OXSgSJWayA0eR3v/1umyDRoB4M13WaquCogeVjYjkNhHNXWmu7o/HNAE6Zu+XTXbbxwrO
	 7abuc0WURkH1FGCUrwgSDALd+Si7g2XMvSoONh2QmSUvsm9llvFcZBevX9p/4ZJNBYYdq
	 MJjYj/t07RdR5B5/TvTIQfK+U5J3799evDq3LvFvwrOoUT68hWaqFZfNSq0PmwqfR1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796762366;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FCPDQV+jKZ9Hu6dUsFnmjePD5S6ggZnF2Xa+DnQhhyA=;
	b=1KJq5jctyhHkx2E4aS3O0vKJaiiOHkMuTL5EWlF3smREBKBbINslW0/4Wf6qeHmToT9L
	 WTlM6bAMyMl7CFWC6iqJBmUiM/iqigRtgwmtxxZDWqqe8YLmzDGH0Nof7P2ascXfmoCgK
	 xDjaGhtPptnmitRYo9N8LEMwOz3ablBFKQmFtjAsxpoNVOGO+ZoQUbfQUnoEN2OYeCBrP
	 2w++n2xMomFeKhPEE6Zx6j/X9LCFCtiOMjoq+TE4BxlHK+uK6BwbTDY4IxqghYW5UNVCi
	 DqgEAaCnZeQN465Z33br9hL0iNZOHce8FuwJpn+/mtwX3Sh+8zMcW6DgIZKtOvJntwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14FE01F00936;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762366;
	bh=FCPDQV+jKZ9Hu6dUsFnmjePD5S6ggZnF2Xa+DnQhhyA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=P18uD0Iwsax2Uqfy+nTWHkEd0VkZNuLgXlIg97hWKGlx4+MQbprJtzHgaGPjhAbra
	 Mnebipa6eJOxB8h3F7m96Dre3KWVBfqExQrxNNFJSgfjV33wKy1HWZ0m3vYAWHrGlM
	 by+2Pg5HK5QNzSvCSwDN2CLDoh4zR4fYF1AqajjxENGlUdAVh6yRxIy6mLAS6rYXd1
	 ZUkukAHOxvMyoHEuN/VOQB+ytOo3xLSzihQm0q+bmlhlhBm9b1CsE6D93QTSt5RKSE
	 ybGx7CwcNWjpVakR5Dq42GhckiQhor/I9hREf4R9ATbMTw2Wc9wgc5FRyhfM5h0YUP
	 OLiIe/SfSmZDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 884875158A;
	Tue,  8 Dec 2026 20:39:25 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC net-next 0/8] net: dsa: mt7530: support the switch
 integrated in MT7620A/N
Date: Tue, 08 Dec 2026 20:33:25 +0000
Message-Id: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NwQrCMBBEf6Xs2cU01Vq9Cn6AV/GQpBsboalko
 xRK/92kRY/zZpg3AVNwxHAqJgj0cewGn0K5KcB0yj8IXZsySCHrUooG+3iopcCWFQZrsA3KRvy
 3Oyntvmmq6mgJ0scrkHXj8n+D6+WcmaeInsYI93XAb/0kE7Ml11oxoQ7Kmy6j1bflwThvh8X5s
 8E8fwEqAwjywAAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762364; l=3522;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=qzONUWN59AJSS74xNTambnLcvqb+mvlPcChqzhvJ7B8=;
 b=6pgHxaru1SxJG0U6MTJbaDEFfZcZ6V7qac1T6It/0wyc+tHN4Hew/uUg9N5rimDw9w0NP+CKK
 jkzUsv7rIWGCPwt7/muPTLLhOxrD7NFM9u/z3268JKhQ6M7FeOWaX2/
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

Apply the MT7620 SoC information patch on the Ethernet RFC v2 base
at 6a17acad11a4, then apply this series. The linked test tree includes
both prerequisites and the MIPS platform and WE826-T2 board patches.

The shared MT7530 changes cover MAC/MDIO operations, register and frame
format differences and per-chip counters. Feedback on this split and
the boundary between the tagger and the conduit would be appreciated.

The affected switch, PHY, tagger and conduit objects built for
little-endian MIPS and x86 with W=1 and KCFLAGS=-Werror. The switch
binding and its example passed dt_binding_check. A WE826-T2 with an
MT7620A rev 2 ECO 6 ran these patches with board and platform support.
WAN and LAN1 passed bidirectional IPv4 traffic at 100 Mb/s. With VLAN
filtering enabled the switch learned both endpoint MACs, forwarded
within a VLAN and isolated ports in different VLANs. LAN1 recovered
after a down/up cycle. A warm restart restored WAN RX and TX in the
next kernel.

OpenAI Codex assisted with the driver integration, series preparation
and compile checks.

Link: https://lore.kernel.org/netdev/20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com/
Link: https://github.com/dormancygrace/net-next/commit/3850d9b9eb39d78576e4cd9c40108ea46e53f1f3
Link: https://lore.kernel.org/r/20261208-mt7620-socinfo-rfc-20261208-v1-1-e33dc826f895@gmail.com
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
 drivers/net/ethernet/mediatek/mtk_eth_soc.h        |   1 +
 drivers/net/phy/Kconfig                            |  10 +
 drivers/net/phy/Makefile                           |   1 +
 drivers/net/phy/mt7620-ephy.c                      | 175 +++++
 include/net/dsa.h                                  |   2 +
 net/dsa/Kconfig                                    |  10 +
 net/dsa/Makefile                                   |   1 +
 net/dsa/tag_mtk_oob.c                              |  96 +++
 15 files changed, 1275 insertions(+), 88 deletions(-)
---
base-commit: 168d764e797a65617cfa2bfb9cb8fceda366abf0
change-id: 20261208-mt7620-dsa-rfc-draft-20261208-422f588339fe

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


