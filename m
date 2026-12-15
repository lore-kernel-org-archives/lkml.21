Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328224;
	b=ZZ8WlqLeEsXw/wtvixqJoepTPdzkyjyUDwI9kVCOJWOlc6j8nuYzP24S350Zw1XrBeoh
	 oeZzQiWt+8YW5cPbLxrzs9crUmyQwUmXKRQsZWT2h6FkxISZwfgDy12t/3j5lyj0YtPyJ
	 OIS/Nim2rrVPuCL4JwfTHXAqWIJFIRu4oiZwHXHWZIYoW1dolA5NjB0HjpYH+cZuXdS3E
	 qTIJTaby10iFGEbv7MeJVQsbztzKZ+8JelvN33OvPFXCnaN08DAZJaq8DFKf7g3OOPhch
	 rn1kMZnePv77xTMzCjMC/HFlNfjvCUuXQDO+xBM3NUpFntChYb9FRPY4KSPelyALCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328224;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=iemMl4IabA4RI78fA3mPlkKxjfQAwxw1I4TIjhVvzgY=;
	b=M7lsATk88TOJaGFzb1XqieIHj+pfkygVQJdLcUSA0fee2BrlkCGg1s+3meG6LAzlD9HM
	 X84UsxpVPWzRmgLJV6AmnH30oHZsvLSREyeBglAcJqPN9t32N9SUjdBaetybomhgk5xSw
	 bCa9jTzOsXQ1Lfsvnul+j/hxFAesmHVKJTcRkeBHALrGzYSFv0be/OQRsYSTGe2kAf1ac
	 b86E+A3yZl32XC7CZLBS9vGNl8kgwDzU9C3w+x1ck0+nY5jR7J+bANNfJ4umec9FV/d8e
	 ZOGzvu7f9jjt95EB/RXDBUXqTpVnK64PHwHdZpvQwC6ZbIcjYPCSVkoVTH1gvgkTxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U0qtnppF;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A7E606A31D;
	Tue, 15 Dec 2026 09:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U0qtnppF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1DC0F4E419C6;
	Tue, 15 Dec 2026 09:50:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DF2E060080;
	Tue, 15 Dec 2026 09:50:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 37368103C1CAE;
	Tue, 15 Dec 2026 10:50:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328220; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=iemMl4IabA4RI78fA3mPlkKxjfQAwxw1I4TIjhVvzgY=;
	b=U0qtnppFSbftGgbqYX9OSeq16H4vsKceea+neWqArs7/YeD172uBGAbVtci5Mnp+Tn3TNJ
	asNrKCjSub0vKL+MN44GxDqTeeME+umvq2oSpl2JUoe2XybJBtJJ77xGUPGResXsAfzUHe
	MVtw/YcR1yrY1WCEff7cVp3jPJvCoC7ygP9RpuLGEDP07RabmHwGOc97fTvjlUG9f49BPQ
	apC63Hs2lvK0Bo/H5AZJAD371q1AluAEcjL4ButvjN5siNAkbrGW/8XbYXGaQw3lmJn83x
	GVUtfQdRKuGIEv0FfWpY7OqEUkE/XwHDlFRiikoKamaBd0Kbfq18aIrPxD7VZQ==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Subject: [PATCH net-next v3 00/10] net: pse-pd: Preparation series for
 supporting the TPS23861 controller
Date: Tue, 15 Dec 2026 10:49:55 +0100
Message-Id: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAEMNIWsC/2WNzQ7CIBAGX6XhLIYFC60n38MY05/FYhSagk1N0
 3eX4sXU45fdmZmJx8GgJ8dsJgOOxhtn4xC7jDRdZW9ITRs34YxLAMapxipcQ++5KCRQ1FWpBGg
 GOZDI9ANqMyXfmVgM1OIUyOV78a/6jk1YdetvZ3xwwzulR0hEqvC/ygiUUdUWgjMhywLUqXYuP
 IzdN+6Z7CP/5dWW55HPZdMKWemDkht+WZYPshFK2QgBAAA=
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
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Netdev Sashiko <netdev-bot+sashiko@kernel.org>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Support for the TPS23861 controller spans more than 15 patches, so this
work is first sent as a preparation series.

This series introduces new helpers for conversions between uA, uV and
mW, adds VDD and VPWR power supply and performs some cleanups and a few
changes in the TPS23881 driver.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
Changes in v3:
- Add a new patch to assert the reset in the unregister process
- Add a new patch to avoid a theroetical int type size overflow
- Add a missing header include
- Link to v2: https://patch.msgid.link/20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com

Changes in v2:
- Update the vpwr supply description in the binding.
- Rename the helpers
- Move the sleep out of the reset
- Link to v1: https://patch.msgid.link/20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com

---
Kory Maincent (AddSecure) (10):
      dt-bindings: pse-pd: ti,tps23881: Add VDD and VPWR regulator supply
      net: pse-pd: Add a voltage check to avoid integer overflow
      net: pse-pd: Add helpers to convert between mW and uA
      net: pse-pd: si3474: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Clean up register defines and comments
      net: pse-pd: tps23881: Factor out power policy configuration
      net: pse-pd: tps23881: Use fsleep instead of mdelay
      net: pse-pd: tps23881: Add reset assert action on unregister
      net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

 .../bindings/net/pse-pd/ti,tps23881.yaml           | 17 +++-
 drivers/net/pse-pd/pse_core.c                      | 41 +++++----
 drivers/net/pse-pd/si3474.c                        |  6 +-
 drivers/net/pse-pd/tps23881.c                      | 99 ++++++++++++----------
 include/linux/pse-pd/pse.h                         | 36 ++++++++
 5 files changed, 126 insertions(+), 73 deletions(-)
---
base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
change-id: 20261102-feat_tps23861-efa9731f0151

Best regards,
--  
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

