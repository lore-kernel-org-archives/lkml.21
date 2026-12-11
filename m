Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990487;
	b=1oCvI2y75V2wj3AWGNSAMwQQValyr5QeSjVQF+NA4KQZUwb+t2DSNQ9TDDLbPDdqn7Pp
	 9xqNNVCbBf9FOdMRD9UfjLLs93vPc6/SuxlHYX1vuvLw0LTNq74ESBQRxCn2PqhykiuUr
	 B/Ru5+IjCWgFhgPh+oZbo4MHB/sOAuWuZOIMEbNOAoXyNhw+CueLAjAtcpWQZa2hHHHJt
	 Uv6GPMI/7vYYD1wOLSjYJJ340chIIbGJry3GhtcICUIh3+7vkUb0T9/4MS+8vkCuu9Inc
	 3xIJr9F80QhR8KapFsTTnr1ZMTTAKe7WGlu8XD8/WAycuDa3JxqxHBSm+gHgiERDDNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990487;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=7JJLcZwjtSC3aJE1LIDeg68ryYCxZmYiYTMRL6EArI8=;
	b=Nf6D676FKGtHDwYSzmbixzX0HsQzs5S4OuYig4TjRJLCxh5lrWum+AelZTuQJeamrV5m
	 pIZJ6FZirrreNNlsGG7J3qQHmrmdPBy1xY/o0DEod6zHtIUoajsEW7olZRdPb3McNv9+Y
	 HW40M6Bj2ArUauurkgsb9HXbHvjYjDRkj2MyRlSCqUNgITroyJzwymMYwaoKcihnAGz14
	 ZbI1L1FllgjeopGEQQRJtEfbOn8IP5DfTF9MTY/H3zeQYULWW7ntdxdxAq/MPXWLH8j3/
	 s3piXJQiQdqZGJJrugjdOFwdMct/DJxaLAv3ufydItfH4SIks4XDXqnaT/bPZpw7z3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DtJjMzyn;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C57606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DtJjMzyn
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 397F94E41968;
	Fri, 11 Dec 2026 12:01:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0580B60223;
	Fri, 11 Dec 2026 12:01:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2307111ED00CD;
	Fri, 11 Dec 2026 13:01:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796990480; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=7JJLcZwjtSC3aJE1LIDeg68ryYCxZmYiYTMRL6EArI8=;
	b=DtJjMzynHXpHJH2/4j6s+OJCaORO/b3Ggcm+VQTpfpO5k6HzzvLowoMKauZeNqyfg6IFFf
	L7FmMzmm9OVO3fDYVnSiXN8P11XCrt3dAVSmXu6fYb5Q/DEM5Vzo/Kt2NvIMcYdC/9xTev
	1tqnot4eEc8iY47wVXAJVOX4EPCy6C9ZdRQFX4rGUKRA56Xg7HBT9tjvYE4aU/hOceXMfG
	kKa6LGub8tayPdwXIqeWUJ4qr5XYt4SmTC9hYWA6Uo50CEssahmn6Bx1pBqy2h5T70nPOM
	jDelD9aeNgKqr8YpOg6HBzq6eOQxkWAqtgKBFxfrDMUf3LWSMgxO0iHguTtgxQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH 00/13] mtd: spi-nor: winbond: Add support for the W25HxxRV
 family
Date: Fri, 11 Dec 2026 13:01:10 +0100
Message-Id: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3NPQ6DMAxA4asgz7WEg+jfVaoOgbjgoU5kU6iEu
 Hujjt/y3g7OJuxwb3YwXsUlawWdGhjnqBOjpGoIbThTIMJNdMia8FN8MY5v0Qm9CGo23EI/49h
 zuty6doh0hZopxi/5/heP53H8APfd0udyAAAA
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

