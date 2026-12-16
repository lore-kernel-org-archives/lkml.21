Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434123;
	b=ktNXI89W77zTE0Ju65Uxz4YBhVszQsog6Io4ex3RYUEw2qQfm5QdPx6/+/hZWH/Opw4E
	 hKc0KM7lUKtqX8AfRfv9N1Y1fsEq8wWY4xjTuzyaBAR4bi3n+y4TYtlkJNLAGPUsHxO00
	 5eXCqvKxbe9M09qENqkS/gKx9/9AsGmG64uo58MJRyEBW4SsQaUzMKlAlmBuHCL32Ye7M
	 xcT/O42N8EA7G99r3P780tU1myytr8pG4mqvCUZKFqQwv3cf3cll48UobnEuHpjofX/PZ
	 4YZQzFmgzkvBxPkBcdRCUwMuyAfGkss1Y0V8bs4MVsL+Ljx+627HtI5vVZy6gf42uvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434123;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=3J5v27AAHtVv7RBILG1DXich5UKFJ7xo/IlEM0uVtAw=;
	b=4pCZ4fUs+3vIVZA+xfEI9hoAH9Kr3b/E8xupV5/L4b0HwEPjU4lMLBbhubXQFb/HZHEa
	 0BuWq8aXiTLlanNKuHR1htQEVkXcIUBQi9QsV+pGSQjXMPP2f18P6GPGUMOMv8ruBECxl
	 dwXyXMgeYBkF2iOyTNsMnZbjn6lMvodCXHuRU7YMfta43/L1qV1aMzQXP3//OnhUbZN87
	 ibTkbdYKKRR5cWMo6825dqkiUwog/CWpmVr0jYVTPzLFssiquK9+QOdWuTNywdfQkX0Ob
	 l7RP5OVUf4BHVhmD09F8Ibj6FBAYlMKbiIjOgWpOPOfsL9Rp2eVjPaqUnu/9qVBQgeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T1zrT8BR;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385E5606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T1zrT8BR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B03941A1AE1;
	Wed, 16 Dec 2026 15:15:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7D57960887;
	Wed, 16 Dec 2026 15:15:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 30667103C1F46;
	Wed, 16 Dec 2026 16:15:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797434121; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3J5v27AAHtVv7RBILG1DXich5UKFJ7xo/IlEM0uVtAw=;
	b=T1zrT8BReJZaRMgvzNgwM6uBQCJErO4Akl5EgctZFx2EkYcgtGAKM0GcSJ+UqyDzzj0azz
	GEmF+biWe1Mf3GiOjmnco3WZ0Op4c07X+qlTsvPTvFo1xoA+b9RtxvTE7hvbOJMSN1k2dz
	aBaykQyj+2Ir/bxfKb4GIXdNRAR8bEEstwio1KhdFPEwNwTljC98Ua/bhYgG2O85XlxuSO
	KbdY6GX/dzf0cmy0amXQVR7l9qwxdHTkSH0pon+glx/oTbRuJ9rW4T7gTvZq2y2jhal0Ul
	HcgfLD8RNq49Od9uYNdEAhhtW6ZMAocWoWlzBQLptTtj1mmX/SwUE6HOV3r5fg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Teng Wu <gigadevice2025@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Tudor Ambarus <tudor.ambarus@linaro.org>,
  teng.wu@gigadevice.com
Subject: Re: [PATCH 0/3] mtd: spinand: gigadevice: fix GD5F1GM9 continuous
 read support
In-Reply-To: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com> (Teng Wu's message
	of "Tue, 15 Dec 2026 16:43:17 +0800")
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:15:18 +0100
Message-ID: <874icd8dfd.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hello Teng,

Thanks for the series.

On 15/12/2026 at 16:43:17 +08, Teng Wu <gigadevice2025@gmail.com> wrote:

> This series follows up on commit 49b925421704 ("mtd: spinand:
> gigadevice: Add continuous read support"). My earlier testing did not
> adequately cover continuous read paths and bitflip injection; while
> re-testing GD5F1GM9UE more thoroughly with the mtd-utils cont-read tools
> (nanddump -C, flash_speed -C, and nandbiterrs -i -c), I found and fixed
> three issues:

I am thrilled to know these were helpful.

> - Patch 1 fixes continuous read ECC status reporting by querying 7Ch
>   directly (C0h only reflects the last page) and decoding its 4-bit
>   status code according to datasheet Table 18.
> - Patch 2 adds dedicated Continuous Read Mode 1 (NR=3D0, CRDC=3D0) cache
>   read op variants via SPINAND_INFO_OP_VARIANTS_WITH_CONT() so the
>   dummy cycles match the datasheet and eliminate the 2-byte quad read
>   shift.

Ah great, so Gigadevice and Winbond do have a similar pattern, I'm happy
to know that all this infrastructure will be reused.

Thanks!
Miqu=C3=A8l
