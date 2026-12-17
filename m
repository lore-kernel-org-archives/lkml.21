Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506780;
	b=CrYOM9v2B1KufRm2mt+vi3anxWk2N5kB8SzvsSPUiMjl7c/u525ehzBkSkAvRbwC6aKt
	 Np1R42IV3KhPnuJPO+vO9X6RBdVqCgqoGS51CPLcFjaFUaZ3OyGYZzynuA3TQQSXKAumz
	 q0lrdQF1rVsXTg12l39jVeAUqJ0gMKzKodLZj9dfay49llVi8xscaf7+/MSjGOM5O1Zuu
	 jedCBXfLMw5JbfLVNJ2XeuEkFIRQGNJrSVEMJI/AlSd6xF83SGZvDozkBgO42M/5nIREr
	 lg22z1KiKEgR6QJaOGfL8lOtQ//opKuUaLC8jn01tZa/HpyRdAm76IKOLborLy5qlpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506780;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=3UYKBBSsvz0HFVNB4E7gdZNE8VH0our2KM5Dlw/Rfgs=;
	b=bDOHUNwltM8TU6Qb2NDQiSOjy+B3/fv3G18tkExY3qsGKwowv366ohiluyHpSkWxD00F
	 80D+5KvGEJziLIfaRNS8TzBoSn7kPQ1oDgDdbXAq/rZcuFWbIBKxfEM6D7S4CO+k4Y2P5
	 N7h51oAxteuHDn7qCo563OjmwblEcbxfQlS7mHjVpzK60oJkb9xRLyRFmdsA1aRIzk8pM
	 AR3ezU2vOkRVj9Nt3sI57j3A06Wx81UjawuWMN9utP+Yur/tKU1aYjfr9nHKbs24GhhH8
	 1kpL+HpUwkCKn3h6UmBZfRZ5KmFGMPucvQlsvnIDiV2vwmtb53XKIhJBKdXDgp2/64g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2gxAXK9u;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3130560A263F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3130560A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2gxAXK9u
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5BEA8C072A3;
	Thu, 17 Dec 2026 11:26:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D0B28604ED;
	Thu, 17 Dec 2026 11:26:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DEFF5103C1F92;
	Thu, 17 Dec 2026 12:26:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506778; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3UYKBBSsvz0HFVNB4E7gdZNE8VH0our2KM5Dlw/Rfgs=;
	b=2gxAXK9uOQwRHWtE8/rXr4hmrjIxS3ZMBc/jmWZ1Rbf8AwYKlV8QXnGdtFOed+FLPyw4Tt
	O2rYyE+AeBAKMrB/O5vCCtru1gBPn+JWYh0F5fUjV0K46+ubrESH32U3Vip4roLhU0gTyR
	Zc46k46u7wikxt3BGwy6ThXXwYghBMfAkqtP8isjIEqDhGYBoQklho4/1Ll1ac/znaKpiV
	p7U79Be1CJ6dkuLVgughlRpiYoFBoysG+IsIpxLEg4GUCF4mt4m/0BW+ExomQZq65VnikU
	k3V4OLTVvF2PKNhRDmUuDUqoM32k/DS3/SlF9qFyA/M9dRUVWdFMiMQ4UqfR6w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Teng Wu <gigadevice2025@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
In-Reply-To: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
References: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
Subject: Re: [PATCH v2 0/4] mtd: spinand: gigadevice: fix GD5F1GM9
 continuous read support
Message-Id: <179750677680.120437.12434030223815340886.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:16 +0100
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

On Thu, 17 Dec 2026 10:17:04 +0800, Teng Wu wrote:
> This series follows up on commit 49b925421704 ("mtd: spinand:
> gigadevice: Add continuous read support") to fix GD5F1GM9 continuous
> read support, verified with the mtd-utils cont-read tools (nanddump -C,
> flash_speed -C, and nandbiterrs -i -c):
> 
> - Patch 1 fixes continuous read ECC status reporting by querying 7Ch
>   directly (C0h only reflects the last page) and decoding its 4-bit
>   status code according to datasheet Table 18.
> - Patch 2 moves the Winbond continuous read cache op macros into
>   include/linux/mtd/spinand.h as shared SPINAND_CONT_READ_FROM_CACHE_*_OP
>   helpers.
> - Patch 3 adds dedicated Continuous Read Mode 1 (NR=0, CRDC=0) cache
>   read op variants for GD5F1GM9 using the shared macros and wires them
>   via SPINAND_INFO_OP_VARIANTS_WITH_CONT().
> - Patch 4 moves the 2-byte devid GD5F1GM9 entries ahead of the 1-byte
>   devid GD5F1GM7 entries with an explanatory comment.
> 
> [...]

Applied to nand/next, thanks!

[1/4] mtd: spinand: gigadevice: fix GD5F1GM9 ECC status handling
      commit: 94de6e47ea1184b3e9466f7a86d0242061ba6c95
[2/4] mtd: spinand: move continuous read op macros to spinand.h
      commit: 640995d9b5fc1c2ca808f89b1121ece44903b869
[3/4] mtd: spinand: gigadevice: add continuous read op variants for GD5F1GM9
      commit: 0fd6fca80bd917fef805a332162a69a028eee795
[4/4] mtd: spinand: gigadevice: place GD5F1GM9 entries before GD5F1GM7
      commit: 6ccf3d1d9538f7f4204f6331e3ef8a284f5ed5bc

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

