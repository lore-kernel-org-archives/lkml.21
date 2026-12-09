Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810274;
	b=I8QYScsf1pL/nc8JVLkm5aPoH+YcUNyag1zsFKJnJTg63ZoKY5pr2Oka0SoOFUsEseZ6
	 kkWo4R2k9lcIJ2VxYYYQfMEU8qqn2lcP88UQJmTnp2Wlw4IhtSwbpFTppC1Am7s8LJrny
	 oJNm1fnKvsQDKvCY5/Vx29Wddnh/a2g4kPpS/l3C0vU/faD5LRhV7gB+7EPREEOuxiAJe
	 Vp81Q8q5F4JZdrz4jvY0R/EpWB4ZmzeoCyyq6L/Dr2GPUe7c2hlHplyJNW/DPeeemaZgr
	 OWsq4NnjiSGXYLQu0exyB9Qe3cKNHfVxt/JnyFQrFsPRDl67JAQGSgwjlr2y8zz354A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810274;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=D4OGLLfSzdMScCwW5xJz7WBPR7Iy4qFkKSnZGkXUi2s=;
	b=Mh3U+AvEh0VAQnx/KmG9MtapSkOoHKXUQxYHdIPidppKzqJIMrBMoj9WRY+FEX1aZdul
	 oYZs1SHad1QH+16wiXg7aVfNhMHnsHmVVCdhe0zdIfbGfofNu89FJBDpcMYwS7U/5/hlN
	 2qwOX0vdDwcfSFFnCrB3n0ma3E1e+ToJmCzmoy2ofH20epoefi7Sp6rgDHm7fp8jj3b/v
	 jXAITGoj6X86TtCg2JAuNDHnj45Aw+/BNfslFuai39rELr6ybqtd7atTNr7miKe3eAAgh
	 iduVD0C2ZzpPRa+qh/7UVBGvNQCce1UfY9iDJVPJZvnU1U8JkF8SXw/ZnT7LvlsnU6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SW8o2SnT;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF877606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF877606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SW8o2SnT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 153414E4191A;
	Wed,  9 Dec 2026 09:57:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D7B8B601DE;
	Wed,  9 Dec 2026 09:57:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3357B11ED075F;
	Wed, 09 Dec 2026 10:57:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796810271; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=D4OGLLfSzdMScCwW5xJz7WBPR7Iy4qFkKSnZGkXUi2s=;
	b=SW8o2SnTm9bR8fWzq1aNHpXIfcp6aqp1yEWXJ2Q0yzvu0IzwuoW+/an0seRdIr6Lj0rBx3
	JhoVkKZotjQqgiUfllqqeoaBK1FR4gxFxxqXjK2sraYPDgdswml6elVtTY1cgRAR7SSf5F
	CY1306ArRQ3419GSNysU3w7/VZciAx+/08KoKmKk9zGI3ypd1aLei11uXR/wS34AS+76XK
	PPU8KPUdg8AP7SeBpWFujJIkp+c3DuwWAWoRxn5L5QS5aV1s8DOdQ49KTDGq/vncwsyhld
	f41WN31AGutEjvQA5zB4RYH7V/FDWik/FH0anLf7EIxPUYVLEYk84r2qUtP9Iw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 10:57:47 +0100
Message-Id: <DNG42XE14D47.3M9ZILT5HRFDN@bootlin.com>
Subject: Re: [PATCH net v2] net: macb: subtract TX ring DMA base when
 computing TBQP index
Cc: <conor.dooley@microchip.com>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
To: "Harry Bit" <idleassetsd@gmail.com>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261208160357.61923-1-idleassetsd@gmail.com>
In-Reply-To: <20261208160357.61923-1-idleassetsd@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 8, 2026 at 5:03 PM CET, Harry Bit wrote:
> In macb_tx_restart(), TBQP holds the lower 32 bits of the current TX
> descriptor DMA address, not a ring offset. Dividing it directly by the
> descriptor size gives the wrong index unless the ring base is aligned
> to the ring byte size.
>
> For example, with ring_dma =3D 0x4000, slot =3D 8, desc_size =3D 24, and
> tx_ring_size =3D 512:
>   queue_readl(queue, TBQP) =3D 0x4000 + 8 * 24 =3D 0x40c0
>   tbqp =3D 0x40c0 / 24 =3D 690
>   macb_tx_ring_wrap(ctx, 690) =3D 178 (expected 8)
>
> Subtract lower_32_bits(txq->ring_dma) from TBQP before dividing.
>
> Found by code inspection while bringing up Phytium PE2204 GEM (not hit
> on hardware). Compile-tested on arm64.
>
> Fixes: 5ad7f18cd82c ("net: macb: Restart tx only if queue pointer is lagg=
ing")
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
> Changes in v2:
> - Shorten and simplify the commit message, add a concrete value example,
>   and note that the issue was not hit on hardware.

Brief, has all necessary info, easy to understand. Thanks!

Reviewed-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

