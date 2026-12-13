Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184130;
	b=OU2c70mws6OXuolGEzHLGuVQSysTukAXeWyvf1OCRAnoZ6hb7SK1G9gGjciCVApd4+75
	 8uu51fAqIHWh+zLUzfLbvPt5KZIwVLs+PeAi28e5APfRobgeDTpyBeTU5jGVuwnuTn5SX
	 60WyNFlBpo6PCkIu6FdPcuGyOIifz8F0qcmRV494vPtQzvBBvcwMOHO6MFv8XOBiG61RU
	 qn7HSrjQB7CtnrlgwgmUhTZElRsJPrLjQbkI87S9RkUL6vFnA4pLzdr9ehkGHgPfyyH1G
	 PXvj4QE/pnhRMORinIhojR5WWIinABGEL3QmB/Ioa7QYtErZKSWuFd6AVyLwbUwBwfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184130;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:From:
	 To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=Dwz9vR/M8DDbbhS2y0DEz/Xq5I0qqd83muvIeKuUomw=;
	b=gNanFWAO0ZygC8wEQ3Oe14I4gF6amOdKeZVkT/kusIXcgrG8lEALkHttqZ6SqhAx4E8K
	 vKEDzq/wfM74Q8juRwq3f6jRZ6A+by2I4jj2XEyBNh6WFY0k3ZXpQC8hLAnqDjXkuep4F
	 ZDSuiXe0UsZnzt+yw6uG9gT1lJvkLpkjuee0FlSY6xyI8X+W9mQCN/7zmEI2bm3bkjkaG
	 nexxtN/iwxCK5CY04kdOS2SK6JHe9Ah1jOc+Od5S6Cwd2xhfS3OM7nnwpwmyLCWl04lSA
	 orYhlcRZ4eCBjf3mi64TwPnj4cnVfrTz/Bt+56c6IFmPcWJj5xPzvGvJjUwZAREPnEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=BX0XxrrP;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B97606A31D;
	Sun, 13 Dec 2026 17:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=BX0XxrrP
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 04A508304B;
	Sun, 13 Dec 2026 18:48:47 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lii5rtVCJybf; Sun, 13 Dec 2026 18:48:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797184126; bh=w8Ac+EyiREXdDmJnyeRjdS/nH2bM0hcj3Npkmp4B5Kw=;
	h=From:To:Cc:Subject:Date;
	b=BX0XxrrPKEkeALXzwkzwPOMjB/FpP+SmOnMLjDuWn/5jpoChc0fk8FHlADE79eaHj
	 jQplZc41xQ3RTx17LcQuMXqhUs3o64mLfXLRzorKCyFGZCkINSP4BVpEckxowUCXrB
	 BXwcG28EfZXUkw8uUw4S0y/l8YJYkG6nYCygSMEpZjQI+JQviRbr0Ts11lD3xbGTxN
	 0ZgnGwFFvxTN5MGz2fB2960QnvKCcDPBlVZp87Hc6o0ziEQlQX5NGGr/WmeJUSMG3K
	 86PnJlLZ4/UteSqif9mxs6iUzayNPVBX5Q43Lk/3nvzvEfbykfWHr9EQBvpsuLufMp
	 l6RepGfxEN1tw==
From: Rustam Adilov <adilov@disroot.org>
To: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Rustam Adilov <adilov@disroot.org>
Subject: [RFC PATCH v2 net-next 0/6] net: dsa: realtek: add support for RTL9607C switch
Date: Sun, 13 Dec 2026 22:47:11 +0500
Message-ID: <20261213174812.54542-1-adilov@disroot.org>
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

This patch series adds support for the embedded switch in RTL9607C.
It is a 11 port switch controller with 4 internal PHYs corresponding
to ports 0~3, PON serdes which is for the PON port 5, 2 HSGMII serdes
for ports 6-7 but the former is muxed with USB3 and latter is muxed
with PCIE1, and also CPU NIC port somehow, and 2 main CPU NIC ports
at 9/10.

