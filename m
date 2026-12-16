Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405747;
	b=MJRUhlEXswKICP3rN5LeOO/wySkKbUKPH4XjPbRt3Fq6jiXj5enHAPcFK5Y1L7mmE6MA
	 ibDUs14bjziIwu297HpIT7mYsueUOb6+HjfJueP2mFwOpcol5hISX9sQm4x3Vmmatyw18
	 L61iUQZ2poJ2thckABcWpDmqZvxpkSr+n936i6yH0UfxblX4c12v65KtGN8dQ4tpnfuwX
	 pT9LU9Cjii2y+QCCHLjfeaD9oW5IQwYzL0vF6C4lhvkkKGs3rFEa+3sRzhxgpSr8bG4xw
	 G+D9rGkgE/+R+GncPSr3ezYj1ctLSvDjnPP73VaidEo8CJzkouqiqqaYucTa5413Z1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405747;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KtMFsiYa4uL84cWcTJOKREX9ox/NyMQv2mJ4Sh0TH7E=;
	b=e9Af7ec8WQDyy1ZlSKAZkUFihvh/sLMThErcVOeGK8lEFYxHP1uu36AOYnzxjURAjitj
	 kM/ZtqnfdIZneaUSBGjF1hoGhmAm1Qc75/mlCVmldLuQBNi1REr5+Mf9HhSikjvBnrbmh
	 W2EUUPsaKP2/RhogXYMIUMfT4d/Jjx9a0TYTOxLAYgunXEi91vzQg5Fkh/LxmqNoZd1yi
	 /Z7ME+30QPwP8fx68gp3/Q+st1Xat6uCzhjOilnlFiD9Qp6iCGhhqH4IRDQf5cejTNek6
	 BQqFr02uyOjTvbTswlmj+9QLQfGqjC6qFgg1mB73Zhv/ukndIskZVmMtsU9zuV8wpmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15D5606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15D5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-91c1f548f87so19120976d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:22:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405746; x=1798010546;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KtMFsiYa4uL84cWcTJOKREX9ox/NyMQv2mJ4Sh0TH7E=;
        b=mU8ABp14lp9Ex11Wb58DIaMKJnP52obqodTx3cK0z+EDZesVBjUakz3NYmVXAZKQqs
         mrGoTRtis5uB6xxzEpH5Wk/4fGO1a725cpE4R1eW3XzuMMOop9WILis/IJvlyWkv1h28
         TP+AStxlAtSacbuaw56Ksu9IczxU58YD02sybZmk7kBEVViXoo+Js3dRQnHVGKIHi7Ov
         nl0H7Q6kpa3M1gEOHxxaTMMq+IQUxQHvDSNd408qXqYoBL0TdNerVKr+nZQlH3WZRdrf
         5PM/g8htAXecdhmyfohEHMGHM8lj5g9gFk6fu2FP4fQZhr+PwZ8Gt8u796mGaCg1KpA8
         ce6Q==
X-Forwarded-Encrypted: i=1; AL+hErHegvebvwH/yFPxgoBn7gArcH7NupPfTXL1UuvP3tSCKbTgwkwb/TW06PmijMJ2aHtxtGZbNU7x7RHmjW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc73JC9q8glmxzs2nCHSIPImSQvU7paoqxDFxZgLAPW2h1tdUN
	rHnGJwgFM4Mau7ZagnwlziPWgTTYPEGenzR18G8mjIWGLfDxtexjwIA1
X-Gm-Gg: AZFdTZf2NCEQv7asZb5I+Lf/WoX7hJTgtXPig06erFbQ8GT3A+DaYBk9BS+pBboHJLG
	Dro5ZqnyDMDB5CiOTKa+1MasHEyHmL7uo2SrGRJXrVnK9ZcZTYlBStNWLS1laLm1y5xcJntgq6v
	4fIx3C7Y1u1O6kf6+nELC7lPI5TNFIflnqlQgdgXbyJdurx2kQDyLUieh8J77BA8qSc8/dVMn8N
	bNh25nfSw2KZuPEnvRcrthK6+Kg/UgiIQkwXeakkXw/wsElWnJ+w0FnOe/s38MBN0TpSvWUT5fb
	QlLtDeINUfIdUAafZmdGMtKHEv6c+e6Olth6VZBb3KXrxdwu7NkqQosbgtZ5v/L7XOxU74Vl14w
	k5mqQ/Sf3u1Ep64z8vRKWmX6D7dg5OrmKpCADwiZyMGTdvBz2aUkZ0Jl///gUxJVcGtVGITf3Lo
	wKvna6uQtfYQ7u7mLklcC967qrRkj5hIVgv7uN/VXFsxUjMuw5MZB81LZQvfrKllQy4ZpUzGF7n
	Jrti5+0dfCvyzl1rnlFTjavrAYH1/9cQCMnilEsF5pHqe5GKVUJ4dPwhJLBmratvNjqS6pngFmc
	zK/OmtUB5ez1WIDbM43HKMB8H81FZ7ppyx3MMY89JMGY3vyCOifXd9wLCqXQY/bAqCUVMBAOpxs
	ie6T06cFOeQESMm28V0dhnF1jnhDwbBFiK9LK5B/cmdDPJ8vgcxKh12uBk2QEoKgdt2MDn+gCuI
	AB5EgXY0DR7fSMszcZJTSUbrYYK5Re5aGqgmcXG1qY5zBUjA==
X-Received: by 2002:a05:6214:3f92:b0:90e:96a9:4c5d with SMTP id 6a1803df08f44-924368034c3mr27551636d6.15.1797405745619;
        Tue, 15 Dec 2026 23:22:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:25 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v5 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Wed, 16 Dec 2026 02:22:20 -0500
Message-Id: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNQW7DIBAF0KtErEs1AwZDVr1H1QXGQ01jOZFxa
 aLIdy+hG9dZfs28/+8s0RwpsePhzmbKMcXzVIJ6OTA/uOmTeOxLZgKERkTNCQGAX4bbGKcTt73
 y3lvTuWBZMZeZQrzWvncWf0Y+0XVhH3+X9N19kV8edY/fIablPN/qdMYq6ooA3K1k5MAFkg7oD
 WoHbwuNzp1ee8q1PIstl3suCgdnggGFSmr5xOWWt3suC/fWttoLaNqufeLNhiPseVO4aaxz4KA
 LSvzj67r+AnRYHVKEAQAA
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
VLAN changes, in a kernel without lockdep. v5 ran again on the RTL8211E
board with lockdep and the hung task detector, without warnings: six
suspend/resume cycles through pm_test (devices), after which the link
came back and carried 1G traffic. Wake-on-LAN can't be enabled on these
boards, as the PCI function can't wake the system, so suspend
with WoL and PCI error recovery were not tested.

---
Changes in v5:
- 2/4: READ_ONCE() for link_speed in e1000_set_itr() and
  tx_timeout_factor in e1000_clean_tx_irq() (Sashiko)
- 3/4: hold the PHY's lock around phy_init_hw() on resume, so its
  interrupt handler can't run during the reset (Sashiko)
- 3/4: FIELD_PREP() for the MDIO command fields instead of the u32
  casts (Andrew)
- Link to v4: https://patch.msgid.link/20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev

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
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 398 +++++++++++++++++++--
 8 files changed, 664 insertions(+), 27 deletions(-)
---
base-commit: 7a58d2a78dcc87d7cf728cd4e6c11cd25db2c6ef
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

