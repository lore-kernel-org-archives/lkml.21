Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311164;
	b=igwSLEt3sS9EJ1LuKt8BZP6B6ZZBzrhBl/kRwvaWjVBayGv2sBD+rhLo3vx6VGneITYN
	 SndvYMCxNaE0lzM/VRY1ZS/CnelHRHzrAZxQCyAv6pq3E//3mEILPeTLzvPqkjjFuvfXw
	 OqXQFlg7ujsvxXTAc1toElIkq5XLPIlXjLrjh3lQmIMleFjTPoro/YlG3PL2J5lfL65c/
	 bs3DC8xe/Y3s7IKlIhqUAFa6Q7Um+gKTayA7h1GX3zJYP7UWxdfmHK3ZAfzYKzwRRaC0Z
	 AwAdb+wSia0QkQv9JMr4u+OYADX8qluXl3gl4ZpzqV2H5pfR+0PGBQH1503hTKrcWCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311164;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=vA3GX+z5RT6ApKvs8aZhbDE/rSftWkx9EQHLly18gkE=;
	b=pTYVJqtxTmxU8pyLJdC41HsEhWjczDgYJsgYuhHSrBwVFE8iFiFVUENDmePaI7xJim8y
	 pVeSf7YZNDW0uJTnNibsSfokP8RxCq9M0TN6/KRYwPEBkxtPyWj0CJwAHBsF4S+IGrZOG
	 K1a96wHYVg5ABixQhuSIw7WjVuOrdOLc2kGhdmLBd1Hvbm/8HD6DVpnH9CJYUgUd/a3cl
	 44UlakomV7GwFGYfKccU5EjUH1C4kJ7K+8PUyzJNgJlEH2caMd0TQecyhL0DsiRG/ZEU9
	 0emQcnQDdvOkpjadDPmY36TXpoMq0olZq+For7NFEn/9vC0P7sUpc/2iPVKFYATfQbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BwsOC4jb;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E54606A32C;
	Thu,  3 Dec 2026 15:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E54606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BwsOC4jb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 69212C0133F;
	Thu,  3 Dec 2026 15:19:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E137360767;
	Thu,  3 Dec 2026 15:19:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 41E6911EA174D;
	Thu, 03 Dec 2026 16:19:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796311160; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=vA3GX+z5RT6ApKvs8aZhbDE/rSftWkx9EQHLly18gkE=;
	b=BwsOC4jbrQsoFxU2iOwEwE1uWyJSo3+BWRnYAmrg5GMq8FbjF18sSq5Jf5aQFx1I3w6nD6
	OgVqGNEURIjizxc0VkgmFbALLskTAdBJbb5F4mnx4r6kYUMojPUtFUuUR/in2oiuIuxySv
	tzkL55n51FQuehuT/zYZXnAgqxu/ZdwUCwISsRSfrw8WuHKMhQ9bTwruyGKYL2Qi4UPcdZ
	o+8BgRTqXElD+gzSWwiNq6+pPfmvdeO94TCws2z9+S9uuQEGkQ3ILgRnxAyKFXTWeU1esu
	CT5xuXWCV6Nfxqp87Y5zGPHn9KufwsU4bWOl2UNJ7jOld3lvoipHbq1gR36yEg==
Message-ID: <88433b71-dedb-4b54-8cfa-6f5ddc8b565a@bootlin.com>
Date: Thu, 3 Dec 2026 16:19:14 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net] net: pse-pd: tps23881: Fix FOLDBACK register access
 width
To: netdev-bot+sinfo@kernel.org
Cc: Paolo Abeni <pabeni@redhat.com>, Oleksij Rempel
 <o.rempel@pengutronix.de>, Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, Sashiko <sashiko-bot@kernel.org>,
 thomas.petazzoni@bootlin.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>
References: <20261203144455.473477-1-kory.maincent@bootlin.com>
 <179630939468.3305.16090606531915855272@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179630939468.3305.16090606531915855272@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/3/26 15:49, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.

This is already written in the tags and commit message.
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

