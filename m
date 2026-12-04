Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382411;
	b=k/gWWz9iUAOBKnnScGi0AAhG5xkwFp0hjwT+cJBNlCFmx1btb/MNKGI5ut1kWFs3+sF8
	 G0wYJPdMf3qKQ3vlY6WKskA/xk6PvoxLAX7ApLbVa0/Z2BRdmq/d/nl4Ut6eXurZ4oabE
	 swjrXQmf06VvHR0jzL3fJlmku3J5WFsIMx62WrDmoPgjG++XmlUQWtuEZe3HQGYnMdHKh
	 CwcnMMVWytYiIZgvZONOecxffWJIhZLKjl90RDtd+1dqqxI1QTbHEbCMvHt750XgnyF0Q
	 daLIbt5EQKJtFmEFNsS+0WHJG5PpmUVvNxqGR0Ci16Cmt4tsERpqmuNg9vJ67IPm0JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382411;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=2E0s/HxsrMhLBwZAibFEQ2//Wyh8mHVot/nuWXTaOr4=;
	b=tFxDvMUvbnhKHLXFWP4iKeKPXovPI/k43jfwfMqUP1WGFcPxOqNnAyNIbX8HRz89IsF7
	 XNa5aSj7RIfe3W9WNEjYljadlQwwn/rNY8Zj1yNApw0Knqr8rCeFe5I0ihq4l/rWcOm5Q
	 rNliRCiG6m5juXJDNjl7Ojs+CPq9umBPklzd+XkLdpcoDIecX4Yr7pqZHJQndaAF4d7kH
	 Ff8Pq8PIs1VPmZBenkllrNmdeqtSUzbVdDsaYjIBUsDAYmerPGCbT47TLNaEyCuv8F9wh
	 Ic7pxLW7t7WAGsMQ+IH62pWzOIxnGzqbO7jrcHXwGoGVhD0nyfttvI/dGIUTHxQs0Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TLTZKgXX;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05D9606A333;
	Fri,  4 Dec 2026 11:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05D9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TLTZKgXX
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B3A4A4E4185D;
	Fri,  4 Dec 2026 11:06:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6C58F6088A;
	Fri,  4 Dec 2026 11:06:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E2E6E11EA187F;
	Fri, 04 Dec 2026 12:06:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796382402; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=2E0s/HxsrMhLBwZAibFEQ2//Wyh8mHVot/nuWXTaOr4=;
	b=TLTZKgXXcoNSgz5RbGb/U6chjY3o3ksJx5heHbDtmQ8CtCx768MpYr0yYPnt1SB/9KDfSC
	KXwOpd09JPSTCHlTmu788Qmxe1nUYnVZkRGGMtn4m5F5uOG1ugVMytxMg03HbIO8olXWbh
	Ljp2AEif3KcMTp3Kb/uV/vr8I3nZFcQ01PDBOJTkfPuQcyJz9Vf0X2nBg3IuaGqiQ41yU7
	XSn2HjZltvy54f4wiP3rSYN1x5NfB4FZgtfT6j6kTpN7bTSCy2U2hw9hI0h20hti1eUIaY
	fNjkP9gAuAUOoI89An8gosJcU0jVUIxAmc1guUlTL97kEODHlx6HiFdTjhg2nA==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: davem@davemloft.net,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Heiner Kallweit <hkallweit1@gmail.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	thomas.petazzoni@bootlin.com,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Christophe Leroy <christophe.leroy@csgroup.eu>,
	Herve Codina <herve.codina@bootlin.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	=?UTF-8?q?K=C3=B6ry=20Maincent?= <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	=?UTF-8?q?Nicol=C3=B2=20Veronese?= <nicveronese@gmail.com>,
	Simon Horman <horms@kernel.org>,
	marcin.s.wojtas@gmail.com,
	Daniel Golle <daniel@makrotopia.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Frank Wunderlich <frank.wunderlich@linux.dev>,
	Pietro Ameruoso <p.ameruoso@live.it>,
	Aleksei Sviridkin <f@lex.la>
Subject: [PATCH net-next 00/12] net: phy: Introduce MII multiplexers
Date: Fri,  4 Dec 2026 12:06:09 +0100
Message-ID: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

