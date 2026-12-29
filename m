Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504549;
	b=BG6sllnWbFEQy08D4AkAsPBjHPy//KMQ8/JBWaRfwKXUHoUWmo+UEGcUz61IE1LZunZk
	 xihhY1QIqIa7g3UdvsbAeEVThn6lgpVwSA/3XPgbXLn3aTDklYGNXbDaz8m6E/HWENp+e
	 l6MdAW1bocn4g08nmy+onZjv5oypHFCSjl8HQRiGiP6Z5QGyBVoCAPapVk7cRiFMKPJv0
	 J0+wuKIV4Z544+VdxLo7a5SlvzJnvxTeAGq2t25Z3h8QIguik1Ji96aoCeB8djCrnUyqz
	 Sz3DiGyGQO2+VS0O3kfxsEwpFKYsQedtsAp+QyFwjrao9EjMGsOQ4cU4tAbpaVKFEjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504549;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=623pgKspiRKKqy6f5MAIu+42vSQ/4hXim04pVI5Tr4w=;
	b=I/pDBeOAZeR4K8n6QMRWmj1ax3kxnJckBU9MpZq0epTGdLnZcxdu9UvSKB/zsx7JOKNi
	 SSDqzbSqqVdjw5sZJnVNMf1kfWDj+w9Nm+Wkd4qjlXcAdRijU5gYxhOK+K1wbNxx6Q2E5
	 eqjhHq0lX2D7OLbfuckrpAvSBe0bbERrOSqOwBQnoPIeDFBYbdi2hvD7EvvX+0kjvxfvc
	 1rpKlTtUOU5es6UatTSL0hTIkVIK78oXbhjTD5/Z4Yx6Wlwl5wliPKhkCJ1mmw1FX4gRs
	 Ag//F9wfn/SoIe5SXw2IiEpZojfp92HnvjvdWLH+UL9Hz2RxMKFYynz26+9kLp/rF9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hA4IKAWw;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B97606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B97606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hA4IKAWw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CDE721A1C8A;
	Tue, 29 Dec 2026 00:35:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A3A4E608A6;
	Tue, 29 Dec 2026 00:35:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33C4811550051;
	Tue, 29 Dec 2026 01:35:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504547; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=623pgKspiRKKqy6f5MAIu+42vSQ/4hXim04pVI5Tr4w=;
	b=hA4IKAWwH0/P+8NW+96sO6T80hapg6gJdFc1RaRJZ1sJZUFmg9BXHNYzW808ePiwLKabhT
	ZI24I1NlktwLa842BIcXyPiu6wIARZd3NlDCRUArk8MBzGjCJkdksAdQ8FxJmnEkOYxOf3
	vjB4CR39QgLGzt2oKjh2F7xa9Pe9xxqWz7bhCx6ZhVCRu1adjakoOyRz4AtwnWoJ4Jfsaj
	PWPHw97qBsaft5yRlzfFuOGcnRK4DeHr77MzVuTDYpxIJVfNo1QUY2UDews63sGgSVvN/d
	MJrly1wc7tZ6qkljG14pRSJ6XBRVQJF75B/Aa6iaj5ea3odO6FG/bYa+4ndyEQ==
Date: Tue, 29 Dec 2026 01:35:45 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Ijae Kim <ae878000@gmail.com>
Subject: Re: (subset) [PATCH 1/2] rtc: renesas-rtca3: Initialize the RTC
 before requesting interrupts
Message-ID: <179850444204.2685085.15173863124343035650.b4-ty@b4>
References: <20261011225657.rtca3-irq-ordering.1@gmail.com>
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
In-Reply-To: <20261011225657.rtca3-irq-ordering.1@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sun, 11 Oct 2026 18:57:24 -0400, Myeonghun Pak wrote:
> The alarm handler passes priv->rtc_dev to rtc_update_irq(), but the RTC
> allocation is managed after the interrupt requests. Devres can therefore
> drop the RTC's allocation reference before freeing and synchronizing the
> alarm IRQ. Masking alarm interrupts in remove does not wait for a handler
> that has already entered, and a pending alarm flag can still be handled.
> 
> Allocate the RTC before requesting the IRQs so that the allocation
> reference remains valid until the IRQs have been freed and synchronized
> on both removal and probe failure. Initialize its operations and time
> range before requesting the IRQs as well, so an early alarm interrupt
> cannot queue RTC work before the operations are available.
> 
> [...]

Applied, thanks!

[1/2] rtc: renesas-rtca3: Initialize the RTC before requesting interrupts
      https://git.kernel.org/abelloni/c/fb976c8471da

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
