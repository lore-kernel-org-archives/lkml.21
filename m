Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797111505;
	b=vl+koNaoiJfAanqATDfkDKfFDnXWiH+pB16s5wSNThRJ/3TPqd8WJuy399grhfKYj+TN
	 QgEEyNtTXeVw4UJu7bxf7iFhQc71SyoboRzqXfCffJEYYFckf6JD+fTpazavYR2QUo+7k
	 BjUUcEm2bLg/QDWPVJy+xVGFUR75cEyaId9ccQcjbwtr10pu/Ted8hNh+7sIBtk54Z3Fa
	 iB06CzA3KPuOsJGDKwcaM95zG4W5c5+HG8GJW7Dc4jFEVJB418AUR7MJ3L5HpbCmPctIf
	 UdYLp4sV9pPONxDnImVu/x21mwvA4Ppqbkk1GUwocBVDpUogNTk/9k+29fw5ZSZhnOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111505;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8hng5L5HY/nyK1yWm7txG2u0N9Pgudp8rjN9p2NkFcs=;
	b=NCLjPd9y6sUhy6en2AsdzwyEA6tlzHsL/qIvpbn0fZCF9yeZQ4lrqEbLhIJTn1O6TeCU
	 Ab+gmxuWy4doZ8/a7NL5vn/oa6vjHqyiTPiz1w2hrgZyYQcdpRCv63OC26Xuro1rwkp0i
	 8eKSZVtXCis+0QylNEwPACflH5qhRv9DEqIifn+eNSiOkYBghA/aO9u7zObFWyLixnb8t
	 KDYVMM8/ik31mJ3s4N5C84LL9UPfnwXxv5ezCY/e1EMLOo3wT3dxlv2bSz11esQQ3Y2ks
	 sAfxq9RJW9cW4pMUEz+s6QACuHN1Z5uvfOBVHKryClL3QVXbBqGYoQCD5S1KIucwcDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UkLa3/cW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F307A606A31A;
	Sat, 12 Dec 2026 21:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UkLa3/cW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797111504;
	b=mhDYoDN84iXuNde7OVci5/8vXjtTFnLVtFztNTL+qXe6IiLTif9tYurrQLIptGVd0hY/
	 rvIgj287Yz2dkOnpndJvUSnhDJA2uzdP4K+YWpuf/h71BrFyDINw6XC36ZgU7POEp0N2Y
	 bxmOH6nlNcg1H9rs/gRkLviuW1UEgu3hcYeFKjW5jcKXe5FufsIaEa80WvpxJroaY0fm0
	 M/qkl7hxFDQVRs00KDKGf8niCme72AKc7Hyo8B4F9j0e5PQuACtAvGpBM10Jrp6nL1hyy
	 NWGJBRySPE1tqHYICamnA/2JMZ+piqLQCmemlscTjL1s8cQqlydsH1qReN+kXwdmyVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797111504;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8hng5L5HY/nyK1yWm7txG2u0N9Pgudp8rjN9p2NkFcs=;
	b=zYO5ElSu1SIAJflhHDZlKyynmqjso8EZi+ZNjJ4fsy7CNNOrz2QYAao1HQdV0rsfjA51
	 4OO//A8lt9MvOhPv83s60hV2BSlvjKZCcrvmW9N5g5PqrlTPuVGwm0/RVs/sJecRxVVJK
	 kanDaBaaD9iDuPy1GV8VGhMWN90YZrggQ9OssvVx+8os8yOB+R+5eAD0wkuaDgOOBQ+DR
	 Zp3HXoqWFI6JwESf8LOcTtH6pV7pnV6wpFYfiAGmdlvLnJq6MRUOXqekkra/wBw57/Xsk
	 eedwuDGWn0yzL0rj9UwQN2TbhMq5Z+/SC6AqhCTQQ/wl5ZC3FLejUJCWnu7Ayfahgbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18D481F00936;
	Sat, 12 Dec 2026 21:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111504;
	bh=8hng5L5HY/nyK1yWm7txG2u0N9Pgudp8rjN9p2NkFcs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UkLa3/cWwH4+9HPhfN2n6Bwjs6HlrF8qk7dakgSRrbt6vhe7kFhfZkyp2X+jj8vsV
	 eo3Az1Bzkt8cKbadje6dkktznQCbwPs/C+CNBAcKYSohDOG6pg5BcNQvaBpO4eBGkE
	 npIvT+MZ7fJg4oK2F1vw8gzVLwvYaIkmamwNKjzhc/DBzs20SRN8+PF9lMy7W68lGu
	 UG8550PmnV5x3lvxxi6zl82/ioxh4afCBsp35X0CKvn91xP7t+gmwiWCwxOP0r4kqX
	 ZtYbx8WxRfKuoQ4KT1inuwrsQzz5WSxgAXiOMc7KACUUEuWyJyrpl5zxKSDLB/NwQu
	 lJ0MsT7xPHCiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CA51530C5;
	Sat, 12 Dec 2026 21:38:23 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC net-next v4 0/8] net: dsa: mt7530: support the switch
 integrated in MT7620A/N
