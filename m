Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048901;
	b=BTWM401JbZLKC+HMFotqapE9TReCpmnzj0CIXdxjX4Ui76q3xah7oAl8BAyGZ6ReYhLG
	 AbpIhmNs3+PFrv5RJqy09eiGrnoq8T2sixOVaivV4KKtWnKNPxK98Lb6dUREZhshp0Hwx
	 Y50b3FGI5ERRGhqzxEcXG1Ef7/kX5bO6geeuRThnFgVJi0HisCRr79CPURFst5PXAk/AL
	 2+xUsaE9wR5+HgeVxNq16WHY5CH9xkhkKZ9aCJgEIn62H2uUlNfB98HX/3NG/K6dqriHK
	 IpjONFZ8hEM1HYmlBdSx+FVytIanofhN7lbI+uNwKxVuMr4B5vu5TmSeEKPb03pZCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048901;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=lXwOCw1CrnTini5ZAZoAIyJF0XCxr7TGai8VtWViuJA=;
	b=WCSjMDIEZi6f3FYErku4X4hXrPigV0pG6JYobpJ/AumEz1uDhjYxFWlsj1o90T/YNPrM
	 mK2FqHnlR7YSJaBwwQ29znJ0C4OZr7njktZcQJkTJ9slv4F5hA6rj6ORu9n/U4Gbo+R85
	 yZofySrHn5864R5bXx6XaNBr6khy/lh4cyTdzFzBVGxQ8N+LX9oBWmxVhk+onzz5bI6nZ
	 q/iU5ZfBFkbXJhIlfrGfXM4iyeIWIYYpK4N2alU6dnWDQLkHNKnFOgniSoACyNxfcEpFe
	 nEYSU30saNJUb6lIhsVHPNxtoLS+d4ol4SQ9T1PYBdnraPzQKAF67bZ2FHr11GVXiRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KEvfV77e;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F58606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F58606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KEvfV77e
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 22D834E41819;
	Mon, 30 Nov 2026 14:28:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DA6466007C;
	Mon, 30 Nov 2026 14:28:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4C6AF11EA02D8;
	Mon, 30 Nov 2026 15:28:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796048897; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=lXwOCw1CrnTini5ZAZoAIyJF0XCxr7TGai8VtWViuJA=;
	b=KEvfV77eJM2n/ttldgvj+ila7qD/fW7Ef35b1lO8T4STCDSZWLzF6KQfDpDxTw6qiGQASE
	jjs5skohQisk7s9V2QYrmkWNw4QeSj+Blwpp0dQ7Ur/yXM0eB/+7m2VF/K7yG3cyGliya8
	UlmMCzCXZPSvYq+PN7c01OnhjtbUZfJ6OWVojAksK7X907Tdf8PWgL/jOoyO3E+j0Tc5XP
	UQfF8NakD0ktu/ZwsYA3krv4AXgMxRctI+b2GKA5L28TXg7wwyIghqQPj56I/C0+IIYD3r
	H3pXRbcO+2lSMyE60m28OatkkrBIx7WHneREEmx8Pyy4l5h6spU14dzA1j0Zdw==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Subject: [PATCH v8 00/11] Congatec Board Controller: Add storage devices
 support
Date: Mon, 30 Nov 2026 15:28:08 +0100
Message-Id: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43S3UrEMBAF4FdZcm1kJmma1ivfQ7zIz2Q3oJvad
 ouy9N1Nd8EWK5jLMyHfyUCubKA+0sCeDlfW0xSHmM45NA8H5k7mfCQefc5MgKhBo+buaB2PwvF
 hTL3J5z7fcjTw4dJ1qR+5lUTakZFSAMtM11OIn7eKl9d77unjkpvGdXiKC/d1e8aEy/Te2ED1f
 +OEHHggLxuFUGt0zzal8S2eH116Zws/iQ2JWECKTEoKpm0bAgpqT8qVbItImUnVVlbJYJ0isye
 rHxIBRAFZZZJsJQgC+qDaPalWEkEWkCqTxiEGIYMhhXuy3pAlH2KqM2ktaDBeUmv+WFxvSFFC6
 kx6IA3BKd3oX4vP8/wNEMOFx9kCAAA=
