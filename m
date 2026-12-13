Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121088;
	b=LtxwV8DdhFkJF/r0LX0Nd45IvGwrcToduoRkWbeV8mMQAiLjEi8e55i2zoXrtwlVdXXB
	 JcSBbfdfj3kAcBKJgnTfqr3ttIzlDu0Je4DJBjtfUInz3kTYn5/yLxf2aGpw+L6c8hEr0
	 dxzoR/akBRVG6eXVZgLvJVHcTVqvACSrz83+7Uyb5HmJzhcydDfGPB2xnYXc7HoRvSGkq
	 B4RIdumAIpMJBXYLMlCG7MwLCYBVUxOeeTjTNWQHudo37Yhj1NyCiUaM93l3D4Yny6Aso
	 gjO/lQCX7TPIdoVsuuRHQ72/W4LQna/OvsxxncBFwiV/lmF7hfkEP+IHVMmA3cmFgqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121088;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vhJP1dg88v6LEzECK6pvZgy7h7fhhHj40poY/pCDVxk=;
	b=SHQXFKmvUjm7j87hnd9OSMSHyztFHc749OtiHAZ3fFSzqSSkMsmRNHyw+cxMrYhjkrGF
	 xYxj8e2UTZltIfrSUX+QADE4nGiMGmfHWVqZLe0MVYMv2IVjgTmA/NxtZZJnPv5b1muAX
	 YwkGm/5oK5UxmZgNWGwZxU1iYUBueKhqwa2H0DmsrFlA3i2cAdSY1OlHJI/kUug77vHdJ
	 V8+fLenAew/4lM/XBeJcOLth93+OUgYfsAM9cNNQ2L2Rm6s2cKj/KPgT+wGVUER2saZjK
	 CNiXEK7FUOJtvlHtv+BQUFutJRU3/Uga7t8ee/4d6ovuTIgdRIXYkqFh1aPpxT//pbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDQs5O9d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DB4606A325;
	Sun, 13 Dec 2026 00:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDQs5O9d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797121087;
	b=JLinuNZZ/HU1Uc89w6IBzDeDkEUBYJt0dcESwWk+Kw6Q5PYM6ivpbziBgpAjtD/vhM7/
	 ajWcJyyPYOIVgH48/HprVipt+xSpgK+F5NUxfaDCBalIckLXtCfOI+DIlAHW484kfP2LZ
	 R7bE4U/BqKD+PbV+cG00Ci6tNopwT7Fwm7UnY35CTm0kRrseRy4nkXfKGFYgewj+hEoqV
	 tImSF0dGHvjdCYLenZkrrw/8ixk4I983sDlN1I6FbWPujB4OI7URZxNA2V1XN8zaMj2cr
	 KKtUUXXSGe3J0EEW746HGJAQfEqZVza6SvSHeDTn8dO6kR/LFWv6XQx9pP/U4WuiD3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797121087;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vhJP1dg88v6LEzECK6pvZgy7h7fhhHj40poY/pCDVxk=;
	b=X+Lc2wn2UxM3UqSnpY3uoNsEjOQ/y6BkGTOWaPD0TCUaj12EPQpy+FJ5O0Oy0+v6ngm4
	 Syrz7N0ODLw9OhZhld+rO4NFhruKsDqxxs8DOfDcooL8NTZe7tmhQAQjp3G3P/n7J2VqM
	 WetO+i0WYdd41iL06bU5u77BtrrhkazjbQAiF8+XkbN3kH5+S1+E2+mib4oqIIfD5aXJ3
	 Hbz7pGUs8NhBTCrO/Zxwabj1DgAS67eOdDvbCaJfL7QwByEwNOolJqdGwgjARgDSuyHG+
	 rxSYsBJrGs6rcA8NYiVJDtB3OyKzFypfWyj5IOD3w3vJv+iL3fycEWnl4rpOBWUloTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 28BCA1F01562;
	Sun, 13 Dec 2026 00:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121087;
	bh=vhJP1dg88v6LEzECK6pvZgy7h7fhhHj40poY/pCDVxk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KDQs5O9dv2bB0fxPl8q/PCkFelO3j+oOW+OKb4gsxRXt1q9aAX11z7KE1iAH/V3r4
	 uxoypsDuoCyWnVhmjQbVQIOdksSBlWTIjxzCkzj27fRQOWzUkJJ9USKFJb8BJy9iVl
	 8i4iEmP4vKGMKQhIU0AQrnZmIE9YUynTSNNNAgT2L+Kmwydt626g5kvQyuSa4YHrg3
	 Jo/BB9Yzzz1O4jiRjEOZZT0Phw4JTVA/RPCl7ewnoyDYKjhp40h6lZtFSu5D98EYgo
	 B+79F1BqrZZtyfyY1R4tFORddCnLM3WVjdOhYSiuUOy4YdTowc6Z8FfeC4N2Q5VGS8
	 +t1/xQZVwVurA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A84735313E;
	Sun, 13 Dec 2026 00:18:06 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC net-next v5 0/6] net: ethernet: mtk_eth_soc: add
 support for the MT7620A/N frame engine
