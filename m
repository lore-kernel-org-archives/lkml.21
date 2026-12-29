Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504518;
	b=mBHbCb8aP4Qnpvj45U4Y6ZV+uH6kTYUJN3q8wNx8c4ib9MyRORxSRZ16Pnk6R7rUkLAi
	 d7VzEv5jz2gr83HahJ/+f3p+GoGzYHPBxxF2dBxtb0leXu/wml5yx71ZMervSdYWizEtS
	 DQU1jUKteY2n9h4x6cq81gILcu4LuFRsmYX2No24x7EgeWKLY/jcO8QZJjpCJ47afSlfe
	 SXyYziYLsMhXnvLeegD3/n+8LVYsKCLTIZuTrgm63IvY981yoOOvd9G0MlHo3AWE7Jzcs
	 3OickiOKHn99mqnhqdgPPTeolpJvP5IySE4dQ7RJnjI/O6mpAKKJQ30Ti+RXy7AX9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504518;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=uaof4XzunNnO9XzRafeS9v0VrRzWlh2mJWB9QaxpEfo=;
	b=wBpt2XnHxZ4NX/4X5lTUHasNsqx9vMSwsGen3zn0ggc1MPt+XKCaMpLi71bdO3o8a0bk
	 TdzcxOCqjHbTWpU9ja2trS6P4gN5seKMl/QCG/dKde2kkMkWivm4Fxuag4gy1LVIHCpGH
	 OBi/+Jr5rL5WCqrIrxKJ0C8nSuzALsZ+dhEr09j5yidrRgEXeOf6N8yqbwTIQM5z7mWDs
	 7esCLlUzR1VimSdre3SsY/MXbg3KBrltXu3WwQ/FGxIWpHluUks7aOg5zAcYL/JL9LMJr
	 E3d34Bm0Aaey1MAzRKwVHnTWJatTnpZ1GgWdqL+3tEvZniY7UjJUyvNvOriAG4Rm1Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ekcmOCkv;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE403606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE403606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ekcmOCkv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AC2761A1C8A
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:35:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8129A608A6;
	Tue, 29 Dec 2026 00:35:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8353211550051;
	Tue, 29 Dec 2026 01:35:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504515; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=uaof4XzunNnO9XzRafeS9v0VrRzWlh2mJWB9QaxpEfo=;
	b=ekcmOCkvSvwRLDWTUXVW1Nha/pKcGS+R6mThduFsPJX1aaMwxJDxSKSB/WjMSWIgQR8oFd
	xATsjf529tth1DPOX9M4ReVST29YrTAvRGCymp3wj+KTaYkBb6x1CS12x/nrKfHRzDSnzN
	xjhbgxYbv82ViAFnBAZzve+2fC/3QX5e8jhYLNUkerQj0ES5Dys7Bs0s6gE3IX6SdtPNFq
	MhbpvKt80fBMWC3I+0lFc1ougG8ekH++QPQY25rgoM696zi0CGaRDzZzrZP12cRqpRXBFa
	DTjxXHD1CJus5XA2Yjmavs70zRKa5AsqWeKrexSuuvl51ICr/wqADsk4uXl0xQ==
Date: Tue, 29 Dec 2026 01:35:14 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Rob Herring <robh@kernel.org>, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: pxa: fix IRQ leak on probe failure after
 pxa_rtc_open()
Message-ID: <179850444184.2685085.7950303716088951616.b4-ty@b4>
References: <20260914124037.2204337-1-congnt264@gmail.com>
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
In-Reply-To: <20260914124037.2204337-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 14 Sep 2026 19:40:37 +0700, Cong Nguyen wrote:
> pxa_rtc_probe() calls pxa_rtc_open(dev), discarding its return value.
> On success that requests both the 1Hz and alarm IRQs. If a later step
> fails (sa1100_rtc_init() or devm_rtc_device_register()), probe returns
> without releasing them -- and pxa_rtc_irq() then dereferences the
> devm-freed pxa_rtc on any pending/spurious interrupt, plus a retry
> fails with -EBUSY since the IRQs are never released. Not theoretical:
> commit 34127b3632b2 ("rtc: pxa: fix null pointer dereference") documents
> sa1100_rtc_init() failing this way on a real Zaurus SL-C1000.
> 
> [...]

Applied, thanks!

[1/1] rtc: pxa: fix IRQ leak on probe failure after pxa_rtc_open()
      https://git.kernel.org/abelloni/c/a1826f25da18

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
