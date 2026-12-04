Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420026;
	b=Z9MgHXeYZIbuHuU/uYcdlfu64VAjLDT6Uyo496NeoWiZL9Xcnp52Q3VErUcPSGBmmq87
	 We4c4TyBEtNImthgwHvfKcbyQWGibxY/fNMGKfv8lp5hfvO0kX7tO+Ayj3JjsBLzmqkhh
	 YyyeJe/VzASE2ROC+JGjVlNqUPSTX51toXityOFiFJ60n1INHQ77dr7cM+Lg8Ux71eFpe
	 fRzP6O1426XaPn3ozGvt/refAtfHwMcjR+Eql+ity9C96hh+rSqGjahhhZlWAA7rciFRl
	 E7EMu1fRZq9wHVfNHh2icJ4pT/iUu0iBTtxgKa8Dkq0J7vpdtyA+/QAgMgXLr/wepIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420026;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=UuVrm4aAtA2C62w/b8aq7Gi5u6g492tFB+8spMCz+r8=;
	b=dD7VK/KyOBKTqG/nyx2mdDpHfFtTpH8gzZAKAf3UlGIydMx1DjKkXbv028raDv9LCzGb
	 4T23xWA5qtsAhKfSPHHgB9E0eU2K9RYp3xk2jS+mN1273aKleTB1cRNc1GSIwQ7lWkEL2
	 w0beq2CaQ42z3Wcfh1jFiv8qJ5SbQPxam7l99/lAaHUuMmnw+gbTyO7ejoIR4jIDc37db
	 DuIQf8pR+dAfkx4b64bz3lUpzPDkE+9TO3YYz8sUhLZWzGoRtMYofDyygnfKi6Tq89cPc
	 YP6IUHEj4gsiXI4aODv32Qh1KyOJac9iC/Eh2c+tIbNJ95y/UEJXHQLUgOtYYDldCLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Nrcb/QUo";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63380606A338
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63380606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Nrcb/QUo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 07760C026DE;
	Fri,  4 Dec 2026 21:33:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 06724603C4;
	Fri,  4 Dec 2026 21:33:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0462E11EA1870;
	Fri, 04 Dec 2026 22:33:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420024; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UuVrm4aAtA2C62w/b8aq7Gi5u6g492tFB+8spMCz+r8=;
	b=Nrcb/QUojLLsf4Bc/iiLC1tGIGsSqSSuXiYWxYDzSHEQ3gyLbeiKRw4GQdJKcgrCdpfvZM
	3ZZIi8OPKRLoBoinI1XGputNmkhhmMjXegX4fu3G/WfakcqgsQ/JTzSpexIXm4faOXOOnZ
	7WhpOlW3bXSxyjYZ0oDNPB0nofBOlrRCnWEzLb3ERPUqbcy0SN0x0KkjjbW8CAR4lrDcWp
	SuC1Xw5FYGxU0z6SpNmPTGb7TAD7hu7spPxIevYfNfObckf1pIWBp/0PEiE0rBHwvaousT
	ThExFi1oLhWeWR1k4PJni7HlopGu5KVeT5VX6VfvlT6k+//63S1PTSX1nXzDEg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Daisuke Mizobuchi <mizo@atmark-techno.com>, 
 Dominique Martinet <dominique.martinet@atmark-techno.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118-winbond-master-w25nxxlvw-v2-0-55956313d6cb@bootlin.com>
References: <20261118-winbond-master-w25nxxlvw-v2-0-55956313d6cb@bootlin.com>
Subject: Re: [PATCH v2 00/13] mtd: spinand winbond: Add support for
 W25NxxLV and W25NxxLW chips
Message-Id: <179642002187.1379194.985138908207606508.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:41 +0100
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

On Wed, 18 Nov 2026 18:08:17 +0100, Miquel Raynal wrote:
> These chips mostly reuse the existing infrastructure and have been
> tested using the mtd-utils test suite. In particular, I wrote and
> contributed a new tool to ease continuous read testing:
> https://lore.kernel.org/linux-mtd/20261030144108.2211604-1-miquel.raynal@bootlin.com/T/#u
> 
> A bit of reorganization and renaming is being done as well as
> preparation.
> 
> [...]

Applied to nand/next, thanks!

[01/13] mtd: spinand: winbond: Fix an OOB layout inconsistency with W25NxxLW chips
        commit: b2b807ba5250f40ccc69b4a843bc869cf8010884
[02/13] mtd: spinand: winbond: Generalize the KV OOB layout
        commit: 1d85251ba8e06d66ecf9605b0bff8d45d9afbb20
[03/13] mtd: spinand: winbond: Generalize the LW OOB layout
        commit: 204fca5d4a3e4b445f51c390a71d5159e9e61a44
[04/13] mtd: spinand: winbond: Rename the ->set_cont_read() helper
        commit: b0c9582e57f864be5a7118c22ea82b9c31724028
[05/13] mtd: spinand: winbond: Rename the ->ecc_get_status() helper
        commit: c54e6f98574139ecc617139eb252eba355b6002a
[06/13] mtd: spinand: winbond: Add 1S_1S_1S continuous read variant
        commit: 4fe240d1fb6f8e9dc579be44668248957c7e970e
[07/13] mtd: spinand: winbond: Add basic support for W25N02LV
        commit: 2534cda24112d80a53f2b329720da8ed2e61c8e9
[08/13] mtd: spinand: winbond: Add basic support for W25N04LV
        commit: 27534302acadf6dc2f39ed522be3442ea1db1b69
[09/13] mtd: spinand: winbond: Add basic support for W25N02LW
        commit: 18df4d2bed8ec67e2f22e2be5b16adc307dd2cec
[10/13] mtd: spinand: winbond: Add continuous read support for W25N02LV
        commit: e81c441547c8f74447705b5e641a42abef82c72a
[11/13] mtd: spinand: winbond: Add continuous read support for W25N04LV
        commit: 724bf00bbc99c503a13c3b058f63754bf109f6d7
[12/13] mtd: spinand: winbond: Add continuous read support for W25N02LW
        commit: e0222e62cf4195ea0f0618b829a0d07e0080115b
[13/13] mtd: spinand: winbond: Add continuous read support for W25N04LW
        commit: 908d527eac0788631686de902416b0fe4fd94ad3

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

