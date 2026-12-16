Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417517;
	b=jLUwQ3jDVr9DBKM67u93+pSW4N4e4ccTZJCad8VcmGOa1u9DgkQTwU5+af0AQ3xehHXr
	 FZnajR8d9zraMBlmBVB8jL8SgC8C60Ftzt6kBEEysVNeAu6VZlxu8cseEQOinLfPfaNeZ
	 5wGyR0hFX1ySKOIqL0AsqImiJDyQVlPWGJJsH6qPTZf2VUS1Pjyw9zIjNTGov9K0AJ+g6
	 XheWsi/wHM1xezoeD3ueXrTfMfbGjnY9MowTgWBaIfo8uhPIskpIkg6ofaDdzRy/RJPEY
	 KuGsr/vpb3wI3lSNoFRcOaOclK9EebrnO1tXY1tKpnyXJZ1grz+8K7+xXrDVtH3Mx9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417517;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=yY26baVagnrZF93arISTZVtSfIX0QhZrN0X98S8XjI4=;
	b=z8XhUv5RbMMrvX4VY615EdtmMe8zKyEjrWySmUdLoLDfEqyL6Je6Xp9PX5vkAXSzY/A+
	 Wp9ZrFGo7STJd8rZeO1aYz3pCQ+u01I7a9+q10HArDb9whkcMii4VOHAPct6cC3mFoZBg
	 V5Td8/eZxfbkXZuwlPhWFJoSV8/6MAkF88FxWCHY0DOTY63BHIMqasVfmV4wOBgeehg4v
	 B5G2HZFMv+qI7mgYKMbJq/3V7S7/gjW39TrdKHhFcYbXrk1WYE4D6tRMUDka8ZENuFGBt
	 DjMHT8GtWk8+RgVSOC8qxqQKEx4kiXF43qt2CbDD9g8Cr7mMi+BFSvKU0zBdUl9DSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TJdg1pnj;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85412606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85412606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TJdg1pnj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DA78E4E419E0;
	Wed, 16 Dec 2026 10:38:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A74F560887;
	Wed, 16 Dec 2026 10:38:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9A4B5103C16ED;
	Wed, 16 Dec 2026 11:38:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417509; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=yY26baVagnrZF93arISTZVtSfIX0QhZrN0X98S8XjI4=;
	b=TJdg1pnj46sa72GCoiD4+2va0zBxPaQq9EkC3y4My03TCmIbWTjCJtZ/+aBmFDBDcjxWp8
	L5ONKbOYXoM/KAbp6Zc5jmGCwWap6WpY7NlJ6oJB+mI6fIQjmDGPNL6r0VEDmOLlEjhIxL
	Kn/3SCHNVn0ET8ODoqMJc+FOWKtFsU2KM+mlF8eeHOoKpoSPSOrsfcwqSZq1bo2r3Nq52s
	xf38PSHkdFzufdyTaO8l+sZ03Ogl6uf9WezN+XC2M8Dv3YLAy507l2QqJc5nxv0gk93Xv4
	lOaf1OQrKyZ5mD4/hFqPn8d17Z/RIP4GTcXc6P3Rm9NSyfHJAeWHose4pZRu7Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v2 00/13] mtd: spi-nor: winbond: Add support for the
 W25HxxRV family
Date: Wed, 16 Dec 2026 11:38:21 +0100
Message-Id: <20261216-winbond-upstreaming-spi-nor-w25h-v2-0-3be65906a0e1@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WNQQ6CMBAAv0J6dg1tUxFP/sNwKHSBTWRLWgQN6
 d+t/MDjzGFmFxEDYRS3YhcBV4rkOYM6FaIbLQ8I5DILVaqLVFLCRtx6dvCa4xLQTsQDxJmAfYB
 NmRE6g66qddlaeRU5Mwfs6X0sHk3mkeLiw+c4rvJn/4ivEkqotEXX10ZrU99b75cn8bnzk2hSS
 l+O6C6Q0gAAAA==
X-Change-ID: 20261211-winbond-upstreaming-spi-nor-w25h-c5ed7930ba18
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

Hello,

This adds the Winbond W25HxxRV automotive 3.3V SPI-NOR family, one patch
per density. These are automative parts, with ECC.

The -Q variants share the W25QxxRV IDs and are discriminated using their
SFDP revision. -M parts have their own JEDEC ID.

Test runs are given for every part, except one that I do not own.

Thanks,
Miquèl

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v2:
- Drop the QUAD_PP flag in low RV-M densities, it is not required.
- Discarded the two other "findings" from Sashiko.
- Link to v1: https://lore.kernel.org/r/20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com

---
Miquel Raynal (13):
      mtd: spi-nor: winbond: Prepare introduction of W25HxxRV parts
      mtd: spi-nor: winbond: Add support for W25H64RV-Q
      mtd: spi-nor: winbond: Add support for W25H64RV-M
      mtd: spi-nor: winbond: Add support for W25H12RV-Q
      mtd: spi-nor: winbond: Add support for W25H12RV-M
      mtd: spi-nor: winbond: Add support for W25H25RV-Q
      mtd: spi-nor: winbond: Add support for W25H25RV-M
      mtd: spi-nor: winbond: Add support for W25H51RV-Q
      mtd: spi-nor: winbond: Add support for W25H51RV-M
      mtd: spi-nor: winbond: Add support for W25H01RV-Q
      mtd: spi-nor: winbond: Add support for W25H01RV-M
      mtd: spi-nor: winbond: Add support for W25H02RV-Q
      mtd: spi-nor: winbond: Add support for W25H02RV-M

 drivers/mtd/spi-nor/sfdp.h    |  1 +
 drivers/mtd/spi-nor/winbond.c | 70 ++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 63 insertions(+), 8 deletions(-)
---
base-commit: b959ce1616ce07c2426f180aa5b728669955f311
change-id: 20261211-winbond-upstreaming-spi-nor-w25h-c5ed7930ba18

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

