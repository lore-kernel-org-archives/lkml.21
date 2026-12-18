Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591861;
	b=syouLMleC6se2XPXfxjJ01qykIpPTSNFgNWvAW4C+tGpapI8c11scSiUOv0c218+aWzU
	 CUfB3Aywm26XVOUMl86n4WAKF4TA+lB7z7tZWVFvjTGpu1juxerxj5sS4E+5Xr/UskXb3
	 c9Nrq0vQbricCn4eL1FttpHc2joW+uhcfn8Et0gowJWTkVhvr3/nY+qdWDiSrQJVWlwTR
	 hm9xYCISDubWyKXeXtf9LnwRzwnn0G2hbZ+PNXWeirrjgbk7kp2XbFsfkV8blbzAuhcjd
	 fYF5Dc0ITS9m2aQMS8JAe2jPBKJpovBryEzkOWrErUU4o+Yfp5WJNa+C5mazzGYb7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591861;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=9I/uWSVCm/XPWHgtB3Jw02s2TGLCgV/riSw3dzCWx5s=;
	b=z3ZicQzWJZ2Vfdrm41yM4fvPI2xOwAd5ndyNIkHrZppZmxTWWlYrt3MKmB50XNaYON5X
	 eqrrXQNmrOZIRNtbmQnK+VHl3PMi66La63IzPKiXY3CSrHgQk8FV3lgDbdGZhbvbGUNZE
	 vQwuO45LkjU3Wd2FqIUY9uTYuMTkweIEuwN8XJhL1NePidsuQkFKjD5+IFar49ppeouXd
	 6RwAhqKqKdUShvqmyxqgflukajphtFL6OQ7JLuF8OVlEIfN69moK1vpKRWR9AaFmAtKKi
	 icG75HxZ9TffHnkXN/iAlvY1nSAa5BsxY21WZalb6JCnYVl+83iyWxedaUStr6Too+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OVd1eTvO;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E2A606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E2A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OVd1eTvO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 056484E41A1F;
	Fri, 18 Dec 2026 11:04:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CBC706054E;
	Fri, 18 Dec 2026 11:04:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 374ED103C14F1;
	Fri, 18 Dec 2026 12:04:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797591856; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=9I/uWSVCm/XPWHgtB3Jw02s2TGLCgV/riSw3dzCWx5s=;
	b=OVd1eTvO9mvkSmZiQo8yOKTqqP2d79wHdUTxAFkZvQBVU5ry/QU0DT5GmdkwRtDtbMSoSw
	llqQvWgH08PuFCkPxhIiLLIlX5NRVScyaQ3fUPHnvz38VlHrrFoWUxsAICT+bH7gQLjX1y
	GCV9c73lzKKnymHDmtlqfuutx31p1gI9/Wk5V+db9Ej6FuISRHVCqh+na5unf4T88ClNpb
	dQdkcqZDUUEU16azYkH7xHya8cos5XM8caBLGKBZ6ZgVMdSyYgcp3RXkoF/a1Xi4xAmF9l
	qVdnURxcYm+ypdeKFp95/56W4IV1R1c8gOJGDgIEtLMDwriD5WUq6OEegVtlcg==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Subject: [PATCH net-next v4 0/9] net: pse-pd: Preparation series for
 supporting the TPS23861 controller
Date: Fri, 18 Dec 2026 12:04:03 +0100
Message-Id: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIACMTJWsC/23NTQ7CIBAF4KsY1mIYaKF15T2MMUgHxSiYgo2m6
 d1F3Pi3fJn53htJxN5hJMvZSHocXHTB51DNZ8QctN8jdV3OhDMuARinFnXapkvkopFA0epWCbA
 MaiDZXHq07lb61sRjoh5viWxel3jdHdGkZ93z9+BiCv29TA9QRFnhPysDUEZV1wjOhGwbUKtdC
 Onk/MKEc2kf+LtX355nX0vTCaltpeQfL9481N9eZK+labFDbVtsPv00TQ/ZvWWCSAEAAA==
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
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Support for the TPS23861 controller spans more than 15 patches, so this
work is first sent as a preparation series.

This series introduces new helpers for conversions between uA, uV and
mW, adds VDD and VPWR power supply and performs some cleanups and a few
changes in the TPS23881 driver.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
Changes in v4:
- Change the fix of the theroetical int type size overflow by clamping
  uA to INT_MAX
- Link to v3: https://patch.msgid.link/20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com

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
Kory Maincent (AddSecure) (9):
      dt-bindings: pse-pd: ti,tps23881: Add VDD and VPWR regulator supply
      net: pse-pd: Add helpers to convert between mW and uA
      net: pse-pd: si3474: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Use new mW/uA conversion helpers
      net: pse-pd: tps23881: Clean up register defines and comments
      net: pse-pd: tps23881: Factor out power policy configuration
      net: pse-pd: tps23881: Use fsleep instead of mdelay
      net: pse-pd: tps23881: Add reset assert action on unregister
      net: pse-pd: tps23881: Add support for Vdd and Vpwr power supply

 .../bindings/net/pse-pd/ti,tps23881.yaml           | 17 +++-
 drivers/net/pse-pd/pse_core.c                      | 27 ++----
 drivers/net/pse-pd/si3474.c                        |  6 +-
 drivers/net/pse-pd/tps23881.c                      | 99 ++++++++++++----------
 include/linux/pse-pd/pse.h                         | 37 ++++++++
 5 files changed, 113 insertions(+), 73 deletions(-)
---
base-commit: e88a6476165f448f65b13e6a849fe1ff71779c40
change-id: 20261102-feat_tps23861-efa9731f0151

Best regards,
--  
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

