Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420049;
	b=BbR0H6uq7bvfCq33C95r3EgnST12YXD9qLyhVxHe5xgV2ngfx3t5Kw/49E0m/RQgQs8T
	 nqPHjKhQdPtvR72S7XsdVqCkXr5h191+6kd+GdiSU0gxwakO2DdUmZ1LyOJSvXnCdt8Vq
	 QsKnXSg3slcnT8cB/cVMSr9AymbixE1n9S0m4++7VRDUofao2GGoPGiDmiNqhoutRQPbH
	 QS6piTkz8/ymeyKkHOoqE3C6kxU4mkoUdLbTqicNBhFnYurq51xcpAHI1mYnPNuwmvtgu
	 w+6OJ3XYRzbK7TXNutaieIg+G1Nw9TX+vl2QaC88LwUcSm4SxNI3+o+HPV7jPvYifvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420049;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=miOF897h3agBTp5srEn+QIdh5xzvAxAECqdHqOog2NI=;
	b=t8bNMTyoE1P/72kT2jKNkTtygQBBOrhunxGwH+GEx2jnVk9/Ve7xrbDkFcHxkKowym3/
	 57kUdT93L9lX/TPXfIqGiCGqMMWBIPghmoqigZeNzApZuTAfq33WJcbU+LiW6QPUTxqdU
	 O4EO/4cWzXK4X55SBTGEL5T/eN6q8S8ScsK5TuCllfOqEM85EvAIQGsQceiPpMGvAXq0X
	 0p+Jbl8yB7RCO/yMOzvomuksvFq+Qm8gXGsfstbXNNLOLPpqaR6VSUfTc9M6E/EH8sAnE
	 nu2wtnTNNWLvlcbt1R5mvj6wyKyt/WK3b1m754k6yVz7tAnS85eFNg8QABZ6r1p8+Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Fgyzrr46;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43477606A33C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43477606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Fgyzrr46
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C1462C026E0;
	Fri,  4 Dec 2026 21:34:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C0EC0603C4;
	Fri,  4 Dec 2026 21:34:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4126011EA18B6;
	Fri, 04 Dec 2026 22:34:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420047; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=miOF897h3agBTp5srEn+QIdh5xzvAxAECqdHqOog2NI=;
	b=Fgyzrr46Yy3rX9/5y6YdWrYio+YzfYvPOCz5sbDPuXRe1hcaz791W9u16AijsT+zi9zX4h
	N454liiuxQYT0PJppIdX/c86KFAwWtGkIPBTgZivwc5PBXXbeZb8RoJ3Jdy29z18zfAi4c
	swKAe3a5vb5+SBBaETF6OCvSmdiragSUd6hfEerj8gKdOL326z718jpmUrFkFjK8cJ/c9O
	8KsE+BtQF+ld1DBwmR7lyKu8bzWzfYjAmdBW15kGdnVOgqpfD4rGWG8Yx/8MyCrcC06b8/
	jLNgCYPK9E/LZMWfVLBpEc0KS44jbDkd3+oaM5rEzeFQHofG84U7TUE+JoFMvQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Cong Nguyen <congnt264@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129171353.476707-1-congnt264@gmail.com>
References: <20261129171353.476707-1-congnt264@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: ndfc: clean up the NAND chip if
 registration fails
Message-Id: <179642004611.1379194.17415758995871613837.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:06 +0100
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

On Mon, 30 Nov 2026 00:13:53 +0700, Cong Nguyen wrote:
> If mtd_device_register() fails in ndfc_chip_init(), the probe fails and
> ndfc_remove() never runs, so nothing calls nand_cleanup() for the chip
> that nand_scan() set up.
> 
> Call nand_cleanup() when mtd_device_register() fails.
> 
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: ndfc: clean up the NAND chip if registration fails
      commit: 7993ca038bda746868193046edb11c18e2a07aaa

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