Date: Sat, 12 Dec 2026 21:38:17 +0000
Message-Id: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42S3WobMRCFX8XsdWU0o39TSqGQB8htyYVWGsUq3
 d10pZiU4HePdpPUjltwL6UZfXPOGT13heZMpdttnruZDrnkaWwH+WnThb0f74nl2M4dctSA3LK
 hGo2cxeLZnAKLs0+V/alKxKSsFcIl6hrjYaaUn1b+9+725ttyN1JlIz3V7u61oTz2PyjUZcpS3
 udSp/n3qugA68P/HH4AxhlxTzygcRz6r/eDzz+3YRrWWQc8owG/RsNGA5sCD8b1katLmjinwTW
 aaLTEIXKunbLmA+34GsRMvx7bAupbXL0vxFp9yHW3sag09yaQitEIz8Eq3QMASrKQotWWTJ+UX
 BIcqBS/bm63+fymwL3re4iDZ8sKPhrtiVOUqbWYeJL2Zd2hr2G/wig5QRSBK+eTlsLGpZ2UsCo
 moZGcNoqC/ksEGKedlsYolFtEgUaYLXALiM5JVAalNCj0xeR/GDkFTXVP82JkSftkRjYzLpggQ
 SU0Nl1Hnv5VmUIe03RBBAaMhIjBok7WqXPi3fH4An6ncpVDAwAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797111502; l=6365;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=tapliZxyBfYZddR6H4/c0raQHOeSCzSREOQ+y+/ULBw=;
 b=9rOgdwFE4Q1XHEgo/U6bLLuRSHUT6BbKfdiEmMBOOzIANtEHOwDnmKPqT5ICOnBBo9mtQ0AZs
 S4MtgcKxCwEBpw0dr3OyD48mcVcP4i8PmsuLrT4CyAhhoe+gAhxHN8M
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

The shared MT7530 changes cover MAC and MDIO operations, register and
frame format differences and per-chip counters. Feedback on the split
and the interface between the tagger and the conduit would be welcome.

Apply the PDMA fixes [1], the required clocks fix [2] and the probe
cleanup fix [3] to net-next at 82560a7ce5dd. Then apply the MT7620
Ethernet RFC v4 [4] and SoC information patch [5] before this series.

I built the affected objects with W=1 and KCFLAGS=-Werror on
little-endian MIPS, arm64 and x86. Both the MT7530 and Ethernet
bindings and examples passed dt_binding_check. I also built a MIPS
kernel with the platform and WE826-T2 board patches and checked the
board DTB against both bindings.

I booted this series from RAM on a WE826-T2 (MT7620A rev 2 ECO 6)
with the platform and board patches. All five embedded PHYs bound
to the driver. WAN and LAN1 negotiated 100 Mb/s full duplex and
passed IPv4 traffic in both directions. Broadcast ARP requests from
each standalone port appeared only on its own external link. LAN1
recovered after a down/up cycle.

With VLAN filtering enabled, the switch learned both peer addresses
in VLAN 100. Moving LAN1 to VLAN 101 isolated the ports in both
directions. After moving it back, the first four pings passed, then
100 of 100 pings passed in each direction.

OpenAI Codex (GPT-6) assisted with the driver integration, series
preparation and testing.

[1] https://lore.kernel.org/r/20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com
[2] https://lore.kernel.org/r/20261205172152.3142989-8-hjf3108@gmail.com
[3] https://lore.kernel.org/r/179696477524.2232737.1081229942572447236@gmail.com
[4] https://lore.kernel.org/r/20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com
[5] https://lore.kernel.org/r/20261208-mt7620-socinfo-rfc-20261208-v1-1-e33dc826f895@gmail.com

---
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
base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
change-id: 20261208-mt7620-dsa-rfc-draft-20261208-422f588339fe
prerequisite-message-id: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
prerequisite-patch-id: efc6e57c5d10296fe37ff4a0e75e02fdd9f4fc1a
prerequisite-patch-id: 8c2861e231267247e1c92facc4f5a886251e3fe4
prerequisite-patch-id: 95d9279c2fca034932767eb14e44e09f005e6e98
prerequisite-patch-id: ef93eed1059af6438d627de5385df362e9675ec6
prerequisite-message-id: <179696477524.2232737.1081229942572447236@gmail.com>
prerequisite-patch-id: 9cb3729316ed811c6025c3df5c192cab59912daf
prerequisite-message-id: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
prerequisite-patch-id: 79868d6aaa672a5a679ba31d6c9eb426e745df51
prerequisite-patch-id: ceac8d631bbbf584e7c84d62b7a3ef553975c21d
prerequisite-patch-id: a96d2f299753ed7629faedd63b37d3e91d418af0
prerequisite-patch-id: 06529a380842f0e199b0779263f7d5068e6a077c
prerequisite-patch-id: d598ca743611f59ff72046565d546239bbd9c4e4
prerequisite-message-id: <20261208-mt7620-socinfo-rfc-20261208-v1-1-e33dc826f895@gmail.com>
prerequisite-patch-id: 5694f4399e0ea540495bbbf6ddd467fed2e8102a

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


