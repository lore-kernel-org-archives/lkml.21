Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648978;
	b=5dba25ntgKYnqxKTCf9xK3ap8/NhGlVPa6392jeer7Dp5jLozOK05Zl92jKPD8gHG8g/
	 wHlNb1CsEUOpuyEFxDC3E7gukOjs/sQfLXioFRLNodBDfSS6n5L8NpkAxr6Cs8u1QM372
	 CHxNbM0xhTCt0SqBOtDWwTC08KQGXsB9EBkrN3quyNZ+pVhCU7AZm8A4bMN8pfK7dpCuK
	 fTHn6hEz4c9kZyN8fr1aZXLUZHhn5Jd3SffIOxZueKW5lcQ/PJB9QoexMSt8wrtHGvc6R
	 7HVrjipFKFNlYVzmjVP5fLte3iNhVeri58vSahPns69lpqdG+i0MkP2BLi1OGD/04tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648978;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=yzkrGkKs/uCkMlQBzrLzS64A/rKPJqeF38pbxgq21Hc=;
	b=tx2ks8dmBWzjCfVyjUtyCTmLw9YG78Sgh0pmX5KrYh++8uWgu9xGXkVTefxrJdpiUIlG
	 Zz5/1wLou0S+kewyeit13rvxchQtGs07so5TXvgAL2ZocUDRrCL0F7nDYVdpaPEX23g32
	 iGJfBSmpqaB1FRxF2VptWTAHX09EdgCxJYVP1wM4vpZODpm6PqlBl5sQuesaUFNg6USc0
	 UB8fEIKwBU/F0a+345KxI2r2b2vn2GwWwlnmkTMUtyPO9f3wHnfQYzB0vglikylYM/ZHx
	 OKW51NZZbJ09Yl/j9/y4PTA4MMqDSFAW8NzOP37rMS7sWRE0TSQwn8wnqhFvM9vPELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CMAb1o+V;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD19606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD19606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CMAb1o+V
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8D6414E418EA;
	Mon,  7 Dec 2026 13:09:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 54CDC602E2;
	Mon,  7 Dec 2026 13:09:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ECF8B11EA15D4;
	Mon, 07 Dec 2026 14:09:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648969; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=yzkrGkKs/uCkMlQBzrLzS64A/rKPJqeF38pbxgq21Hc=;
	b=CMAb1o+Vs0ua7uiRt5njFrMArZoj//3FEMxR7Hfq25ALdQWctthESTBVS56Tqc5qYf9Drs
	4hSu9oAme67A7KiBQb3aIOBoFs8rHyQE1eC7UNnvh9wFkbn8wrdYduw62cOx/LmpdkrHZN
	bF1TA9QQ9KUeBFenu36ZoN8WYbH+rG1RxgOUhFyv7eiDU11rzrldvCLHWadxM0moWAehoG
	MGSsZto6DtNJxMNNvFYYFcnWB1vgrxOK88G99RzXtm8VE6wv3DTT/v1AoIES7cTwNEo8P+
	xdXziITHu3EEi+/fmX6Zn7l2jdAi/vHWFCc/ZyrLt+bR1CtWx1AS0XdLqirCxg==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Subject: [PATCH net-next v2 0/8] net: pse-pd: Preparation series for
 supporting the TPS23861 controller
Date: Mon, 07 Dec 2026 14:08:42 +0100
Message-Id: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIANqvFmsC/2WNyw6CMBBFf4XM2prONPJw5X8YYnhMpUZb0laCI
 fy7UJcub+499ywQ2BsOcM4W8DyZYJzdAh0y6IbG3lmYfstAknJESUJzE29xDKTKHAXrpioUaok
 nhI0ZPWszp78rWI7C8hyh/jXh3T64i/vdvh1MiM5/knrCRCQL/VkmFFIUfalIqrwqsbi0zsWns
 cfOvaBe1/ULDatmVMgAAAA=
X-Change-ID: 20261102-feat_tps23861-efa9731f0151
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: roman@damex.org, maxime.chevallier@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com, 
 devicetree@vger.kernel.org, 
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Support for the TPS23861 controller spans more than 15 patches, so this
work is first sent as a preparation series.

This series introduces new helpers for conversions between uA, uV and
mW, adds VDD and VPWR power supply and performs some cleanups and a few
changes in the TPS23881 driver.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
Changes in v2:
- Update the vpwr supply description in the binding.
- Rename the helpers
- Move the sleep out of the reset
- Link to v1: https://patch.msgid.link/20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com

---
Kory Maincent (AddSecure) (8):
      dt-bindings: pse-pd: ti,tps23881: Add VDD and VPWR regulator supply
      net: pse-pd: Add helpers to convert between mW and uA
      net: pse-pd: si3474: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Clean up register defines and comments
      net: pse-pd: tps23881: Factor out power policy configuration
      net: pse-pd: tps23881: Use fsleep instead of mdelay
      net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

 .../bindings/net/pse-pd/ti,tps23881.yaml           | 17 ++++-
 drivers/net/pse-pd/pse_core.c                      | 28 ++-----
 drivers/net/pse-pd/si3474.c                        |  6 +-
 drivers/net/pse-pd/tps23881.c                      | 87 +++++++++++-----------
 include/linux/pse-pd/pse.h                         | 34 +++++++++
 5 files changed, 98 insertions(+), 74 deletions(-)
---
base-commit: a7814419a0d14b744e01cdb6f3b5ca79fff15c77
change-id: 20261102-feat_tps23861-efa9731f0151

Best regards,
--  
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

