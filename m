Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918214;
	b=O3PoVFmKOKVf1ktgk1nKXRlyf7UFYW2+GBU5fqqIE4k509XdaOGcc3tTS8SgM2nxsD5i
	 Vur8jaz+0zqULstKGfhjFQyT6U9yyZtI8FS/AHdWmd4NvZ/h62ZjB6xXA/tdHb2htYeb8
	 YdteXWNLa+FZ12E1ic3g+jiTYN7o1DB1EqoOWSR+F0u4bUBaNDdpeq5hh25+A/DmD2etw
	 AKasI82t7GgkOKdlPatTXhUpSH9MtaA6pIJ8RkE+vNnAMMCdByv4ISA+3iD5/xLf47Fcc
	 cZTHsDDPWlse8iDMm7Lh5JCfChL8KkVrM5yH0t+A2kp/hGeogatUUTgZ5F9mUdRGIaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918214;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=xUix3M7zFRodztYd+KM+TFZrmiSfjEn2O9hm47L3vvw=;
	b=LAoeIISjVDxilelsHTztNjHqFHRUVQWm+EqCmHG8gD+3N0M2GBtv9NC8hK/OSSq7eC/o
	 JPM8V7XdjFQYs7scCDfEP83OTCxW5Gr91EJM2QFjnA73zPedpbhw1XhyiKUhz5atNvut7
	 xDnJrQqgE9kHHAMbaivwlgJL949MjQDmMBHwhfSOLXsAk1VssiU/ZTJDmw7I/J9nIqO9F
	 L8LCCVkTioDR9ZRKY8dlMk3x7zUbTd1CdrYz+rJ/fE5hmLxEdHAzQ2EwvNcmsdNJZK6ys
	 oma33PGQ7mGCvSuQTIt4uHQfcD6rTPwDIaBEEk7f23DcCrebLujyUBbyPJ+WweptANw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LlWx7hDh;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E379606A31A;
	Thu, 10 Dec 2026 15:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E379606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LlWx7hDh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D41291A1A18;
	Thu, 10 Dec 2026 15:56:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5F4560861;
	Thu, 10 Dec 2026 15:56:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DF00611ED12E7;
	Thu, 10 Dec 2026 16:56:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796918205; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=xUix3M7zFRodztYd+KM+TFZrmiSfjEn2O9hm47L3vvw=;
	b=LlWx7hDhn/MNg0tI3idlLeTW3UcS8ifNyY1BybSd5qDxVuSINRiPcBrC2rt780UDVtCIWk
	QBe5BYQ7ZbxDpZ9pF4TpjayBO02Lka5MEM1nkx11V/iqW+BhSb1xTJAooRwYG5XrJ4v9sA
	QH/Ra+go94andE9HgfmxRkmxQtsh0Pyh4ezi3zSIpkNrC0LO+tTf7Q74XEfak/2XUUOnpj
	yN2dn6ksVy6lZGKFvvVIUnqwOIk3U+0oiXqUkWivItXQFONSvMMKy75BRB5CJ9lIQcwqyb
	xn7kDJ+MK4M+cnd5ESwg8semb6oTjmsccEnA8M9CPRp5g0LRKV+tObOg5wJueA==
From: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	davem@davemloft.net,
	Willem de Bruijn <willemb@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	thomas.petazzoni@bootlin.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next 0/2] selftests: drv-net: Add a EEE kselftest
Date: Thu, 10 Dec 2026 16:56:27 +0100
Message-ID: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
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

As part of the Netdev Foundation effort to increase the ethtool test
coverage, here's a first version for an EEE kselftest.

The code's already ready in patches 1 and 2, but the test logic is
described below, more readable that python code or a mix of unfinished
code and comments, let me know how this works compared to the Pause test
methodology.

As a reminder, EEE, or Energy Efficient Ethernet, is described in the
802.3 clause 78 standard, a.k.a. 802.3az . It describes the mechanism in
which 2 connected peers over BaseT can enter a low-power mode while
keeping the link established through the use of the LPI (Low Power Idle)
mode.

MAC can assert LPI after a configurable amount of time (lpi timer),
telling the PHY to send a signal to the LP, telling it that it enters
LPI. The PHY then shutsdown some of its transceiver circuitry.

When a frame needs to be sent, LPI is deasserted, the PHY sends a wake
signal to the LP, and traffic resumes.

This is a mecanism that has proven to be pretty tricky to get right in
drivers, as it involves both the MAC and the PHY. It's negotiated with
the link partner, and actually only really works if negotiated.

The ethtool API is:

 - "ethtool --show-eee" and "--set-eee" is the main API, it allows
   getting and setting

  - The supported (RO) and advertised EEE modes
  - The "eee" mode : Do we enable or disable EEE
  - The "active" status (RO) : Did we negociate and are we using EEE
  - The "tx-lpi" status: Do we assert LPI on TX or not
  - The "tx-timer": The idle time after which we assert LPI

The ML has been browsed over the past 3 years (I used an LLM to assist
in looking through that enourmous amount of data), and the common issues
found in drivers are :

 - The MAC manages its own "eee", "active" and "tx-lpi" state, instead
   of relying on phylib/phylink. This can cause weird discrepancies such
   as EEE modes being advertised while EEE is disabled.

 - LPI being enabled by default, instead of relying on the aneg result

 - Reporting the actual EEE status instead of the user intent. As with
   Pause, EEE is negotiated and the negotiation result isn't always what
   the user asks for. non-phylink drivers tend to fall into that
   category a lot.

 - Sometimes the PHY driver is buggy, but that's mostly because the
   values reported by HW don't match what the PHY actually advertises.

