Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504504;
	b=H++JYqsKAk3np39RtPP3kg56huSSuI5gbPlUGnB2q1j8Z/B2vbRpHwhPGJjm/0oc2OhQ
	 GVsSWusWnvEZ9S+c1C5BzGLjGRjmgLhSzxudYk/mL6y7sXBctX86XrhlAd9L5WrXJ5l/F
	 FQTV0zuieEfRBow4/TLzqIPwo1CAqHr6KhYJKyuqB0FAEppcedWbAp76cNW6gKkv2oB+x
	 TX/ntACnySEN2vZXWIgg1bFFnezrAaGIm7hBg8qWdKRwwR71F05MpBJ0oCgeGZdL+R1WA
	 96KmLyIJz2t/8dnm7sm0b510lHspweYxsAEzYRHQav5pzDXrijB2Sy3zzp5McnACyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504504;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=9srTApaii9fxdS7JZq+/UFGRTmFbhlLFqIR+QTZojfM=;
	b=G16VuBbNQenhUAGjKbcgyu89h3vJOZ0ji1b1rvbeql7+4r1qEvq+Xs+2gkXww5UgWIe2
	 6D+XfoO7T7LKZc3HqXIeld3PPvqtXTrdGRvG6BbybZe4gX7iqAxBNqPIyYO7Yahfh2MfY
	 is9Rnqf30XtCG/+5CGowDTk2yy339k6emE30ceMKWu3raQ2gXn+0GVkGfNvwBdDDnF9Dv
	 v2f0xw/r7GxGwaXrIOLchGqcps6+T9wl7GVQ4sfWp8aIi5agXrx3ROcTbLXMS9/420gG8
	 GgRtXqVvOVkM2C9DWjTCeOQcMF9TjYKc1F58jvq36YMVD4Wigu9dVTLYcl64Li81gzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dudJ7btt;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E735A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E735A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dudJ7btt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E3B804E41B14
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:34:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A320E608A6;
	Tue, 29 Dec 2026 00:34:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BDEB011550051;
	Tue, 29 Dec 2026 01:34:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504493; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=9srTApaii9fxdS7JZq+/UFGRTmFbhlLFqIR+QTZojfM=;
	b=dudJ7btteKcZDxSZsL8iiHhYW41Up0erQyQUSjZFpqoEdkm3yNaC0Y8uuSf7pXPnnznhsq
	SZcn/yHztOHn/y8X3SESnMvvYu6iKrE3JMttYcePpQ5hryLE/0fwPyV9z3uLh2EXQc8QE6
	ZjdI1dr7e8GxkO5uTFdc6h+xg3bULDyHZdhxor9D+dI4JgWUXpKGdgUKLSE3TpEAe0jRaF
	Vbm91jRrSvmQaNlEx/4yAIZo4FA3vPwbXsPyYPN79nm0EAxgYAUO/TKMPhapyF8h05506/
	cdAbNKpoIdKFUOpkMmtwqtwUby+Hic/satTZxXApCdashzgi0qLWKKlhrJVTtA==
Date: Tue, 29 Dec 2026 01:34:50 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Cong Nguyen <congnt264@gmail.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: ma35d1: fix permanent clock reference/enable-count
 leak in probe
Message-ID: <179850444188.2685085.8444413253925143468.b4-ty@b4>
References: <20260914131850.2331670-1-congnt264@gmail.com>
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
In-Reply-To: <20260914131850.2331670-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 14 Sep 2026 20:18:50 +0700, Cong Nguyen wrote:
> ma35d1_rtc_probe() gets the RTC clock via of_clk_get() and enables it
> via clk_prepare_enable(), but the struct clk * is a local variable --
> never stored anywhere, and the driver has no .remove. So on every
> probe, success or failure, there's no way to ever call
> clk_disable_unprepare()/clk_put() on it -- a permanent leak, and since
> CONFIG_RTC_DRV_MA35D1 is tristate, each module load/unload leaks
> another one.
> 
> [...]

Applied, thanks!

[1/1] rtc: ma35d1: fix permanent clock reference/enable-count leak in probe
      https://git.kernel.org/abelloni/c/76604790c6f9

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