Date: Sun, 13 Dec 2026 00:17:56 +0000
Message-Id: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42SzU4rMQyFX6WaNali58dJhdCVrnQfgC1ikUkcO
 ohpe2dCBUJ9dzIDQkNZlKVj+7N9Tt6akYeOx2azemsGPnZjt9/VwFytmrgNuwcWXapxgxItoHS
 iL2RRCi5bHnZcxJCj+Eq64Egqoy1701TEYeDcvcz4u+b239/pbWra8Utp7j8Kxuf2kWOZhkzpb
 TeW/fA6L3SEufF3s48gpNC61WggWbbpz0Mfuqd13PfzqCMuYf4CDCuMCXQEZ1RKdA5TCxjICzB
 VYdkrNJ4MeBnOYXoJgwswXWE+UtRgMpLLS9jpQ9KB/z9XJ8un8G0YWdR835XNyqGxMlBkU69SQ
 db7bAsAqNlBTs46pjYbPXnR8ziG+QtsVtfnwh1SH8S03nfRWpacdK4ltHDgZv4NocTtDOOqBnM
 CaXzIViuXpnI2ypmUlUX2lgxH+2MJIG+91UQG9RpRISlag3SA6H11nlBrQmWXk+9Pp3cFmvmD5
 wIAAA==
X-Change-ID: 20261208-mt7620-ethernet-rfc-20261208-8a8703546e95
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>, Sean Wang <sean.wang@mediatek.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Nelson Chang <nelson.chang@mediatek.com>, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797121085; l=5421;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=9FYcnap/eGRpIrVZ/sCZE/mrpXuhwiAiXv2d0YuXY/k=;
 b=X5xo7mEEs3xA3eUYzaKphcCpwNvmr8pTa/MzXXHuY3mQxoW2D+gAopnPeAdXudrZmLatqd/7d
 e7Wg7zffm2wCPpk2RMAYrDUxlx3gFwvzdX0JR0G+1SzLQ7HURSi9CC3
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

The MT7620A/N frame engine uses legacy PDMA descriptors and a single
internal link to the switch. The first three patches address issues in
the shared driver. The last three add the binding, the frame engine
and CPU GDM1 statistics. MT7620 does not use WED, HW LRO or multiple
MACs. I would appreciate feedback on splitting out the shared fixes
and on the teardown ordering on systems with WED clients.

The base is net-next 82560a7ce5dd with the three PDMA fixes [1], the
required-clock mask fix [2] from the RT3883 series and the MAC probe
cleanup [3], in that order. Patch 2 touches the probe paths changed
by [2] and [3], and patch 3 builds on [3].

I booted this series from RAM on a ZBT WE826-T2 (MT7620A rev 2 ECO 6)
with the board patches, SoC support and DSA RFC v4 [4]. LAN1 and WAN
passed bidirectional traffic with RX checksumming off and on. For
each setting the UDP socket received all three valid IPv4 datagrams
and none of the three with a bad checksum. The netdev rx-csum-bad
counter increased by three each time. Repeated ethtool -S reads
returned the switch CPU port counters. The MAC counters remained
stable while the interface was down. A separate diagnostic build
confirmed the RX checksum decision before GRO on the same board.