Hi everyone,

3 years after pitching the idea at Netdevconf Vancouver, this is V1 of a
framework to deal with multiplexed MII interfaces.

 - What we want to do:

The end-goal is to support multi-port ethernet interfaces. There are
multiple use-cases for that, the most common one is combo-port:

        /-- RJ45
MAC ---X
        \-- SFP

To achieve this, we can use several HW designs:

1 : Use a physical switch on the MII path:

           PHY
    xMII  /
MAC --- Mux
          \
	   SFP

This is what we find on Turris Omnia for instance. Here, the switch is
driven directly by the onboard electronics, it's connected to the SFP's
mod_def0 signal, and we can't switch it at all from Linux.

2 : Use a multiplexer in the SoC:

         /-- xMII -- PHY
MAC -- MUX
         \-- xMII -- SFP

This is what we have on Banana Pi R4 I believe.

3 : Use a PHY that contains a Mux:

    xMII   /---SFP
MAC ---- PHY
           \-- RJ45

This is what we have on Machhiatobin for example.

- What we do here:

To make this "digestable" (well, it's already 12 patches, here goes my
netdev budget), this series adds the easiest case: The first one.

This allows adding the core mux infrastructure, the bindings, a small
driver and demonstrating that on upstream supported HW. Because the HW
does the switching, this series does NOT include the logic to drive a
mux from userspace. This will come later.

With this series, we can now use both WAN ports on omnia :)

 - What we don't do here, but will do next:

Next step is to add some uAPI path to drive that, this will be done with
the phy_port API. end users don't care about the HW design, they want to
select the port to use, and phy_port represents them already.

The example for that will be mcbin.

Finally, we'll add driveable MII muxes (for bpi r4 and others).

This was tested on Omnia.

Note that patch 12 should likely go through the mvebu tree.

Thanks,

Maxime



Maxime Chevallier (12):
  dt-bindings: net: Add Ethernet MII multiplexers
  net: phy: Introduce phy_mux, a MII multiplexer representation
  net: phy: Don't create the sysfs links for PHYs behind a mux
  net: phy: phy_mux: Allow attaching a mux to a net_device
  net: phy: phy_mux: Add port selection logic
  net: phy: phy_mux: Support SFP cage ports
  net: phylink: Factor out phylink_clear_phydev()
  net: phy: phy_mux: Add phy_mux_set_mac_managed_pm()
  net: phylink: Support PHYs reached through a phy_mux
  net: phylink: Support an SFP cage behind a phy_mux
  net: phy: mux: Add the mii-mux-auto driver
  ARM: dts: turris-omnia: Describe the WAN port multiplexer

 .../bindings/net/ethernet-controller.yaml     |   6 +
 .../devicetree/bindings/net/mii-mux-auto.yaml |  89 +++
 .../devicetree/bindings/net/mii-mux.yaml      |  74 ++
 MAINTAINERS                                   |   9 +
 .../dts/marvell/armada-385-turris-omnia.dts   |  29 +-
 drivers/net/phy/Kconfig                       |  10 +
 drivers/net/phy/Makefile                      |   2 +
 drivers/net/phy/mux/Kconfig                   |  18 +
 drivers/net/phy/mux/Makefile                  |   3 +
 drivers/net/phy/mux/mii_mux_auto.c            |  99 +++
 drivers/net/phy/phy_device.c                  |   3 +-
 drivers/net/phy/phy_mux.c                     | 698 ++++++++++++++++++
 drivers/net/phy/phylink.c                     | 264 ++++++-
 include/linux/phy.h                           |   3 +
 include/linux/phy_mux.h                       | 147 ++++
 15 files changed, 1423 insertions(+), 31 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/mii-mux-auto.yaml
 create mode 100644 Documentation/devicetree/bindings/net/mii-mux.yaml
 create mode 100644 drivers/net/phy/mux/Kconfig
 create mode 100644 drivers/net/phy/mux/Makefile
 create mode 100644 drivers/net/phy/mux/mii_mux_auto.c
 create mode 100644 drivers/net/phy/phy_mux.c
 create mode 100644 include/linux/phy_mux.h

-- 
2.56.1

