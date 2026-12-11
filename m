Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951272;
	b=Nzy1r0T8Kvs3dDTgQHDLj1rT6kJzfLvDqTeYIZ5neeH/OW4i/rfRUYXw3QCU9qwkJ26o
	 r9tN7vXsREKXw+MZAGKtIbA80FjIh09EsE+jIGTuTR6VqaM1MdlubJcn6NwUw4yGT+IU5
	 Uy5h/6w5u+z4dDlGb1tTZWUMReUQ620QOAqHtuf+JmNCNjzPJa2j+iPiROjMq9BKrzaRi
	 sdB5tnfAZzAx/rkFCH4KE/wTxh7mawWvP4AuR+2mBokmzYhZ023PppR0kbeO2bWfWnhmh
	 43GP81UpNdYKY/myojR2PesYT56AakYdWYnUHQ+QoKAZ+YwzFFloIc60InC67yVi2JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951272;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=oIEjPmUYb7cE7YvJenbXoXyTmj1PEu69M/Ff91aBfaw=;
	b=CorQCLU3kJRHca+3ofhbnPI4G18Bfr+6ylNKsumckYTkf9D77SgdA3w4yrihi1AV5dQj
	 4qA5xguHO8ZgYO7377arQaCXYmybpNEfct5iD1uClheHTuUlVKbbEadETXJewWQYdPuR3
	 tel4cTu9tnsUvaPAq9iU/aypSc/CjClFmosT5vEBLKDZ7o9Umg+2Cj+3f/8+G/lZoGmZJ
	 eSGKE1SHOImsxxLVlJK//7jaVxmM/CTDJLNSX205lCw5nWwgwdelZMFpmkAuvDZ1LGnBv
	 djhfD2Yyc8h46LyoQhjezU25E7EPprLlid4W0qqnJtWPNuP9J4YfX1NldYkafbLxFPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C036606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C036606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b335eeb340so4595567b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951271; x=1797556071;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oIEjPmUYb7cE7YvJenbXoXyTmj1PEu69M/Ff91aBfaw=;
        b=bhCZsB58LN7ALC/8slXHgXFfWm5Zqo4EeVaDQ+Q7IQc6OLrrcDeDLNP+QzD99BsRRY
         +yTw1+RAKBpZBTqwygCb2FSXKtZ/ZY0V6CFKR08zklzJlr8/jqoCHE44ytQRI4RxDHGQ
         CaaxYwm38VL9RGLNnTbPsdHgLk5jAogZ7EC1nZ9+qmrZQJpNrlkxm5vEX4qRDYa9ZIv1
         MF0CO9NdMLFHBC1bFtH5WFQWcx5sotxlFgasukkzASADfj5UfcjdvMhiZk7izBqUvwsL
         chp9pqlDeOkvd4NpRzHKmSeXwWFzHe7hdc9jII8ANIV+dlzFZ8BjMjqlZyxSxwKUnZ+n
         Oudg==
X-Forwarded-Encrypted: i=1; AL+hErE2SnQJi/t0hDO2gwhs24Gub8vkfxEWKmS31D9qGCivPhG4cBlMyuvj67Jgy4i8CjvY8d3VfBHkg1aysdM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PG2YQqjHZRpC+e7Vf1o7l9+HVtCDyO8z/HX1jh5W6AB/snll0
	dc9MAqqSkPe5VRa+A7PubVr67ovlz0i745S0L3e7a8+nJgFBBP19EbTk
X-Gm-Gg: AZFdTZdr2oh1M33aAofpyxt7RhRC/G2mHu6nSUnkxr2LjSsOJD7A1DXOhQsV9xa3+gl
	8datVydNxgsCI7QpuQzxlBv8MRQ24BxR4TjnOr+bdmS+CNHYl6vIW6ko4HUSuW8ihLwedVzu2xw
	0ruE3GlsLTJm9NHnVPwoDjz1YIbe8NHzmwYwxT3tbwL/jiQq6oq+d2vPIc3XhpENNMbpM/W2WyR
	PfRt/cQ5bzzoLqvUy0UjscGbuMxytGddPZv0TwVNkaLnDr1TETs+g4dV+H+gs9qJ7cDNXqzFi8M
	GFwwm5RqVrEbf7NAtEvM03Sd8kGfBX7P//qqLXevWfH+57u/izWxz3I7R4FTuIT0FCjVRoSDuag
	dVwTg3lbMnJ2al+uL8FKJo/6fKFtl2/D+Q2noewRJFGyKFzlMRs5322L0EY8f9Km9JYO0NtND8p
	ENK0sEdpsB/iJG2nQ2EfJwsziSeWaZtPD+ieh1UE416RjRL7AXRuutc3Wl/rkr/hp9GRFkhH0gg
	QLaDhDPQAmRsa3hXRpcXYpJ2KSOZW/KQE/u9RPQeA94b5hlhtsO6ncox+4095Nn3Fyup/Jp7TFA
	sPapMxo3otmINBnEAdobEjCcNa72JTQ+mCryqQbffmnShbCGSl9b7xl3fMvTe8yOh3yNC4vMova
	2rg682Jdrbudvl+QxEXwMXC+T5563cBkkjdhfTXZlxW8IvshC/v19lW3419We3i0tuIAYQMXVFb
	oFGUELvhN7xGqWDE9/ZlmLjV55