I unbound the switch, then unbound and rebound the Ethernet driver
with the conduit up and down. Both ports worked after rebinding.
Bridge forwarding, FDB learning and VLAN isolation passed. This board
cannot exercise the shared DMA teardown across multiple MACs, WED
or HW LRO. I did not run kernel selftests.

OpenAI Codex (GPT-6) helped trace the review findings, implement
the driver changes, prepare the commit messages and run the tests.

[1] https://patchwork.kernel.org/series/1237192/
[2] https://lore.kernel.org/r/20261205172152.3142989-8-hjf3108@gmail.com
[3] https://lore.kernel.org/r/179696477524.2232737.1081229942572447236@gmail.com
[4] https://patchwork.kernel.org/series/1241446/

---
Changes in v5:
- Keep RX checksumming enabled for programmed HW LRO flows and check
  the active features before adding a rule.
- Serialize WED hardware lookup with teardown. Publish WED after all
  MACs have registered.
- Unregister all MACs as a group before releasing the IRQs and NAPI.
- Report checksum errors through netdev qstats (rx-csum-bad).
- Describe how the issues were found and what was tested. The LRO,
  WED, multi-MAC and statistics changes follow Sashiko's review.
- Link to v4: https://patch.msgid.link/20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com

Changes in v4:
- Rebase on current net-next and describe the public prerequisites.
- Use Alex Guo's posted v2 probe cleanup.
- Include the RX checksum feature check and MAC teardown before the
  binding and MT7620 support. Disable and drain the monitor and reset
  workers before unregistering the MACs.
- Link to v3: https://lore.kernel.org/r/20261210-mt7620-ethernet-rfc-20261208-v3-0-f9325975190a@gmail.com

Changes in v3:
- Constrain the interrupt name and rule out unrelated MT7620 resources.
- Use the integrated-switch phylink ops and avoid the NETSYS status
  register on RX. Use the zero-initialized PDMA TX destination.
- Balance clocks and runtime PM on probe failure. Preserve DMA mappings
  until reset succeeds and program the three-bit GDMA1 destination.
- Use standard link and MAC statistics. Keep only the checksum error
  count private and serve statistics readers from the cached totals.
- Link to v2: https://patch.msgid.link/20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com

Changes in v2:
- Use maxItems: 1 for MT7620 reset-names. The common list already
  specifies "fe" in the first position (Conor Dooley).
- Shorten two comments and wrap the maximum RX length call to address
  the netdev checkpatch warnings.
- Link to v1: https://patch.msgid.link/20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com

---
Gleb Pesin (6):
      net: ethernet: mtk_eth_soc: honour the RX checksum feature flag
      net: ethernet: mtk_wed: serialize hardware lookup with teardown
      net: ethernet: mtk_eth_soc: unregister the MACs together on removal
      dt-bindings: net: mediatek,net: add the MT7620 frame engine
      net: ethernet: mtk_eth_soc: add the MT7620A/N frame engine
      net: ethernet: mtk_eth_soc: report MT7620 CPU GDM1 statistics

 .../devicetree/bindings/net/mediatek,net.yaml      |  55 ++-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        | 545 +++++++++++++++++----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h        |   9 +
 drivers/net/ethernet/mediatek/mtk_wed.c            |  11 +-
 4 files changed, 512 insertions(+), 108 deletions(-)
---
base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
change-id: 20261208-mt7620-ethernet-rfc-20261208-8a8703546e95
prerequisite-message-id: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
prerequisite-patch-id: efc6e57c5d10296fe37ff4a0e75e02fdd9f4fc1a
prerequisite-patch-id: 8c2861e231267247e1c92facc4f5a886251e3fe4
prerequisite-patch-id: 95d9279c2fca034932767eb14e44e09f005e6e98
prerequisite-patch-id: ef93eed1059af6438d627de5385df362e9675ec6
prerequisite-message-id: <179696477524.2232737.1081229942572447236@gmail.com>
prerequisite-patch-id: 9cb3729316ed811c6025c3df5c192cab59912daf

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


