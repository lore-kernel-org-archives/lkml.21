Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415131;
	b=Yd+ljMHp4jvhGFT+bYitf20Rgrt7H6LS4KhpvPS24c/gPJ8/PTQxMz12pfxXSO6RyMpU
	 J4UMkdUHQEpX1+lgFVDd50AvVoXMyOAOLRyv07yCXHwfsYwPLVPC0BXBM3lG6UbbqfyIz
	 gWnB+p1Vo8GFIl6zqxZTGYkuLtQQmDfGQAr5C3NDeRV7iP87cT32ze0v78mxDo9vcr8JD
	 Y4R4nLxTom25kelVMUGfBbZ4A7Np8DWIYgWrEqHW58lu06HbitbsVqxkYFij1IKp4jBML
	 ht3ocwRjXeci4763ijInSQWVs/kDrTPnmgVSrSl61MqLECMbvBqJ07Kpsaho8QVINlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415131;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=ZIKwF6S41i6+OSmUX83SPueOsAyr+K/bVB4Nbo0iy3c=;
	b=RjV8eURi0bpDf40q8qkycjdfT6aWzAmRf0JJRMfITHPGG+ZDeNrwZBo10ZS+JZj0RLTm
	 E51JmzqmvEBcF35MzgkcXApKjNtEusmaoX5R1tOURcVkRAuXGavPrT8UziR05bq66fb0R
	 mTYRRJaAYgdvZA6vFLmhqLObdMiSDE0SDxsxyibkYGfZ0Bf+zMglCuzCRUvrdTUSvNyUe
	 wC7PE1a8UROe6aA8AeO3+9gXEI46lkcnXxAJSIBq77m8u0UA/8eR0oKFgC63etF/HS33e
	 DFEdO3JmW5vb+8Bw8n4zPqp1rQQx8TrHt9RHy+AZP5TQTycGDWM7ZkbbGpuPf81xqWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oQfKun9B;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B3F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oQfKun9B
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9312B4E419E0;
	Wed, 16 Dec 2026 09:58:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4FC5D60887;
	Wed, 16 Dec 2026 09:58:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE336103C1EAA;
	Wed, 16 Dec 2026 10:58:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415127; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=ZIKwF6S41i6+OSmUX83SPueOsAyr+K/bVB4Nbo0iy3c=;
	b=oQfKun9BaoYaqqC+C0fet8apxMg22eZ6bhgV+P4jZkdhsLG/sl04sRMNMku1jQQpO7nFpa
	sjq7BWKjDxzTPQQLP8h+8wk22z4czchi9m5/ixK36i/OSmqbfSv7y4rOa9Nr/T2Qik2jnv
	ELTmTRRrKR44lFoOPk8aXIrm4W8lICynl11AVzdgG+Qs9jF86r97CH+N9A3nwFpjEFfWjj
	zHsMaVyuvjE6H+Q0dGtf+786nk+QMZ+Vu8bxmCXh1O+Ds3lMo0Q7gg2ZfeeveJkgXNISkP
	Z6z4A0OqndCiVz7KYwanYB6eSf2P6un//UcO7rDIiZnC7fkGRubSTz3BEw9lfg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v5 0/5] mtd: rawnand: cadence/nuvoton: Misc fixes
Date: Wed, 16 Dec 2026 10:58:25 +0100
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OS24CMQyA4augrJvKzuTRsOo9UBd5DUQqySiZD
 q3Q3L2GTalYwPK3pc8+s55aTp1tN2fW0pJ7roVCvWxYOLiyTzxHaiZAaES0fEqtV/419bkld8x
 lz5s7FVciH/N36nz0ZvBRWR0xMFKmlq4LQnYf1Ifc59p+rgcXvEyftxfkwCFYpSV6pSC8+1rnz
 1xeQz2yi76IG1HIx6IgUdvo0bgIxsd7cfgTBTzx40Dim4xCWw0BDN6L8kZEeCxKEoUUo1fWEGz
 /i+u6/gLPlOOsxgEAAA==
X-Change-ID: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lee Jones <lee@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

Small series fixing a report dating from September on the Cadence
controller.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v5:
- Drop the use of a the controller lock to resize the page buffer,
  instead move on to using two loops for the registration (one for the
  scan, one for the registration). This avoids exposing resources too
  early.
- Add the Nuvoton fix (similar problem as in the Cadence driver)
- Link to v4: https://lore.kernel.org/r/20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com

Changes in v4:
- Fix the resizing logic.
- Make sure we do not copy stale OOB data.
- Serialize the resize to avoid a possible UAF.
- Link to v3: https://lore.kernel.org/r/20261209-perso-upstreaming-rawnand-fixes-v3-0-84d26960c071@bootlin.com

Changes in v3:
- Drop a patch that has been applied (from Frank Li).
- Rebase on top of nand/next, fixed, conflicts.
- Link to v2: https://lore.kernel.org/r/20261124-perso-upstreaming-rawnand-fixes-v2-0-69db17ad07bd@bootlin.com

Changes in v2:
- Add a patch resizing the bounce buffer before the BBT scan, which
  fixes a potential heap buffer overflow reported by Sashiko.
- Convert the buffer mapping in cadence_nand_slave_dma_transfer()
  to dmaengine_get_dma_device() so both ends of the transfer are mapped
  against the same device, again as suggested by Sashiko.
- Link to v1: https://lore.kernel.org/r/20261119-perso-upstreaming-rawnand-fixes-v1-0-0c95641b550c@bootlin.com

---
Miquel Raynal (5):
      mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
      mtd: rawnand: cadence: Only copy the delivered OOB bytes
      mtd: rawnand: cadence: Size the bounce buffer correctly
      mtd: rawnand: cadence: Scan all chips before registering them
      mtd: rawnand: nuvoton: Scan all chips before registering them

 drivers/mtd/nand/raw/cadence-nand-controller.c     | 84 +++++++++++++---------
 .../mtd/nand/raw/nuvoton-ma35d1-nand-controller.c  | 24 ++++---
 2 files changed, 67 insertions(+), 41 deletions(-)
---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
change-id: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