The support is done through the introduction of the realtek-mmio
interface driver which the RTL9607C switch makes use of. That is
also the only reason why it is RFC and not v1. I didn't get the
any review on that during the testing in OpenWrt at [1] PR.

The patch 1 is the tag driver which is similar to what i have
posted prior at [2] but a few things were changed like commit
message making clear what is similar and what is not and how the
reason codes are handled. And now the long awaited DSA driver is
coming with it too.

DSA driver itself is pretty basic, in a similar fashion to how
the initial RTL8365MB switch support was added in [3].
I suspect the VLAN, FDB, MDB, and all the other goodies can
be added in the future (though probably not by me as i'm very
much not experienced in advanced networking). I do very much
know that they are very similar however.

And the patch 4 fixes one thing that is needed for the c45 part
of the RTL9607C to function properly. I do hope it is not gonna
cause any issues on any existing systems. I think it could be
carved out if it turns out to be valid.

[1] https://github.com/openwrt/openwrt/pull/26969
[2] https://lore.kernel.org/all/20261119165129.26693-1-adilov@disroot.org/
[3] https://lore.kernel.org/all/20211018093804.3115191-1-alvin@pqrs.dk/

---
Changelog in RFC v2:
- fixed mentioned build issues (sashiko)
- added the }; in realtek.yaml for the rtl9607c example
- added !interface_info->syscon to reset stuff as syscon handles them
- select the proper NET_DSA_TAG_RTL8_4 for NET_DSA_REALTEK_RTL9607C
- dropped the etherStatsCollisions, ifOutDiscards, and etherStatsDropEvents
  from rtl9607c_mib_counters
- removed leftover page variable from rtl9607c description.
- check for regnum in phy_read/write (i don't know how i missed that)
- don't handle the port 7 as a cpu port for a time being.
- move the RTL9607C_IF_OUT_OCTETS/RTL9607C_IF_IN_OCTETS mib reads to be
  a bit later similar to RTL8365MB.
- move the mb->irq = irq to be after the request_threaded_irq
- replace regmap_set_bits with regmap_update_bits for CHIP_INFO_EN field.

Rustam Adilov (6):
  net: dsa: tag_rtl8_4: add support for RTL9607C tag variant
  net: dsa: realtek: add new mmio interface for drivers
  dt-bindings: net: dsa: realtek: add new rtl9607c switch compatible
  net: dsa: realtek: add support for RTL9607C switch
  net: phy: realtek: use mdio.addr instead of 0 in
    rtlgen_read/write_vend2
  net: phy: realtek: add support for RTL9607C internal PHYs

 .../devicetree/bindings/net/dsa/realtek.yaml  |   60 +-
 drivers/net/dsa/realtek/Kconfig               |   14 +
 drivers/net/dsa/realtek/Makefile              |    3 +
 drivers/net/dsa/realtek/realtek-mmio.c        |   84 +
 drivers/net/dsa/realtek/realtek-mmio.h        |   29 +
 drivers/net/dsa/realtek/realtek.h             |    1 +
 drivers/net/dsa/realtek/rtl83xx.c             |   40 +-
 drivers/net/dsa/realtek/rtl83xx.h             |    1 +
 drivers/net/dsa/realtek/rtl9607c_main.c       | 1525 +++++++++++++++++
 drivers/net/phy/realtek/realtek_main.c        |  145 +-
 include/net/dsa.h                             |    2 +
 net/dsa/Kconfig                               |    3 +-
 net/dsa/tag_rtl8_4.c                          |  171 +-
 13 files changed, 2026 insertions(+), 52 deletions(-)
 create mode 100644 drivers/net/dsa/realtek/realtek-mmio.c
 create mode 100644 drivers/net/dsa/realtek/realtek-mmio.h
 create mode 100644 drivers/net/dsa/realtek/rtl9607c_main.c

-- 
2.56.1

