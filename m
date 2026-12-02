Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220522;
	b=RV7SH724JiJlCMfupUJhKciHJNajGhuDNuGCiCnTaOPK6r82d9IPUQWGDIVum/jou33i
	 3ttYdOg6JP4Jezy4wsfMD3KqgXeNiKLgDmRBJzBAwT0VHvAZjCIuItQ03xv1DM3qMvZlL
	 xHiKcPTrrHyh841idMURN/lwBBMqKHbqNO/gitpLY3AV5AwvLcxOGfqudzCUaGAgrCM1S
	 sUP24YsdqQPYST/LtWd53Tp5YxkGpmSKEfATqMB/ax2+Ym7mLYrzUPuB2vL3L5dZrTF28
	 gReWLj9o/J/ncBBR6BHAHK0DifaRKyIc74scBwxOdI06FGEGmE3pIkopqWLDYhWW7FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220522;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=xlxRw6iGUSDApE79OBWqq8ASChkQUWqUVeHH/53nGPY=;
	b=QC7znQUBLN3VPvRfgrWYNU3v65wOH+wK7IxyeexvM5AFVQyx+HMoR4SsS1LOsbKF/crD
	 jy+AJlbg9c6Ok8VkICnF0Yo6yTmtZsV6msY84X8IGM5n84/LyUwOAI2SC0Off5U90eESO
	 0Zt7kTNptDh6fmxZ0AWaO6CZkisnWOT4KMJJ15cr3x8zGhWCxDkDlisoChgRxPJDvG09h
	 5Lb1LT2dKovSpufw76S4uw0A7ZsZca0gSr6AvM9Fd8FQ1DG5GbXOFjcdgJUSKdXvUMkYN
	 iU3EeE9yXHvdq0PdNAsD0X31vETeiZtCco2YM7sxnPnJDYLz4j5DEW7uP5GTgoTd9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="bO6poYg/";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE446606A323;
	Wed,  2 Dec 2026 14:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE446606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bO6poYg/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 129814E41845;
	Wed,  2 Dec 2026 14:08:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D0F7F6075F;
	Wed,  2 Dec 2026 14:08:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A28C11EA19F2;
	Wed, 02 Dec 2026 15:08:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796220508; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=xlxRw6iGUSDApE79OBWqq8ASChkQUWqUVeHH/53nGPY=;
	b=bO6poYg/biXuSzeIsoMeMvqYoy3Y+PkpzWLOnorSIWZVTmfKQoWz/Ih925w1/pz5pPXZef
	QjJACcnEcFXorQAyZZLbDTPl3w71CY415UbPminRtp8eKD8hDAWmMAWxy6tWoFcJwtrAWa
	iL8U70afS6S8hYnnTmZXnOUk+KVrSqlXmz6ogMaANumifxCHdSU5q5v4ZoOEEVWJvVZszd
	7UlWhy9SKAbumpCJzNL2qVyyGeUjfgZju5WMzoJpx6j4PMxhumPtsEHvTWQ0uQtQpT/63m
	uuSNuWAagO+uAXdLHdvazXGO1krQfWOCxOX/XPbQdy3uIVV0CCB/ejbEHBFaog==
From: Kory Maincent <kory.maincent@bootlin.com>
Subject: [PATCH net-next 0/8] net: pse-pd: Preparation series for
 supporting the TPS23861 controller
Date: Wed, 02 Dec 2026 15:08:07 +0100
Message-Id: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAEcmEGsC/yWMzQrCMBAGX6Xs2UA2pfXnVaRIWr/oeoglu0qh9
 N2NehyGmZUURaB0alYqeIvKM1fgXUPTPeYbnFwrU/ChZ/bBJUS72KyhPfTskOJx33Ly3DHVZi5
 Isvx+Z8owl7EYDX+jr/GByb472rYPGh4pUnsAAAA=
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
Kory Maincent (1):
      dt-bindings: pse-pd: ti,tps23881: Add VDD and VPWR regulator supply

Kory Maincent (AddSecure) (7):
      net: pse-pd: Add helpers to convert between mW and uA
      net: pse-pd: si3474: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Clean up register defines and comments
      net: pse-pd: tps23881: Factor out power policy configuration
      net: pse-pd: tps23881: Use fsleep instead of mdelay
      net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

 .../bindings/net/pse-pd/ti,tps23881.yaml           |  6 ++
 drivers/net/pse-pd/pse_core.c                      | 28 ++-------
 drivers/net/pse-pd/si3474.c                        |  6 +-
 drivers/net/pse-pd/tps23881.c                      | 69 +++++++++++-----------
 include/linux/pse-pd/pse.h                         | 34 +++++++++++
 5 files changed, 80 insertions(+), 63 deletions(-)
---
base-commit: fe4597b13a535ebf999053d2ed9993ec534be192
change-id: 20261102-feat_tps23861-efa9731f0151

Best regards,
--  
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

