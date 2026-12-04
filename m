Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385771;
	b=m/Q4nrqOmNs5Ql5FrsnPoexlypKj29J91jg17xMrPS74/4Ndl36pR+9vHPwt+d26sgM+
	 jmtlMXQOBAVLm4wBeolK9RQyJABIVi1+JVsFctZQexk/p2GZuxlKdkQcjUDG0PjnmgSHM
	 CDMhgkq7yMq7Jh2zM+YWnUabAh3k6X7hXX8Xi3HpweiKxmWA56YAQDH1R0JJs2y42C6FN
	 0TQoBRcyOQLVojJ8q06aU/wv8DXhM1XAEyEl7/k7SEnNs+dStI1o0BZPfLa9UcspImlfL
	 nMi0L7cFruPlLmtK20D81u4VyKmxDprFSBHUtsM8e+kwYghE5RQy1B4Kp/F+f1EdF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385771;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:CC:X-Mailer;
	bh=A6A8yLkek8t7gcyKx2xN4BS+AHIIQ05EDryDy/qWgSc=;
	b=JrUEo906eNHitKKH31Xao2MgpRQXqas3Wv3XdJoQ9yjN+zFaBxCD1xoz0YcL14WnrH6N
	 DwW+LOOMgCYZlJlFK8HNwwIj4tr+9QZtbrIJUspRi3kCWvRlNOnBYnAhZegEYXU/aB+yW
	 CRE+kD13khvXUhk4P9PzHliF5QfVLILc1+jurdQzKyJy29ObNGS/xdgs6EMY9WNh5dpML
	 GZeKERkGcFyleanXz6iOc7cGPGzF7xWREb/c71n5gxJ46YYuN4NQWcSNBI1WfoRXgdArc
	 +1jgP0NGyuaC9Ov5eH5eb4YlfDbjgrz6Zo0B+DV9rC/IZ8Ai7lSrvPrWwYuU+of5Xgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=PbshbLWu;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2DC606A330;
	Fri,  4 Dec 2026 12:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2DC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=PbshbLWu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796385770; x=1827921770;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=g1vRl5W8s1MIwVSCSVbc52kik8CfAi/0iZCu/oiqLso=;
  b=PbshbLWu9iExETpMTvfQwIVGfwbYEEgwPJ1waiyzLqVxHOqAUIeGH+gG
   F1cXw4WJIJY0WN17m960lnDy+el2H0uu3nljfi+1tp2/EUmBRMWjeD/OS
   NRWEwAElEpL1idZiMP1zGTlSdEmmGO/Q2QONAzl8kU0yVstv4zSGtEqkf
   z4C0phNPM6AXbumL+CMaszvkQl/8WkGYFe3eOoDXFRFOmsyOWFqE/wHt0
   NU/B8G2YSchpIzxCHAAcleVvSRrQtMkairvMd0pmAQDae0ljtrBOWd/0T
   j70WEXrkqL3SVZ3SvfVpEXxHrXqq1jkP+Y6aXPvNFmG+pjCOaV5XunnnL
   g==;
X-CSE-ConnectionGUID: UIn4kFeZS7WuEXbFjzpHxw==
X-CSE-MsgGUID: S1lVn0SoTu23S7EOgLTM9g==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="66468619"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 05:02:49 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 4 Dec 2026 05:02:49 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 4 Dec 2026 05:02:46 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Subject: [PATCH v2 0/5] mfd: ocelot: Support the LAN9645x switch family
Date: Fri, 4 Dec 2026 13:02:35 +0100
Message-ID: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIANurEmsC/4WNyw6CMBAAf4X07Bq2lpcn/8NwqO0imwBtWiQYw
 r9biXePM4eZTUQKTFFcs00EWjiymxLIUyZMr6cnAdvEQuayRMQaxs6CMzS4GbS1MOipKVWxQnx
 578IMjTYqV/KhVVWIVPGBOl6Pw71N3HOcXXgfwwW/9teWl7/tBSGHoqxsjdgRWrqNbIIzPfuzc
 aNo933/AGiZ4q7SAAAA
