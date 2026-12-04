Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420032;
	b=w6zJWtXquXyflPQb2CIWDS857CwZwzcTDVtrQNvs6+NUt0IGlBmgnhxU5XUIbPeE/qJn
	 DCvU8/VhggATgj5DajL0brx5ngr6qCsX7cw04yzCNKrp7uxhnviUBv+6LZ4uLTnW9xdEg
	 R/61y7uQ1yWETDWA+YgQzIt6djT0WlTgRo539hl2gvj/13Ll5oJj1jrjR9Iwde4leMa54
	 ISthRE1ls7hEC0YGwKMVOdpE+tjujyq89vrH7Udnn9KmDzCKsdd+z/3yHcVjM77aaZiIy
	 4Be1LQsSGKKH8IGHPnlFFDz+cpsLxOoFnjEqjYYM73eWSnJ4hR2gBZf0wB/VMcIZCVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420032;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=mD00K1mjYvcmHDWA8lDiaHybtOuS7qqEB3FzR3byiCE=;
	b=uQu13xm/lVt5QUUdb8371fdgUZoTdXemnQwUMihIR6yB07V+pqVGf3MQv+9Beur8Ilqw
	 7kqknx9skHUk/B28jmnILW0+L+E/FhHlYn42GVJH5phTp+Sqk9LNRfu1AwdGgU3RUZscZ
	 xu42MZK6I+Pzm0b9+YnBJSggxQpaWiLWnL8nzJ+expe8mDX6XqamAel2+kHBqgsW/VT1A
	 xhqwaDdOBA6u6UBmlObl4xW9p8B/OXDYIpIgXPjypSwQEUEvkdHzBhWffTBVFic1U+By/
	 rfhivWFGzpxQ4UiiKqrVK53+EP7lkkWBzmxAxHLC1Nr/kKs7NbO2AfGjc4Nos0wEAUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F+P1jyuS;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C060606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C060606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F+P1jyuS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4259B4E418A0;
	Fri,  4 Dec 2026 21:33:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 12011603C4;
	Fri,  4 Dec 2026 21:33:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E5E5411EA1870;
	Fri, 04 Dec 2026 22:33:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420029; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mD00K1mjYvcmHDWA8lDiaHybtOuS7qqEB3FzR3byiCE=;
	b=F+P1jyuSx6BX8OiwXhlKmzTq2f7s0Wwxse8Lu4xsjRQbttv61D30ScS0zFSVR1mbOWU0zC
	1SacYdUJk1hk6eFW89pNX9wKEIW653rjAYR+GdUIw/qCDmhNnuBukq+aKcTA2G0jT01K8/
	m8QmEqnDQ/uj9sAby6tmLsoyFgVoUDcnBxeXxB0/+6EYmuXSmEgnUTyb67rk6y8iEfMbLd
	Mdm7J27teGau0asHOYzM3hNdCCbaGCEkTtBO1/wOOaYrV0CotgFIgacwQKxCYMstOkmR4v
	WOVe9wGmbCv2JeDM42ZZqA0x7SbMizG1fuV8DGksWU907Rn4MWqoDfJHsZj6LQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
In-Reply-To: <20261120-submit-atmel-nand-irq-teardown-v1-v2-1-7460e7c8c163@gmail.com>
References: <20261120-submit-atmel-nand-irq-teardown-v1-v2-1-7460e7c8c163@gmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: atmel: keep the HSMC clock on until
 the NFC IRQ is freed
Message-Id: <179642002749.1379194.9675713372416004917.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:47 +0100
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
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 20 Nov 2026 09:00:53 -0700, James Hilliard wrote:
> When the Atmel NAND driver is unbound on a system using the legacy DT
> binding, another device on the shared interrupt line can still cause the
> NFC handler to read registers after the HSMC clock has been disabled.
> The remove callback turns off the clock, but devres releases the IRQ
> only after the callback returns.
> 
> Register a clock cleanup action before requesting the IRQ. Devres then
> drains the handler before disabling and releasing the clock, both on
> removal and when probe fails after requesting the IRQ.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: atmel: keep the HSMC clock on until the NFC IRQ is freed
      commit: 9ac2b2ea83e06e586341c94bb7f41765db7d623f

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

