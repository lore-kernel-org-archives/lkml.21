Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741973;
	b=QeEXoUrrZuynI9OQmB5FqyOEFaJM9vkBTkKi9S6qdT6g9l4Afj4TALLlEDmqo2PSa9Qd
	 lb9pbrvL2JtLmaTxPNJvVvY1kGCr/yp+iEJJvnbsxSEyXZpsLjJTGtG8/nUdBwqOxfsHC
	 SR9mqe+/0vcQgnGBVjaQSFlVe7gs7Z6KykJdNwVRSmh6tx1mXImIBadsdt72dM5laog+T
	 ye1t2WuIoA15lFMN0sWMwkq1U285vkl84ltig2AxRxujW7F1taioIHn3n5S6+DOMjN57k
	 lmgmBErv1o4uis0sF2fSSXOK/ZaDY1JTAqb6woHWtKmttQQhbrzFZoAjhVDLhco1jDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741973;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Last-TLS-Session-Version;
	bh=9sOKNALeA3jOmq598usMqqzCFT/oImRd5QWPrAQ68+I=;
	b=VyU+SBTtKmtzdMY8CTBcEwACPZPKkiZLRbtehOGmeV7V90LnZ/tcWwfBda6jxMgh9cIF
	 N5mRKw4ayx0H8xI2GPI6N8Mqafa73tIV+8t85/pz/88/DhJIKMTnTtkNlLuBNcRwibD+O
	 RncBdxPTVMHhuQ1OpXeX/hhtXrPcuSjQ6l3Yz48EkQeKGBYvEEk31k2FgrvVrRlvlINoI
	 RLJNQGEfdQxvPuTOYFJE4T9fYM96B76ztrRxSpbx13bZ8KspogNjRRLEnYvT1l49NCohT
	 7/Ii8fft42Ef4VCNGlIau7JvcsV7DPaqfAV5/V8+F3Rlgorm44Xy3ocDM+7uo3tF5UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=A7gi6pSa;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8470C606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8470C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=A7gi6pSa
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 73D601A021F;
	Thu, 31 Dec 2026 18:32:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3AC5F608A6;
	Thu, 31 Dec 2026 18:32:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4606F11550051;
	Thu, 31 Dec 2026 19:32:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798741964; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=9sOKNALeA3jOmq598usMqqzCFT/oImRd5QWPrAQ68+I=;
	b=A7gi6pSaOliP4pa1X1abHOgVoXhI0bqhVJMU2gb40kW1sw8R4Cr44wrtleECXxCSq1qbKG
	C1V7zbmFXycob6h2cQQZMXAWKfFZzMvdhZA4bqItJ+dh2VJzmM9jCAWVk2+3fo0rHoUU5k
	zewfIUT/LsuTJpDZRd1Iu6ZxPC60KdvVe+IUd7+3e+8CFB6lkRahT2StLq5BzWLLuKZn5K
	Ic9xCLEqC4SSycOpPgZuigu3Bcw8SLnQEsfHg8oOlaTBxoeWz2cE6ieI9/04nhM4KEZAdE
	A20vMKr2QyGsLqjaZzedvBD1VW6jJ1D0ePGMxGBQZbHwBCZntp47IF1QlrBWhQ==
Date: Thu, 31 Dec 2026 19:32:42 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] I3C changes for 7.5
Message-ID: <202612311832425cafce36@mail.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Last-TLS-Session-Version: TLSv1.3

Hello Linus,

Here is the i3c subsystem pull request for 7.5. On top of that usual
fixes, we get support for two controllers in existing drivers.


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/i3c/linux.git tags/i3c/for-7.5

for you to fetch changes up to 8704e453a7451fd290345f9f3e0f53cfbf638718:

  i3c: Make bus rate constants unsigned long (2026-12-26 17:28:15 +0100)

----------------------------------------------------------------
I3C for 7.5

Subsystem:
 - Add helpers to get the maximum transfer size for a device so controllers
   can report their transfer limits.

Drivers:
 - dw: limit the DAT depth to DW_I3C_MAX_DEVS, fixes
 - renesas: RZ/G3L support, fixes
 - mipi-i3c-hci-pci: skip Intel bus instance whose SCL is not muxed
 - svc: Amlogic A9 support

----------------------------------------------------------------
Adrian Hunter (1):
      i3c: mipi-i3c-hci-pci: Skip Intel bus instance whose SCL is not muxed

Alexandre Belloni (2):
      i3c: master: Release fwnode reference of I2C boardinfo at unregistration
      i3c: master: Give I3C devices their own fwnode reference

Billy Tsai (1):
      i3c: master: mark OF bus child nodes OF_POPULATED to avoid legacy I2C rescan

Defa Li (2):
      i3c: master: Set I2C client for dynamically attached devices
      i3c: master: Disable slave events before RSTDAA

Diogo Ivo (4):
      i3c: renesas: Fix MDYAD(x) field length
      i3c: renesas: Fix zero I2C SCL rate on pure I3C buses
      i3c: renesas: Drop comma after OF match table sentinel
      dt-bindings: i3c: renesas,i3c: Add RZ/G3L support

Geert Uytterhoeven (1):
      i3c: Make bus rate constants unsigned long

Joshua Crofts (2):
      i3c: dw: remove redundant pm_runtime_dont_use_autosuspend() calls
      i3c: master: svc: remove redundant pm_runtime_dont_use_autosuspend() calls

Junyi Zhao (2):
      dt-bindings: i3c: silvaco,i3c-master: Add Amlogic A9 support
      i3c: master: svc: Add amlogic a9 support

Karl Mehltretter (1):
      i3c: master: Fix i2c_dev_get_master_data() reference in kernel-doc

Maoyi Xie (3):
      i3c: dw: check the response TID against the command count
      i3c: dw: check the response data length against the receive buffer
      i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS

Rui Wang (1):
      i3c: dw: Prevent premature transfer completion on IBI

Shubham Patil (3):
      i3c: Add helpers to get the maximum transfer size for a device
      i3c: dw: Track the transmit and receive buffer depths separately
      net: mctp i3c: clamp transfer lengths to the controller limits

Wolfram Sang (1):
      MAINTAINERS: add renesas-soc list for the Renesas I3C driver

Zhang Yuwei (1):
      i3c: master: Skip IDR cleanup if bus ID allocation fails

 .../devicetree/bindings/i3c/renesas,i3c.yaml       |  31 ++-
 .../bindings/i3c/silvaco,i3c-master.yaml           |  26 +-
 MAINTAINERS                                        |   1 +
 drivers/i3c/device.c                               |  49 ++++
 drivers/i3c/master.c                               | 118 ++++++--
 drivers/i3c/master/Kconfig                         |   1 +
 drivers/i3c/master/dw-i3c-master.c                 |  60 ++--
 drivers/i3c/master/dw-i3c-master.h                 |   3 +-
 drivers/i3c/master/mipi-i3c-hci/mipi-i3c-hci-pci.c |  32 ++-
 drivers/i3c/master/renesas-i3c.c                   |  17 +-
 drivers/i3c/master/svc-i3c-master.c                | 309 +++++++++++++++++++--
 drivers/net/mctp/mctp-i3c.c                        |   8 +-
 include/linux/i3c/device.h                         |   3 +
 include/linux/i3c/master.h                         |  23 +-
 14 files changed, 593 insertions(+), 88 deletions(-)

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