To: Colin Foster <colin.foster@in-advantage.com>, Lee Jones <lee@kernel.org>,
	<UNGLinuxDriver@microchip.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Richard
 Cochran" <richardcochran@gmail.com>
CC: <mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev

The Microchip LAN9645x is a family of ethernet switch chips without an
internal CPU. Like the VSC7512, the chips are controlled externally over
SPI, and the register targets of the chip are distributed as named
regmaps to child devices. This series extends the ocelot MFD driver to
the LAN9645x family, with the pin controller, the two MDIO controllers
and the switch as child devices, served by the existing pinctrl-ocelot,
mdio-mscc-miim and lan9645x DSA drivers.

Patch 1 defines the VSC7512 cells with the MFD_CELL_* macros.

Patch 2 passes the chip through the match data and selects the VSC7512
specific SPI interface, reset and child device setup by it.

Patch 3 adds a binding for the LAN9645x family.

Patch 4 adds the LAN9645x support.

Patch 5 reads LAN9645x registers in a single SPI transfer on full duplex
controllers.

Dependencies:

This series is based on net-next which includes [1]. The binding in
patch 3 references the switch binding
net/dsa/microchip,lan96455s-switch.yaml, and patch 3 adds the new
binding to the MICROCHIP LAN9645X ETHERNET SWITCH DRIVER entry in
MAINTAINERS, both added by that series.

The series therefore does not apply to for-mfd-next yet, and
dt_binding_check of patch 3 fails on a base without the switch binding.

The DSA series is expected in v7.5-rc1. The series is posted now for
review, and will be resent rebased on v7.5-rc1.

[1] https://lore.kernel.org/r/20261111-dsa_lan9645x_switch_driver_base-v17-0-83a471c5bddb@microchip.com

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Changes in v2:
- New patch 1, define the VSC7512 cells with the MFD_CELL_* macros (Lee)
- Pass the chip as an integer through the match data, and select the
  per chip SPI setup, reset register and cells with switch statements
  instead of struct ocelot_spi_data, struct ocelot_cells and the padding
  bytes function pointer (Lee)
- Poll the soft reset with regmap_read_poll_timeout()
- Define the LAN9645x cells with the MFD_CELL_* macros (Lee)
- Compute the LAN9645x padding bytes from the bus clock in Hz instead of
  kHz, so they are always rounded up
- Drop the regmap access tables of the switch gcb and chip_top regmaps
  and struct ocelot_regmap_access (Lee)
- Single transfer read: separate transmit and receive buffers, memcpy()
  for the address and the value, comments on the three transfer read
  and the dummy buffer (Lee)
- Link to v1: https://lore.kernel.org/r/20261123-mfd-ocelot-add-lan9645x-support-v1-0-567d811fe1de@microchip.com

---
Jens Emil Schulz Østergaard (5):
      mfd: ocelot: Define the VSC7512 cells with the MFD_CELL_* macros
      mfd: ocelot: Select the chip through match data
      dt-bindings: mfd: Add the Microchip LAN9645x switch family
      mfd: ocelot: Add support for the LAN9645x switch family
      mfd: ocelot: Read LAN9645x registers in a single SPI transfer

 .../bindings/mfd/microchip,lan96455s.yaml          | 132 ++++++++++++
 MAINTAINERS                                        |   1 +
 drivers/mfd/Kconfig                                |   2 +-
 drivers/mfd/ocelot-core.c                          | 224 +++++++++++++++------
 drivers/mfd/ocelot-spi.c                           | 212 ++++++++++++++++---
 drivers/mfd/ocelot.h                               |  33 ++-
 6 files changed, 512 insertions(+), 92 deletions(-)
---
base-commit: 3b4d7f44a61b8217ed11c5df95bccfd256c52db3
change-id: 20261118-mfd-ocelot-add-lan9645x-support-9ac4042ba475

Best regards,
-- 
Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>

