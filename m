Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734795;
	b=XpdcmWZhsbU392UmaS3uoBF2BVGR33oOFRBlM0sHYp6X4le/ldmVnTvsZl1uiVzAmIoW
	 N37vVhOQs88R4q5K+oA4ajWKCS+fAXNH7WTI6i+JaKX2yZjuojrJY7WRiHTJkvVIPTF/o
	 j8/xBJaUYWxCybI+bgvocjRYQwuTP8hcC+m9aia4NoKVbuAuzbIIeOOpIRu0SZt/RRg1R
	 FSMc5wJK+s1/N2426y6rxCrQjBTutlEPeyXcjnUNwTskv+R1pSHVgjTlOXXxfeTc3t76I
	 sF38u38DOWj0KR++ZEaO7TUHa4Y1hPgobEPxMoFey8K9SKTIX3MGNQaYNaFV4UVrQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734795;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=YuClPoKFndvtYmCgXZl+kQrr+cRoinIBwXMzJrjCwtQ=;
	b=y4sgWaMpwWzUuMMDjwXlLQ60m88EFghFdwEAARmJF+ESOVDZDZwghNmYAQK5sKeMKudp
	 4Z9H4TH7wLx7n9GDyZBK27P70tUlA4C+n1VhpEn6p6mDuc7X7x/UcmWTINkm/I+Xhsd+G
	 np8smx/3/+viKmcvuivGJ+92Z5hz17l+A5VUe2OPh3G3uZ8RbYL/ijxFX6ygvwWnbj2OX
	 UQswX2ZKq1zOA17GDKNhQFj59u6tJWwtKYOslb24bNgpSjhWzM7nugbgOFQAVE91WnSTe
	 EsSYBU1rLXhbSnMMm+d0AkmymxfiCSavq3v7nli0o/RornGjoancjUp+BqpKgMJXRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G9miT1iC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87969606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87969606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G9miT1iC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 00F144E41909;
	Tue,  8 Dec 2026 12:59:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B539660259;
	Tue,  8 Dec 2026 12:59:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE0A911EA161D;
	Tue, 08 Dec 2026 13:59:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796734792; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YuClPoKFndvtYmCgXZl+kQrr+cRoinIBwXMzJrjCwtQ=;
	b=G9miT1iCNlsDbVmYASox8lJGmQ9s93c1SDl8jAREdGpXjtO414knG3B6iM9nmPHe1HhZmK
	GpLb5M7lXTdgqcagNMEgrP45drhIS/CRla59HKmDHKTFmrLw0qrx5Z3h8AEtzTfei66AA7
	tq/GRSruomnNTEamSE1xjMuYegySKhNGqtOKUiby5tut3CdZeLS59LSWHSHzoFv6yNH/Dy
	TP9ZNCQB/aQbdEYQz/p9ctebOtIgcxcq5IqwLTe3ntymawNtPDxj8Qa6Ey/NQdRm50XRlZ
	95AHbi7ryUwk79R9OSp1tCVmJGZ8y19gTitvODhahX7B1+QNdwb7/lEne3ikaw==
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
Date: Tue, 08 Dec 2026 13:59:47 +0100
Message-Id: <DNFDBQOO6W8Q.6R9P78TV2YHW@bootlin.com>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <conor.dooley@microchip.com>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: "Harry Bit" <idleassetsd@gmail.com>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH net] net: macb: subtract TX ring DMA base when computing
 TBQP index
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207155916.60538-1-idleassetsd@gmail.com>
 <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com>
 <20261208113742.39658-1-idleassetsd@gmail.com>
In-Reply-To: <20261208113742.39658-1-idleassetsd@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 8, 2026 at 12:37 PM CET, Harry Bit wrote:
> On Tue, Dec 08, 2026 at 11:08:16AM +0100, Th=C3=A9o Lebrun wrote:
>> Actually, re-reading macb_tx_restart(), I wonder if we couldn't simplify
>> it greatly! The whole computation you are fixing could be avoided by
>> setting TSTART in all cases.
>>
>> I'll send a patch and CC you.
>
> Thanks for taking a look and explaining. I'd be glad to test your patch
> on Phytium PE2204 once you send it.

Actually my initial idea is ending up more complex than expected;
do iterate on your fix which we should get merged.

For the commit message, you could have sent a rework so we can review
before V2. Or you send V2 and then I review again.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

