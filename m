Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826882;
	b=wRGXMzJNPQOHdyW+NI10VnJVj9++TScnZ0VFvBuOZLIbSW4tcOTLPqK0D/ljCC/7tlgB
	 AnMGIH2rVocf3M6Iw+2u73S9qC33l68na4YvjjcRGtlXxbuI+j6sZpwdryDAwjH43UFq6
	 A0inKZhuXBQySJuEQr6iaR3cnESdxIIKCIkaDyNQD//tb/LWmCGaVlSsaVzVwcIayFcy4
	 bLg+EbOu/80E+3sgF+YOt55tjde8qTOYrPYtvpqocdtHr/mEXFHifUiG9U9ri67V/ENKV
	 80nBBeJPmufYp+4Dc515ItW6zg6/lSIRkWxeTLscUU/44l3+bQV1b2P8JWFVMOKdZnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826882;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=qJ9ZceT521M86O8W0EWVDx24wYmVO7RAF72FWhqwYaQ=;
	b=vhqOLzTaW0ydWZYc0l4niaD6dH0jw7wvaR4ow+XAc4TlyQ7ItP7bv26IA0DZANVVUSSZ
	 25g9ZJYrBYQoX4x+48a1lZGllj2hnGs1RR+z6j8IpuhUf6Dm60Z3EyTR4T5iGWH01OI+8
	 5WnZ1mHZUAfCc3WYAgnOU+EXYP8rd2aay19nFR7BX8Fdd5znObhDMxmkS9ubk0+9EpPWC
	 5N7egoTeIP7DqsVMnAvvFHQm8CgxPG55fu84ebMCgMnOY5bNKzrnjU4evmNBcKvKQosRu
	 NZBs7auM9m2j152AQJoudKMD68ovAleplnQhcxHbeou1/fRMEMFKwZBw96Rb92JuarQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="b6/WD3Lm";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AA3606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AA3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b6/WD3Lm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E35024E4192C;
	Wed,  9 Dec 2026 14:34:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B182E601DE;
	Wed,  9 Dec 2026 14:34:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CCCB311ED19DF;
	Wed, 09 Dec 2026 15:34:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796826878; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=qJ9ZceT521M86O8W0EWVDx24wYmVO7RAF72FWhqwYaQ=;
	b=b6/WD3LmeVzrt6WXEDMXyUY2e9Nn0GrejQQxEREPZyH+iA9Ottb6kDKkBgms2ulCAJa1xx
	4TQv1l5gAFn/pmvKbHhCKZ66QY/ROe5NiNPr1aSANpEjjqh3I+rq0qotVJYWSiBRzgnWHx
	vmlb9klKNv1TW0vbkQHoYJVWeTJdQtpZDaP3Lgaxjesgq8VSXjpymmUzTO6nbBVXUUP+uC
	nvd8L42qqUMPOwAIlCEp66l3ocuD+cdxtVqwA2XcSrBNFHLYbRduTA10HbbFbkXY8CCTOW
	rjbXWp60Y73O62KSz8XLjWLmNlHhDcuPBbvb7s6NcXz9oK8DX4vrHZXaTBgATA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v3 0/2] mtd: rawnand: cadence: Misc fixes
Date: Wed, 09 Dec 2026 15:34:31 +0100
Message-Id: <20261209-perso-upstreaming-rawnand-fixes-v3-0-84d26960c071@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NTQ7CIBCG4as0rMUALTS48h7GBT/TlsRCAxU1T
 e8u7UpXuny/SZ5ZUILoIKFTtaAI2SUXfIn6UCEzKN8DdrY0YoQJSqnEE8QU8H1KcwQ1Ot/jqB5
 eeYs794SEO93W2nIpLDWoKFOE/VCQy7X04NIc4mt/mOm2/m9nigkmRnLRUM05MWcdwnxz/mjCi
 DY9sw+RNb9FVkQhraatsqTV9ltc1/UNF5bN1SIBAAA=
X-Change-ID: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

Small series fixing a report dating from September on the Cadence
controller.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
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
Miquel Raynal (2):
      mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
      mtd: rawnand: cadence: Resize the bounce buffer before the BBT scan

 drivers/mtd/nand/raw/cadence-nand-controller.c | 48 +++++++++++++++-----------
 1 file changed, 27 insertions(+), 21 deletions(-)
---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
change-id: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