I've therefore written the following tests. Sorry for using a
click-baity sentence, but the last one is the one that worries me the
most, it'll surprise you xD

None of the tests actually send traffic through the link, we don't
validate that LPI is actually entered.

Test specification
==================

Both ends are read and configured with the "ethtool" command, we don't
use the netlink or ioctl interfaces directly from the selftest.

"Local device" is the interface under test, "peer" is the remote interface.

Common setup for all tests, restored when the test ends :

 - Local : skip if EEE can't be read, or if no EEE mode is supported.
   Interface admin up, link autoneg on if supported, carrier on.

 - Peer, for the tests that need it : interface admin up, link autoneg on
   if supported. Skip if the peer isn't directly connected, if either end
   doesn't support link autoneg, or if the peer doesn't support EEE.
   EEE is enabled on the peer.

1: eee_test_supported
  Needs : local EEE support
  Checks : every supported EEE mode is a supported linkmode.

2: eee_test_advertised
  Needs : local EEE support
  Checks : every advertised EEE mode is a supported EEE mode.

3: eee_test_active
  Needs : local EEE, local device reports the LP's advertising (else skip)
  Checks : EEE is active if and only if 'eee' is on, link autoneg is on,
  and both ends advertise an EEE mode for the current speed, full duplex.

4: eee_test_set_param, for each of eee on/off x tx-lpi on/off
  Needs : local EEE. Skip if the device refuses the setting.
  Steps : set 'eee', then set 'tx-lpi'.
  Checks :
   - 'eee' and 'tx-lpi' read back as configured
   - tx-timer is unchanged (when tx-lpi is on before and after)
   - the advertised EEE modes are unchanged
   - EEE isn't active when 'eee' is off

5: eee_test_advertise
  Needs : local EEE support, peer that repots what's advertised
  Steps : for each supported EEE mode, set 'eee on' and advertise that
  mode only.
  Checks, for each mode :
   - the local device reads back that mode only as advertised
   - the peer sees no EEE mode other than that one, and sees it if it
     supports it
   - the local device sees the EEE modes the peer advertises, limited to
     the modes the local device supports (not run if the peer reports no
     advertised EEE mode)

6: eee_test_advertise_disabled
  Needs : peer reports the LP's advertising (else skip)
  Steps : set 'eee off' if the local device supports EEE, otherwise leave
  it as it is.
  Checks : the peer sees no EEE mode from the local device.

7: eee_test_autoneg_resolution
  Needs : local EEE, peer, an EEE mode supported by both ends at the
  current speed (else skip)
  Steps and checks :
   1. Set 'eee on', 'tx-lpi on', advertise all the supported EEE modes
      -> EEE is active
   2. Set 'eee off' on the peer
      -> EEE isn't active
      -> the local device sees no EEE mode from the peer
      -> 'eee', 'tx-lpi', tx-timer and the advertised EEE modes are
         unchanged
   3. Set 'eee on' on the peer
      -> EEE is active

8: eee_test_forced_link
  Needs : local EEE, peer, an EEE mode supported by both ends at the
  current speed (else skip). Skip if the link can't be forced, or doesn't
  come up when forced.
  Steps and checks :
   1. Set 'eee on', 'tx-lpi on', advertise all the supported EEE modes
      -> EEE is active
   2. Set link autoneg off on both ends, at the current speed and duplex
      -> EEE isn't active
      -> 'eee', 'tx-lpi', tx-timer and the advertised EEE modes are
         unchanged
   3. Set link autoneg on on both ends
      -> EEE is active

This test (test 8) currently fails on all devices that use phylink, as
when we use forced link settings (so, disable aneg), EEE stays active.
This may be a misunderstanding of 802.3 C78 from my side, but to me with
aneg off, we shouldn't be able to do EEE.

About the code, I tried to resist the urge from doing library stuff, but
we reuse quite a lot of stuff from the Pause tests, and we even rely on
the V2 of partner detection [1].

Patch 2 is the implem, I'm still bad at writing readable python
apparently, or it's just the language ?

This has been tested on the stmmac CI + a bunch of other, and the main
point is teh test 8 that fails pretty much everywhere...

Thanks,

Maxime

[1]: https://lore.kernel.org/r/20261128101725.17398-1-maxime.chevallier@bootlin.com

Maxime Chevallier (Netdev Foundation) (2):
  selftests: drv-net: Move the link helpers to the hw library
  selftests: drv-net: Introduce a selftest for ethtool EEE

 .../testing/selftests/drivers/net/hw/Makefile |   1 +
 tools/testing/selftests/drivers/net/hw/eee.py | 553 ++++++++++++++++++
 .../drivers/net/hw/lib/py/__init__.py         |  10 +-
 .../selftests/drivers/net/hw/lib/py/link.py   | 143 +++++
 .../testing/selftests/drivers/net/hw/pause.py | 127 +---
 5 files changed, 710 insertions(+), 124 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/hw/eee.py
 create mode 100644 tools/testing/selftests/drivers/net/hw/lib/py/link.py

-- 
2.56.1

