Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420045;
	b=YSRKlj0cf6y0/ZsYOVyBrhTW4Jmimky5vy9cdDo2xWqSsIe+7Psr4r2cp8d6phM2k37v
	 bkIdtt6RXnha9g/JbJIBrw8YwUl5dIzSr96Oc2zJe1mh5RwpxEfmfl62a72aumxFS/r45
	 /FMwN9mtWacOYqnnA9lzdzfFhbvhjaeLuxZ92mrtMWzVUZIp7TAlmLXEofkdxPWUvU7oo
	 3I7ADBtsJRv4dIHLlhU+UIH+0WCRNgAbInDJQl3O2oyCwJCT5OnDtYCZTOC7eOBl1szuB
	 kEekN0fm4MJxY5+O13tbbM4swpSNb/eHo15cnpEV3xVmgU1qhhsdbBCDX0fghj0PDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420045;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=q5Oukr9e/g7HbBBTLRahl/hef+ZA5U1UJlTvZX9CRUo=;
	b=I8qX0yjICvHseolKqM+hxggPQpi3/4UBIQ8y7h0FjTooiz2rkBo2UImFQ7942A3o+2qX
	 q+66/mlowsmKgdtXNnuzRh/FgupcqZDU8QmjdcEVUhCvfoxU8gNUqn6yDwF8dzMd9k8E6
	 +XWMloOWvzrh5nd4iS9X5N7SfW30UWYv4R089+TQ65g9AU0Tgt4l2A3tpXCC/TS6N8lNw
	 F1CvHjDYmw01preEtPctrcTz/oPKmEVZofZkHNVfpyo9WT3TQBVjmQJ6gLdkrctfry3WP
	 A9JK0fof0s/JH1HJ4NDHXSGkeagsIiPKuXQX/nE6CG+TONb1ae683IgGQ71g9WNIKGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="xOEM/ajU";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D48606A33C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D48606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xOEM/ajU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2C98D1A18F5;
	Fri,  4 Dec 2026 21:34:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 016A4603C4;
	Fri,  4 Dec 2026 21:34:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 46E3111EA0CC9;
	Fri, 04 Dec 2026 22:34:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420043; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=q5Oukr9e/g7HbBBTLRahl/hef+ZA5U1UJlTvZX9CRUo=;
	b=xOEM/ajUtyeYJkw4ie5XA51KfLLxYq9bwuGrBNQ8J/ixzEtbw6cLDg5DOGAnwqx1t/mwXy
	pUCWHcogRvhNAMJs1NGmAlpI4I8wslckC+RVL3Zw4yjGOP+QwD3OjQH86y5/jvf79YAUz3
	34Xiw5k0b60N4lUIXjzf+Z73xgsE9fcp20gLtlTmTp5Ez18Ep4WMxhcI/LKWmdAoY2rZdI
	z3wJKYANJM81YPBfkRxt/5RMmVgtzK7BV34RSrdSL+QnKExuxDqBrZarMJiu3pO7CU/8iY
	bpMrpeWb4vCAhcq90c4GZOp64pwiMLki4ilgZBr/p4dH7tcUv3SthbcmIOD5ew==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, 
 =?utf-8?q?V=C3=ADt_Kaz=C3=ADk?= <vitkazik@vitkazik.cz>
Cc: tudor.ambarus@linaro.org, m.felsch@pengutronix.de, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261127234301.262679-1-vitkazik@vitkazik.cz>
References: <20261127234301.262679-1-vitkazik@vitkazik.cz>
Subject: Re: [PATCH v2] mtd: spinand: micron: add support for
 MT29F1G01AAADD
Message-Id: <179642004192.1379194.17389260163686699425.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:01 +0100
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

On Sat, 28 Nov 2026 00:43:01 +0100, Vít Kazík wrote:
> Add support for the Micron MT29F1G01AAADD (M68A), a 1Gb 3.3V SPI NAND
> with 2048+64 byte pages, 64 pages per block, two planes and 4-bit
> on-die ECC.
> 
> The 64 spare bytes are split into four 16-byte sections, each with
> 2 reserved bytes, 2 bytes of unprotected metadata, 4 bytes of
> ECC protected metadata and 8 ECC bytes. Add a layout that exposes
> only the ECC protected bytes 4-7 of each section as free OOB space.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: spinand: micron: add support for MT29F1G01AAADD
      commit: 698c62afba5833a3ae20860fce0b22242de658d6

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