X-Received: by 2002:a05:690c:c057:b0:8b5:6583:a09f with SMTP id 00721157ae682-8b75eb2cbcemr3654257b3.100.1796951271213;
        Thu, 10 Dec 2026 17:07:51 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:50 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v4 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Thu, 10 Dec 2026 20:07:46 -0500
Message-Id: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNQQ6CMBAF0KuYrq2ZaaVQV97DuChlkCpBQ7FKC
 He31o3i8mfm/T8xT70jz3arifUUnHfXLobtesVsY7oTcVfFzAQIhYiKEwIAvzVj67oL11VmrdV
 FaWrNorn1VLtn6jsw92h5R8+BHT8Xfy/PZId33fu3cX649mOaDphEWhGAi5WAHLhAUjXaApWB/
 UCtMZdNRSGVB/HN5ZKLyMEUdQEZZlLJPy6/eb7kMnKrda6sgG1e5j98nucXgzi4xkUBAAA=
X-Change-ID: 20261116-e1000-phylink-9d5ccc98baf9
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The GbE of the Intel CE4100 family (PCI 8086:2e6e) has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
e1000 only handles a PHY it drives itself, so a MAC wired straight to a
switch port fails to probe, and a PHY on the bus never gets its own
driver.

This series lets the device tree describe the link. Patch 1 documents
the node, patch 2 hands a fixed link to phylink, patch 3 registers the
MAC's MDIO bus and attaches a PHY through phylink, and patch 4 disables
EEE, which the MAC cannot do. Without these properties the link is
handled as before; E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). v3 ran again on both with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP,
without warnings: the same tests (VLAN changes on the switch board
only), MTU changes while the PHY was read over MDIO or renegotiated the
link, and three suspend/resume cycles through pm_test (devices), after
each of which the link came back. SIOCGMIIREG for register 32 now fails
with -EINVAL. v4 passed the same tests again on both boards, except the
VLAN changes, in a kernel without lockdep. Wake-on-LAN can't be enabled
on these boards, as the PCI function can't wake the system, so suspend
with WoL and PCI error recovery were not tested.

---
Changes in v4:
- 1/4: Conor's Acked-by and Aleksandr's Reviewed-by.
- 2/4: the link callbacks store link_speed, link_duplex and
  tx_timeout_factor with WRITE_ONCE(), and e1000_update_stats() reads
  the speed and duplex once with READ_ONCE(), as the watchdog now runs
  alongside phylink (Sashiko). The lockless reads in the NAPI path
  predate this series.
- 3/4: probe sets the ethtool wol_enabled flag when the EEPROM enables
  WoL and the PCI function can wake, so phylib keeps a PHY up across
  suspend (Sashiko). Only phylib reads the flag. Resume warns if the
  PHY can't be set up again (Sashiko).
  The MDIO helpers shift the PHY address and register as u32
  (Aleksandr).
- Link to v3: https://patch.msgid.link/20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev

Changes in v3:
- 1/4: dropped "managed: false" (Krzysztof).
- 2/4: suspend, resume and PCI error resume check netif_running() and
  call phylink under one rtnl_lock() (Sashiko). phylink is stopped on
  suspend whatever the WoL setting, so a PHY's state machine doesn't
  poll MDIO in D3hot (Sashiko). phylink_up uses READ_ONCE() and
  WRITE_ONCE() (Sashiko). A failed phylink setup no longer pulses the
  PHY reset (Sashiko). open() leaves the carrier to phylink_start()
  (Maxime).
- 3/4: the MDIO accessors refuse register numbers above 31 (Sashiko). A
  failed MDIO bus registration doesn't pulse the PHY reset either.
  Resume initializes the PHY again before phylink resumes. An mdio node
  without phylink is still refused: e1000's own PHY code scans and
  resets the PHY, so the bus would have two owners.
- Link to v2: https://patch.msgid.link/20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev

Changes in v2:
- 1/4: phy-handle and mdio no longer depend on each other, and phy-mode
  also lists rmii, which the MAC has. The driver still refuses rmii with
  a phy-handle or a fixed-link, and an mdio node without either. The
  fixed-link example says the switch adds the RGMII delays (Andrew).
- 2/4: dropped the bool in struct e1000_hw that duplicated the phylink
  pointer (Maxime). phylink is destroyed after the PHY reset in remove()
  and the probe error path. The phy-mode error no longer names phylink
  (Maxime). Probe drops the carrier before registering the netdev.
  e1000_down() clears TCTL_EN under phylink_lock, and a link-up during
  a reset no longer enables TX again (Sashiko).
- 3/4: the MDIO bus is registered for an mdio node with a fixed-link
  too, and the phy-handle can point to any bus (Maxime, Andrew). An mdio
  node with neither is refused, since e1000's own PHY code would drive
  the bus too. phylink is set up before the bus.
- Link to v1: https://patch.msgid.link/20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev

---
Joseph Telaak (4):
      dt-bindings: net: add the Intel CE4100 GbE
      e1000: use phylink for a CE4100 fixed link
      e1000: attach a CE4100 PHY through phylink
      e1000: disable EEE on a CE4100 PHY under phylink

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  90 +++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |  17 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 ++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 142 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 386 +++++++++++++++++++--
 8 files changed, 654 insertions(+), 25 deletions(-)
---
base-commit: eaa70393761c84ed0860f2a13dc54836eca039d9
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

