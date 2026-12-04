Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420054;
	b=2bktQH/6HGmjAjD3a++IPGOBmiAF9wqwkFN6WypwqnSieZupK/M/HPQgfd7Urw9xjADm
	 VoESzBEQLyXj6J2Iki5Y4MrkPxudthB5tyztt8WGz3SsEAQSX5HtbAPiB/6tLuYqu3v3R
	 C8I7WzDopZ3qa3sP/Y9649qqo2nlg2uf8E7tuF2JtEBLydLi7hHJ2Hftn6c5AR7D8I1GZ
	 wvyWkd0mAJ5aq1e1v9jRS6HLGl1wUqYdO4e6xlVm6+zdurCZ2xv7R/qG7GoujBtLqbYS8
	 fIkIaavOP237sEz/yEJcAxNTzKwh4u2WY/LyTn2JRUpaJc0T1PCAp7w6B6NGpEpY1eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420054;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=D8Q1RWnIwImSakn4coGA195HwP7upOmwhKbb8WRYW0A=;
	b=x6K9Sg2Shs8b0HxuMVeP/X/H22w7cBJ5Hb5T36UmeP99i1JoXirkMmF79e+usOVobCgy
	 PplkAGMeCdBKQ9DQHcBC+THwCORw2okPlNTLS/xSpp5D8pTkQdgbFVUr/SKgaJRo1XWvK
	 HZFaCOBLGm/wtQCeov/3+qmlDl5WOJgZhPcKCkDAJfXm1qvchSkcWhSbqv5KFF79Ls3Bm
	 trejcWZQXPtTsPoLkxmQJlOVB1E1rcm8D6C6YVtEYcT9CzCZrwWHkpv4I5OsevGGz2YD5
	 szwVu2G0apLqx8yXFZiwHBdVYeht8xvpfBzsDRNXhzTupXeewHgFZquhBJTVKVwDeEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nzJIENi4;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40E3606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D40E3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nzJIENi4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 977604E418A0;
	Fri,  4 Dec 2026 21:34:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6338A603C4;
	Fri,  4 Dec 2026 21:34:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C157611EA1870;
	Fri, 04 Dec 2026 22:34:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420051; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=D8Q1RWnIwImSakn4coGA195HwP7upOmwhKbb8WRYW0A=;
	b=nzJIENi4MYAGRyqSWj59TOt7j6DmT12b9GLeRMe8nGnaL1FQLZCtNzLjGwVCN1GfaXJaYl
	iAKM7NcXN68klZctcwZrDTsn0ku2r+frVo9u0awPsWP3fIozk9lMuxtNVJhPC8tIgpOp6K
	BZadWWQ91ru2QM307k3EeBGUSgIMEh9VqA7lCaOKh9Bi7G5d78g6oOkzlC0lRRGp2nFSFA
	y/OtUemOBEI/BPQK1yVYPSadxNWafYbNG7fbKoLcGUekgdwDOY7vhIP8nZHf+IPhH9hWQp
	r3Tzc8FZEyP7Jku5zhZHPv0b2N447VN//6JgyXPBbYD79bOYGXN6aM81ZlF4Nw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: linux-mtd@lists.infradead.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>
Cc: bcm-kernel-feedback-list@broadcom.com, 
 David Regan <david.regan@broadcom.com>, Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Sasha Levin <sashal@kernel.org>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Han Xu <han.xu@nxp.com>, 
 David LaPorte <dalaport@amazon.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261201190503.4023210-1-florian.fainelli@broadcom.com>
References: <20261201190503.4023210-1-florian.fainelli@broadcom.com>
Subject: Re: [PATCH v2] mtd: nand: spi: add Etron EM73C044VCF support
Message-Id: <179642004757.1379194.12253818862084283588.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:07 +0100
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

On Tue, 01 Dec 2026 11:05:02 -0800, Florian Fainelli wrote:
> Add support for the Etron EM73C044VCF SPI-NAND chip (manufacturer ID
> 0xD5, 1Gb/3.3V, 4-bit ECC). The device only reports four ECC status
> states on read, so the exact number of corrected bitflips is not known
> for the "some bitflips corrected" state and the maximum for that state
> (3) is reported. The "correction limit reached" state reports 4. With
> a 4-bit ECC strength the MTD bitflip threshold is 3, so any corrected
> bitflip is reported to upper layers as -EUCLEAN.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: nand: spi: add Etron EM73C044VCF support
      commit: 3775fbe490a7bc81b2267ce617f68ab1adf8d07f

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

