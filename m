Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504527;
	b=RuX/oo9BTaSeFCJoIQ5flP/88jA3tqwsHzmmWgg8p8uyRsZu6mjyUg8BY/WPtGaFiDvt
	 XQEGCOOYg0abTkAb7avGZWjP8YNrqpoy2/6ud/ZJgu18r+ODHF5Fz/0yXGM9bgP7WqXqB
	 LMw/C0YTDkqhngKpNUc/ImQAXCjsV0zVhkWrTm4VlBX3p7K/CeqMdPDyi8SOreXM1IOJw
	 laHQoN+UZ0rReaUeLbHMwT7WoHuv8LZjEO726RRg3Blqxa/pIq13pVhZWtvwkATma3Q7C
	 mDrr4zWN06RBEXIa7eZvVx/8YYU8rW2yceTumtDA7HF6VjqaRiQiDDO4qtcVE3LkLqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504527;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=o+bT8i2dH2PlZYja3iWpw29zXI8A/c/R9zLVLOQSPx8=;
	b=KCLSn6OrlSyQTMIoSORJezK5jM5dmpULbsPfgzeJ1frW7d8UEECRSg4ezswPoEOJVHLe
	 7MxaOKzYQEKsWXf6dPrCp+EjsyBGKoAKIaaPvDsr9lPsgVAV73KyRRK/KEz4gQ34l5XGP
	 3RV5Wvx/5XGWryDPHfMa/FY+CnGrryX7I7dxXoypWEgvE6KS9rb0QVo+pcRbxfGLbRvu2
	 F08w78qZeUARzjlVo/ZMANsM0DgrFvJKpxfnbGG0uk4jqVpeSIm6T76t+J05ZXXqht+0h
	 istYnI235Xlf8z7o0amqxCW1cpjLCLnkh+h3EYkJQxSWo1HCaZpb50s9KmkbZLfTycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Loy/RpFx";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C44C606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C44C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Loy/RpFx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 390304E41B14;
	Tue, 29 Dec 2026 00:35:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0D174608A6;
	Tue, 29 Dec 2026 00:35:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D55821155006C;
	Tue, 29 Dec 2026 01:35:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504520; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=o+bT8i2dH2PlZYja3iWpw29zXI8A/c/R9zLVLOQSPx8=;
	b=Loy/RpFxUYgY747l5gbQStnviwM3JkY2/BnX8R6GgbjIwzEJkzDNF1DZKhq+er9oWSOzMN
	acUSNLEsgi6Q6k1WrkJlvHqIWDMn/cmE3qgbgImztkMAxhKY0ZP7BNiDeSicG12jxjkfoj
	vbDA8UMgjvcWpsr1D4FECVKRv7Z2LEX8+vzd2K+NvKRLLhrrRknUNG4vDEq/HDId3fjL7i
	0KieGbaGSvBKKoKCm6sl6oHlqdy8/qLNLbPCRJt4N1hIy+s9aupnpcS1UC7uFl3GOelcxH
	dgljE/sUcTlutzxiAxid8H383w/lTNnL/hr7Kq/BtpW40AplgFb9e8dVGDVmrg==
Date: Tue, 29 Dec 2026 01:35:19 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Cong Nguyen <congnt264@gmail.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: ma35d1: fix unchecked IRQ error and
 IRQ-before-rtcdev ordering
Message-ID: <179850444197.2685085.14567019180617824438.b4-ty@b4>
References: <20260925072345.2632042-1-congnt264@gmail.com>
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
In-Reply-To: <20260925072345.2632042-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 25 Sep 2026 14:23:45 +0700, Cong Nguyen wrote:
> platform_get_irq()'s return goes straight into devm_request_irq()'s
> unsigned int param unchecked -- a negative -EPROBE_DEFER becomes a
> huge positive number, so probe fails outright instead of deferring.
> 
> The IRQ is also requested before rtc->rtcdev is allocated. devm
> teardown is LIFO, so unbind or a later probe failure frees rtcdev
> before the IRQ, and an alarm firing in that window has
> ma35d1_rtc_interrupt() touch freed memory.
> 
> [...]

Applied, thanks!

[1/1] rtc: ma35d1: fix unchecked IRQ error and IRQ-before-rtcdev ordering
      https://git.kernel.org/abelloni/c/d611906e4941

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
