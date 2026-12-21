Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863983;
	b=BZaDq6nGaKU60U9W+5POxxz/6FE0Td68fkoT1TNNPgiPLN6r2n3lF69ht3ACwmNu4yQM
	 B6uQh6jpeS/mCHRe3oavaOIqT2qDilTpDy8U12+Yo5d5TpCGrDxTIZvpcGY2b0orXXERo
	 cL+DY6tgEEIZrvwmJeS8KckNE6Jt/ziGum0uDFgy1iBYyNyNTPOcAYamTzVhmd+xwi/98
	 bPfOEo/dzteRazvuvSmAq3/LRv2UALlbfOf+dYEGRP/Uc8ASANdvc0ukPYCcyQRsFzB+S
	 XWeb8GEeIJKz9kj3o9wU/y62upHnzlgzwX56kpcHvJp7Lls2VLhxvk2i3S+MYGnrH+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863983;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=hWWD7g53/JYCcjQm+Qn/rcEI8PJp26OsbPnkJnjw9xI=;
	b=Ie0dYnTuDQUzuLGs34xFiAmDfNPL5Q21eVabORTJCq7xjGFJ3oNE13sMJ/0We5rH5pU9
	 5p8HgOj+4vdLxtip+DAo5DRcBpl4NzFSQ9lNiPKcPdKLs/bnsARuW8hBpFcpDy5a4ThAy
	 0Fd16TMX4oqupqo6l2HzOwVZQ8wEWRyD7V/fnnOF0Z7TSTH1kPc/B0OE8HQWKvNGpsM9g
	 B35zSt4XYqL5e7+65NbsqETtu8oATgEzssQeR+Vbng8PT1C3DVokgjcoHGclbCvz1Eil+
	 BZqFx1T7lTLvBchRQ2o/lZL0LQlGfWD2O1xPxqBE6N928OnRqQD6ss2dOTCAIg3cbmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=blGYdxgG;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87801606A683;
	Mon, 21 Dec 2026 14:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87801606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=blGYdxgG
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 481C0415E6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1797863976; bh=hWWD7g53/JYCcjQm+Qn/rcEI8PJp26OsbPnkJnjw9xI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=blGYdxgGgKkMpAvWmIDSF4Z/jOtL0NisY/3+Sgf8gOzhhiZqxZ/HFvrwJ6C7K8V61
	 iU6WvDrP7Y2Zb5nSV7x4wSA+mG730tLcE6tP5ByCd3FXE0ER+IBZaQLtpp3SEP2/eZ
	 6pomjHBWRP0Zp+yXMvpuwYe7Ufq2pBDE9jcqvi8JrQkNfj/0ruI2MPkGLaaSA33j3T
	 8+ZHf2I1SlxUESQx1/bjPpgkrPAuq4J0OycQfL2u8X0cpCD9vRK/JyotfMNlhC7qiQ
	 7Pw7NqyTp+U6hqQmp4kaRJp44oC2PGvS+KxhVS2bo0sQLg30ph0lymP35Z2lWHmsff
	 lWxewq7pe95lA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 481C0415E6;
	Mon, 21 Dec 2026 14:39:36 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, "Ahmed S. Darwish"
 <darwi@linutronix.de>
Cc: frederic@kernel.org, john.ogness@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, Zixin Wang <w1355457260@gmail.com>, wagi@monom.org,
 atomlin@atomlin.com, linux-doc@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
In-Reply-To: <20261221114824.brPnhKYD@linutronix.de>
References: <20261201092418.804018-1-w1355457260@gmail.com>
 <axbrtasNDcyFrK6G@lx-t490> <aykQx6J7LONT-M67@lx-t490>
 <20261221114824.brPnhKYD@linutronix.de>
Date: Mon, 21 Dec 2026 07:39:35 -0700
Message-ID: <874ic6y9y0.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Sebastian Andrzej Siewior <bigeasy@linutronix.de> writes:

> On 2026-12-21 12:43:03 [+0100], Ahmed S. Darwish wrote:
>> For the people at "To:", will this be merged somewhere?
>> 
>> I have some patches I'd like to submit on top.
>
> There were no complains from Frederic, I would hope that Jonathan will
> pick it up.

Will do, but after the merge window at this point.

Thanks,

jon