X-Change-ID: 20260717-cgbc-i2c-storage-devices-support-b3ee7cea3320
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 Markus Haberlander <markus.haberlander@rosenberger.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

This is the 8th version. I just fixed a Sashiko's comment in PATCH 7.
Instead of checking if data returned by the Board Controller is zero, we
check if the computed frequency is zero to prevent a division by zero.

Best Regards,
Thomas

Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
Changes in v8:
- PATCH 7: check if bus_frequency (instead of data) is zero. 
- Link to v7: https://patch.msgid.link/20261127-cgbc-i2c-storage-devices-support-v7-0-d0e70fc57879@bootlin.com

Changes in v7:
- Rebased on top of for-mfd-next.
- PATCH 2: add Andi's RB tag.
- PATCH 3: add Andi's AB tag, also remove Cc and Fixes tags.
- PATCH 7: initialize data to '0' and prevent potential division by '0'.
- PATCH 10: make the I2C bus probe fail if device instantiation fails.
- PATCH 11: add Markus' patch.
- Link to v6: https://patch.msgid.link/20261117-cgbc-i2c-storage-devices-support-v6-0-bb070ad3e9aa@bootlin.com

Changes in v6:
- rebased on top of next-20261116.
- add Lee's I2C patch (PATCH 2).
- Link to v5: https://patch.msgid.link/20261103-cgbc-i2c-storage-devices-support-v5-0-ac11f23fae51@bootlin.com

Changes in v5:
- mfd: fix error message in case we fail to get session handle.
- fix I2C bus names earlier in the series.
- Link to v4: https://patch.msgid.link/20261002-cgbc-i2c-storage-devices-support-v4-0-eb42e0f1df59@bootlin.com

Changes in v4:
- Fix struct cgbc_i2c_platform_data comment (kernel-doc warning)
- Move struct cgbc_i2c_platform_data from linux/platform_data/i2c-cgbc.h to
  linux/mfd/cgbc.h
- Use MFD_CELL_NAME macros.
- Link to v3: https://patch.msgid.link/20260911-cgbc-i2c-storage-devices-support-v3-0-594b53fbc5ea@bootlin.com

Changes in v3:
- rebased on v7.3-rc2
- use PLATFORM_DEVID_AUTO for child devices
- move I2C bus and I2C device definition in the MFD driver
- Link to v2: https://patch.msgid.link/20260811-cgbc-i2c-storage-devices-support-v2-0-3efa998e0ef5@bootlin.com

Changes in v2:
- i2c: fix typo in CGBC BIOS EEPROM label.
- mfd: make cgbc_devs const
- Link to v1: https://patch.msgid.link/20260804-cgbc-i2c-storage-devices-support-v1-0-fed38510671c@bootlin.com

To: Thomas Richard <thomas.richard@bootlin.com>
To: Lee Jones <lee@kernel.org>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Werner Gartner <Werner.Gartner@congatec.com>
Cc: mfd@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Cc: linux-i2c@vger.kernel.org

---
Lee Jones (1):
      i2c: cgbc: Propagate hardware errors when polling read status

Markus Haberlander (1):
      i2c: cgbc: Fetch the status of a write transfer

Thomas Richard (congatec GmbH) (9):
      mfd: cgbc: Fix use of negative error code as valid session handle
      i2c: cgbc: Use real I2C bus names
      mfd: cgbc: Add I2C platform data
      i2c: cgbc: Use plateform data to get bus ID and adapter name
      mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration
      i2c: cgbc: Add support for fixed frequency buses
      mfd: cgbc: Add virtual I2C bus support
      mfd: cgbc: Add virtual storage devices on the virtual I2C bus
      i2c: cgbc: Register known I2C devices on the bus

 drivers/i2c/busses/i2c-cgbc.c | 164 ++++++++++++++++++++++--------------
 drivers/mfd/cgbc-core.c       | 187 +++++++++++++++++++++++++++++++++++++++---
 include/linux/mfd/cgbc.h      |  16 ++++
 3 files changed, 294 insertions(+), 73 deletions(-)
---
base-commit: 5a8fc2b762fdd22698dc10449a960a892e43192e
change-id: 20260717-cgbc-i2c-storage-devices-support-b3ee7cea3320

Best regards,
--  
Best Regards,
Thomas Richard

