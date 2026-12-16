Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413115;
	b=gAnxOGXcnrlybVz1FR075XuNgsaIbOUHwFyggEcOvHwglOtXDQgt1bwghqxlgs7g/h1v
	 3R1npQZy18ImCkHIz3No8N3fbGHIqkZPiO+opG8vfbeQe2tqpo19iHDdd+cw3PXh05Aar
	 hkeCM306nRFDRHTAJv7yBNdMK2tGbMYpv6R27pn5DXTdXgiR2G4xU3SskkONPCmHjo/Yc
	 PzoCTE/PqLJTnl4IZrjG/Zkr8DYKzSHjXYsMPKmuG9bv55vEzP4AWebnV2bIU65OHhkqQ
	 UDI2Ao1E+zAk+5xEZaA3eDr11pc6d8srWBaisc74wozW6xQSFa9Qg/67tZMu4bePqGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413115;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=kj05mTn+2nAv6dJ2vGBAKo6Ynn7melL0jrre7r00lhE=;
	b=0Dpwxa1Q+16QroknTwZurRN7pyexajdPDwQ7o6IbuxxSnl7RQsUJzBVxQpJ+dY6oTpex
	 JbC0n3bGLbleMZhzK8L+0YpIG0PW2hUsetUO7/MH8k5XoN8L8Jk5yWc/G+SEuQqTUb51B
	 O7dYTMUBkQv9L2rCQkh0g1Q6S6eNbbOnoaFFotdwHLMy0+FdxUKkeEuUZfMBI4FDz7esg
	 ytMbWyjLHOKFrv2nAsizBr0dy6Evlbe5JRpNE8/rMz+ST0K/i/p9TZql/C4PZkBCwSN9Z
	 9x+QfhzveopAVdotk1vET/cd+lvvrIJDAKITmHgfmEd6Ry4Hk+xk04V8otLFKV5sKxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=LhRaZ4jI;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023DE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=LhRaZ4jI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797413123; x=1828949123;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XluYDilhFsHMem8OPEV6dmKocSVY4gxY0reiWaSJAdg=;
  b=LhRaZ4jIh/35XKKB4Zj8+eeykz6OlWuiMJl2G7EVnSTOg1aPFiUaPlD0
   /jxLKq4bXy0p/P/LG8U+L+aifTeCXsYTdifYtHeBKZOyMVcYWBkBoeUur
   U1i006s1RFxUUkB6XgA2DIvpDa2cea4z7YEfdH9KS8sx1pxWDTHmH8max
   o+bLlnICyTDdalPj/sP2AJ1eL0E8yqqfbUjBroNvaRZfyclCxVGJBKz78
   rFdM5i51BrVwmtg6CeVQRfdY1+L2hTl9hHnwy0cKdRaokogqukiLh8UE3
   /5ECUJP3rf1ySwfT0k0wJmPjilFyKBgDO/swRqnpGb+gVMw7WQYNTqYA9
   g==;
X-CSE-ConnectionGUID: vMJ0LExETbylH1f5UIFzBw==
X-CSE-MsgGUID: 9lTcGM2ISlWT3Q4eDk11mg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794898800"; 
   d="scan'208";a="66974558"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 02:25:17 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 16 Dec 2026 02:25:07 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 02:25:04 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
CC: <Guruvendra.Punugupati@amd.com>, <krishnamoorthi.m@amd.com>,
	<Shyam-sundar.S-k@amd.com>, Manikandan Muralidharan
	<manikandan.m@microchip.com>
Subject: [PATCH v2 0/4] i3c: mipi-i3c-hci: derive SAMA7D65 SCL timings from gclk
Date: Wed, 16 Dec 2026 14:54:51 +0530
Message-ID: <20261216092455.954446-1-manikandan.m@microchip.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain

The Microchip SAMA7D65 I3C controller support merged in v7.2 relies on
two AMD quirks: HCI_QUIRK_OD_PP_TIMING, which programs fixed OD/PP
timing values tuned for the AMD core clock, and HCI_QUIRK_RESP_BUF_THLD,
which clears the response buffer threshold once after the PIO init.

This series replaces both:

- Patch 1 moves the OD/PP timing register offsets to hci.h so that both
  vendor quirk files can use them.

- Patch 2 converts the match data from a bare quirk mask to a structure
  holding the quirks and the response buffer threshold, with no
  functional change.

- Patch 3 adds hci_quirks_mchp.c, which derives the push-pull,
  open-drain, SDR1..SDR4 extended low count and bus free timings from
  the gclk rate and the configured I3C/I2C SCL rates. The gclk is the
  second clock of the existing binding, so the device tree ABI is
  unchanged.

- Patch 4 sets the response buffer threshold to 0 in the match data of
  the AMD AMDI5017 and Microchip SAMA7D65 controllers, programs it from
  __hci_pio_init() and removes HCI_QUIRK_RESP_BUF_THLD. This keeps the
  register and its cached copy in the PIO code in sync, and drops an
  absolute register offset that assumes the PIO section starts at 0xC0.

This series targets a pure I3C bus. Support for legacy I2C devices on
the bus (I2C Fast-mode/Fast-mode Plus timing, I2C_DEV_PRESENT, mixed
slow bus timing) will follow as a separate series.

Tested on the SAMA7D65 Curiosity board with an LSM6DSV IMU on the I3C
bus. Patches 2 and 4 also change the AMDI5017 match data and have not
been tested on AMD hardware.

Changes in v2:
- Patch 1: add Reviewed-by from Frank Li.
- New patch 2: convert the match data to a structure.
- Patch 3 (v1 patch 2): list the EXT_LCNT fields in descending bit
  order, use min() and clamp() instead of min_t() and clamp_t().
- Patch 3: program the timings before hci->io->init() so a failure in
  bus_init() leaves nothing to clean up.
- Patch 3: derive the bus free time from the bus mode, using the I2C
  minimum on a mixed bus.
- Patch 4 (replaces v1 patch 3): set the response buffer threshold from
  the match data for both AMD and Microchip instead of adding a new
  Microchip quirk, and remove HCI_QUIRK_RESP_BUF_THLD.
- Rebased on i3c/next.
- Link to v1: https://lore.kernel.org/linux-i3c/20261204083449.933526-1-manikandan.m@microchip.com/

Manikandan Muralidharan (4):
  i3c: mipi-i3c-hci: move shared SCL timing register offsets to hci.h
  i3c: mipi-i3c-hci: convert match data to a structure
  i3c: mipi-i3c-hci: add Microchip quirk to derive SCL timings from gclk
  i3c: mipi-i3c-hci: set the response buffer threshold from match data

 drivers/i3c/master/mipi-i3c-hci/Makefile      |   2 +-
 drivers/i3c/master/mipi-i3c-hci/core.c        |  78 ++++++---
 drivers/i3c/master/mipi-i3c-hci/hci.h         |  17 +-
 drivers/i3c/master/mipi-i3c-hci/hci_quirks.c  |  14 --
 .../i3c/master/mipi-i3c-hci/hci_quirks_mchp.c | 153 ++++++++++++++++++
 drivers/i3c/master/mipi-i3c-hci/pio.c         |   2 +-
 6 files changed, 227 insertions(+), 39 deletions(-)
 create mode 100644 drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c


base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
-- 
2.43.0

