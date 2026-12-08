Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738748;
	b=KytShs/lRSWZmKVfWrukBQCQ6FKHeTrqB3wzLATMBl76Iv62U/oLyVOcI8lJLVM4Wn05
	 d3P+ZfBqQ4n0yxrEWucjdQ9uSu0TQ1mM/iRcHGnW/ln4TSS9Pa6ajF8zOpgR6UvLQxA5g
	 rNJm3aYmYX6/izlM2sVzj8+z0r02lxueJVRrcFbhXYdAxZNpd0mmTfezlpFi2rkaT5mfr
	 tCoC/0qTi2BgOCphXjZO/aI5cgUZTC/gFOniSzt9QVwbXHXmvgyuWZlfdP5S4QsRs5XUz
	 JlH94somEQOuh+4OI08x8rqqQ2THX0CEg0aPIzfVlbPsGmaENk6ONZxFu0ghsfoOiGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738748;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=nGuwYmhds2j+MWn5sd8dketIS5anWilHssn/eRU1dZ4=;
	b=lOWJjZB5YKWvEx8TO+1ter1cvhGWp+GoiJiNwkMS7AKKSn7asCepYM10PX7PQjtL29K+
	 WUcOKlQ/3iQv1EXRnGLH0o83KkwSFUlrUK/17/IaDPxkasQyOO7cMeemYQCL96QmAgI3A
	 rhmprjVq43O/s2JNlpnrZN56v8dexZFgh22Ccz6LdDd3wYDpbd6otfmeQDNDauoBQHtqz
	 U3rwkS9t3IXaCfZwLCLR2tqPZt7PSopbPQhjRZ1kYPycbVMOa9eqo/LEN/Pn7o0KFztca
	 IyapmSaNMNxwYS89DtrkQMqEgVhjtOSkkuOusw3BE3P+Qc8/3+UKeSyXnYHuotR5a3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="crgWSb/3";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80DD606A686;
	Tue,  8 Dec 2026 14:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80DD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=crgWSb/3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D652D4E4190F;
	Tue,  8 Dec 2026 14:05:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9FB1F60259;
	Tue,  8 Dec 2026 14:05:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AC09E11EA1635;
	Tue, 08 Dec 2026 15:05:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796738745; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nGuwYmhds2j+MWn5sd8dketIS5anWilHssn/eRU1dZ4=;
	b=crgWSb/374TRxNORO2B24NoBpb3bW7+05AWozQKlI+C6lbHlAV0gzJqaJQFF8F6YAExroF
	Z4DhVnR19JWuL5qo2kIU+d+IJj8VRsyo6SXwYSyUTycN9LFLyipcahqfVVAyI1c08FDCey
	zZNtlayQzmE/5C1DrHvEADdtw18qrfCrwztc1dgaEHWAV8l5oW93d0HwWKcxChZK70j94X
	p7I2JGulYi6DvTqwn2yvfm8aY+nYxcAFrgYlB7UBgPGboPQ7eRX+q0f6PYwEQBdWUR0O1M
	ToZOHxTRQkYb5PDgodX58vF9vzpFF0fbS7wwm9nrDx77kBhSq5A063q9RPLbRA==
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
Date: Tue, 08 Dec 2026 15:05:39 +0100
Message-Id: <DNFEQ62PEHVB.K4YUHOPVSRD4@bootlin.com>
To: "Harry Bit" <idleassetsd@gmail.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH net] net: macb: subtract TX ring DMA base when computing
 TBQP index
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <conor.dooley@microchip.com>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207155916.60538-1-idleassetsd@gmail.com>
 <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com>
 <20261208113742.39658-1-idleassetsd@gmail.com>
 <DNFDBQOO6W8Q.6R9P78TV2YHW@bootlin.com>
 <20261208132247.52684-1-idleassetsd@gmail.com>
In-Reply-To: <20261208132247.52684-1-idleassetsd@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Harry,

On Tue Dec 8, 2026 at 2:22 PM CET, Harry Bit wrote:
> Hi Th=C3=A9o,
>
> On Tue, Dec 08, 2026 at 01:59:47PM +0100, Th=C3=A9o Lebrun wrote:
>> Actually my initial idea is ending up more complex than expected;
>> do iterate on your fix which we should get merged.
>>
>> For the commit message, you could have sent a rework so we can review
>> before V2. Or you send V2 and then I review again.
>
> Thanks! Here is the reworked commit message I plan to use for v2:
>
>   In macb_tx_restart(), TBQP holds the lower 32 bits of the current TX
>   descriptor DMA address, not a ring offset. Dividing it directly by the
>   descriptor size gives the wrong index unless the ring base is aligned
>   to the ring byte size.
>
>   Subtract lower_32_bits(txq->ring_dma) from TBQP before dividing.
>
>   Found by code inspection while bringing up Phytium PE2204 GEM (not hit
>   on hardware). Compile-tested on arm64.
>
> If this looks good to you, I will send v2 later.

ACK! Please add an example with values showing how the current code is
broken.

ring start =3D 0x4000, current ring slot =3D 8, desc size =3D 24
=3D> queue_readl(queue, TBQP) =3D=3D ...
=3D> tbqp =3D queue_readl(queue, TBQP) / macb_dma_desc_get_size(bp) =3D ...
=3D> ...

That is easier to read and quickly highlights the issue.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

