Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689410;
	b=Zvw/D+ehrKlYmpnifv0uuU7SRQhC9GKmMYnD6Wy6I5EZnDKAtxEIzi6P7yiE+Oz5bRf1
	 JsOpsyrMPUOIADnSCUoQidOhWPWwUYjeUClJ4DG0V00J8CwRMfItevGk/B45cmnDWrMwN
	 fnASTNXEUKvPOVEskMF9Now54j6FgxYRqXQqoauuCUufv1RUL4+D8EXp8GYI5OPN20fxl
	 W/ZXmZGkDTwqGV36Y3NxySBrvQJYkH3vwljVc8pOwtr7PKFzyVoMVcGazjSlGPqN0rTp0
	 ii1uDV8cQJvxwb4jSMLlR0ZO1DrqVRUud8Map7pwkFu6S7x0f0mvpmYVcSMCULyZGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689410;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ydVveT/QE5E15AuZHenYtPeL7ppfl5GILLUHUmxM4gA=;
	b=MD7xGZBXaEUFRt8xCwJJnK1t2v/hDb1DRVPQ8TQzwVjPhQzisskTurt2Y8gpYwEWN6R3
	 HnUPpiYt6u3ZJZyNWX6nrEgONRGK72kx19DjCw5Oy45x/7cDKLlKBnb/hqZuk1Ohjx31R
	 oavxkrl02eZJsoRLYIFEmOVouzg43SnZ+mmjeE5RtgWQ35L+jQgOC7fKSZIt2lVIFnpRT
	 4q+H5WIJ8snODxO8bMYdqZ8faRciGqmdX7Xl0S5y6LlxOzI9ZcTWjlhZP7Hiy4veUvDHH
	 JMHXL7LY3qHvlrcJrPDgMYwjKwDVXysvyfXfkJb/VKjTulVAOg5xVg/GMijKopBVzqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC3D606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC3D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949680e6d83so350070485a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:23:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689409; x=1797294209;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ydVveT/QE5E15AuZHenYtPeL7ppfl5GILLUHUmxM4gA=;
        b=NC0sbXKmwKyFIJnQkHuMqEKYu2SBBJr4aniAk3fFgMyLp4jZ/XO2tWa2GisGFAabZM
         vzhTuOFT5lozIklotC0WfPz4mW8OQrSwlvbsoTjtIKD4yQIu65uxJTzWN6eJRrXTc2pw
         akss5zo7S++m/3t8lIhbf3QkbDPZoUW2PnUL8ncW4y8KkJMUorpPqAwIPyK9KmXGNR5Y
         /S6cHJ3Cn5jlca79xULHMMFIcuWlbwb9ql0N4Rws7xQ5wnJpreQvR4xuvnT25kAsWXHC
         BDiRnFKKWpNHme+RvLz7LYi8555hCVsh8PKbcXBRZrbwb3XESuQZXYDMNyFu1jToL1pU
         rnFg==
X-Forwarded-Encrypted: i=1; AL+hErGG+Hf4Gu3GlcrsVcCqf+m1/V5YUZEe2jIc/smeXyHwzakCFQTvRsgRgE/IG2AJxmIuf+9DFDT6/STThb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/W4D76c3m8n4n5L+Ab86Gx6IJ+QQgCj+LBKyQpZ9A8Jm0r/jeJ
	eXYN2QIf4vIImGyoA3l5Ughpk3TOUFrHtSt05CZweZTIN8YxCP87/KPy
X-Gm-Gg: AZFdTZcO+SHu/2nl5PoLBhj5O+NzL5ggTc6mfjX8yiI3YONu+z5bXjqwb23dy05aLnw
	gLWJaremPD8HOHERMzXnupyBLNjaFsVwMN1LUNAC2wrRptQmtwnBpfRw97YPvsIJL2SgV91s/yY
	tm1mb+El+v9lhJ6ZtVSYkvzk7deZBSTgAxr3WA1itbhBkkyHMLpyiZZ8vxI525X3frAhQdaSAyU
	QKjReg8yLRXQaRF0f2WM5y+RoEwa2oej2Kpp6i/EBG7nb1QEtD70d+Vtlc3WHXSvgBCNz1SSwdI
	6Rna8kMJHrEY1YfnIsqLK0JNi/T76N0Y9oPQtZUZULZLrJuCyoYvfQcAXn7i1vkxCxijZEJ3PRn
	3CQsYkspld8c5IPDinnwa57x2w3mCOhdA0t0F9WIQpmhrUInvUgpiPUXvd91LUU/GgnpRmIxu8o
	BBJM6YBtYvrX4KliwsAn1IW/zhrYcIIUtByfVMt77bLRZHqevOnDrwG8UekR++VvKpfuJl5v7aH
	lC0hMz81JcpR14gfldtbQIZfMa2YMNpvoBY6bHcg0d/mHIyEluLD38OUCJX3TxkqqC3SUtq7nP5
	2Mq9xr+g1k3RMK7yzqh4b8ORccyMvL8jiODsJJ5tT0qjswyXBczzwdTMrpvCTSq3Nl2KLZTK8YS
	D4lmSD7h2AZPiNVp2kDpNNEMfqz84giav5lB1sOP1kNZr3lyLr6rPrg5T19NOVepim6z2yz0ilG
	zyHkdqIHrE0GPjURDG/tO02Z0=
X-Received: by 2002:a05:620a:4606:b0:949:a254:706a with SMTP id af79cd13be357-94a827d7337mr2046744685a.14.1796689408709;
        Mon, 07 Dec 2026 16:23:28 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:23:28 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v3 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Mon, 07 Dec 2026 19:23:19 -0500
Message-Id: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/12NQQ6CMBBFr0K6tmamhKa48h7GRSlTqRAgFCuEc
 HehbpTlz8x7b2GeBkeeXZKFDRScd127jfSUMFPp9kHcldtmAoRERMkJAYD31dy4tuZ5mRljclV
 om7ON6Qeyboq+G3Pvhrc0jez+vfhX8SQz7rr9t3J+7IY5pgNGIlYE4KESkAMXSNKiUSg1XEdqt
 K7PJYUoD+IXT4+42HDQyirIMEtl+oev6/oBvR2TFAYBAAA=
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
with -EINVAL. Wake-on-LAN can't be enabled on these boards, as the PCI
function can't wake the system, so suspend with WoL and PCI error
recovery were not tested.

---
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
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 141 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 369 ++++++++++++++++++++-
 8 files changed, 641 insertions(+), 20 deletions(-)
---
base-commit: 2c78a44e7cc8b2a45634d0979d8472d55fc8dc3f
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

