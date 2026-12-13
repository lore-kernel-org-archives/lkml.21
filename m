Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173233;
	b=Z2lCpFBR+BJTFhLu/jI3BzSfjF5TdfGucmNOGH1l0gNRZqZ7jq1t721EzgFUSHbYGRWa
	 /lO+X8Fm5Uj6O8+q174fhI6hTAPdw0Wnw7Da/3lh9usGGuyLTjpujoODQ4aTKdgEa9AaW
	 xiRdEogKWjiP8LB7MTNQ+3a6pKiLL5L4gJGf6jBFEnr/IF8OEj+R/gmBvpPM68E44Wwiy
	 Ge4qGuMANbQtyiDfLApFuDvTnBQ2E6QpLPG3xwEACSmiTfVriYjQKnsJuHG9vHKosPGbP
	 Y9ClRg72XrIH+KfLowHybzA7WloXXQGwBM1YqzHMPICk6wxiuoVf3Hu6XKNLGFXz7Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173233;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=gRfeYLG5JJgPSSevixR6UBQ57tG5HymmJZWRFE1NA9k=;
	b=TMlFxxm7Ho2a0zeu9Ek7BInb81hKdoolNdgKtp2beiM+SEqr90eOMx+cp+p4iTfWrJ2D
	 KLCkVfU2CUu7sK1iOQV6mQeMkTc1I+YSD6f17zHPUinMghKT/xGuVJ2Qd3oJTuUyAHhha
	 Tj7ACgcxNeWYBF2jLe9uoW36xpD3ROh1j6Cn9YdOq36AG0ycmI9eaJx22asJxq7z78Vra
	 HiCpA+RSFGItuNIcDcaogLpDquxmBKwY3UXx8g38lVkYHASQUKz3Yy4p6jwadP8/ioFe6
	 RhZhSMqSY2Mb8+Q+ym1sgM/nqYkmQ6sI3zaG8Bl3VUhP+CudPu7CS3eyv11mqlYM1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NWHV20iU;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0867606A6A1
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0867606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NWHV20iU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E3FBC4E4199F;
	Sun, 13 Dec 2026 14:47:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9FFCC60887;
	Sun, 13 Dec 2026 14:47:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 170AB11ED0169;
	Sun, 13 Dec 2026 15:47:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797173222; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=gRfeYLG5JJgPSSevixR6UBQ57tG5HymmJZWRFE1NA9k=;
	b=NWHV20iUTZvCZwcGZPbCs/hvfg+e6Qe/dKsUvyRBwsiPzdLkxuofgXBCofo89i2f02WHKm
	Doifg1aSSbB3sJkHLAZ1izPaA/nnHcYJlEXXDZTXqUN5gr+8uVWcG415391QyFfvyD0JUA
	jxmJX6hF2L1RjyPNJT3bf1kRfJrPF8wVOjC3lvAN1eLyfRKQckTqvZoO3eFCvsWWtt2weD
	sgrt+pR/vYO2g1C8x7bLo8pX2JztaOVGPnJb1nDn0rRf4zGUY1kXCGNbmxCIIEDA68RWSB
	whaCntNrELIyONrlJFd9YWor2zEtucKQUnO6tmmC6Oc+WjWsW5uRObn/cAssgQ==
Date: Sun, 13 Dec 2026 15:46:59 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: Re: [PATCH v2] i3c: renesas: Fix MDYAD(x) field length
Message-ID: <179717319989.226480.3426351243478325002.b4-ty@b4>
References: <20261203-divo-ssgrlpcsrc-2966-i3c_mdyad-v2-1-04fc63ce9863@renesas.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-divo-ssgrlpcsrc-2966-i3c_mdyad-v2-1-04fc63ce9863@renesas.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 03 Dec 2026 10:54:36 +0000, Diogo Ivo wrote:
> Fix the length of the MDYAD(x) macro to be 7 bits as it represents an
> I3C address, which is 7 bits. The length of this field was confirmed on
> the documentation of the RZ/G3{E,L,S} SoCs.

Applied, thanks!

[1/1] i3c: renesas: Fix MDYAD(x) field length
      https://git.kernel.org/i3c/c/c4bb0b3bc9c5

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
