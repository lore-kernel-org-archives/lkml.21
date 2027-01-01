Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844579;
	b=Lk01lDutx+zo85nfwt4q7aibMtBy8S1kD3Ob1RG7UILhonRrCTLDiji5AgILTutcx2SW
	 SQzDe3Wjags9lqs26IWt27JRxTfEXbC3uAH9CW63IVExp/be0NFqBGL/BeCQGBq6s0d7l
	 1+QRMuWYdg9ZQMzGCUzSh7RUaHOzLvB1jV3hVTxtZeGQLpwSEJMmARENU6gAQeGKey7bC
	 q0S4auiLj5P9JQpAW/HUjXsdOffPbR9t+6T7IGPO6Eg5els3InkHl4iFh2XjSpNDdpC6X
	 8koza14HHSQ9v6lQNSxYKVvIV90h3XBYPZKwxn/PR0Jx2uqeEUjRj/bH80KKTcKNzXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844579;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=L1xBIYiP00ILYmbQKI1QemVCb5nWpI72erceHtvDMws=;
	b=3rRLOkPPcSu6BT156UZ2zRdpJzygKDnBEt/hUcO3FTO+ua6Wxp33jFWU2XtVCGsSktpU
	 sBQTLpHjcIlu/jAHrUcRG/7K/9DJSs4cWYJlhUmX1YU2jrCWzB3nlwo5P3PGIFNvGgzpW
	 3iia+fTA8lLXzo1c4waPxWDMpgv89b2BGDt2S4mOUauQ+47MP2DiKYSN3mAI5kBayS/Rh
	 jqP8rViHcdZMRBBBa8xBZjf3mjWcmq59Rc5V7amK1kTWnH+cJ3Vqa60ZqweCbQkUQbe5q
	 M8NhBzgIRiCj6RjfaOv/rxfuXIP819SvZ7DV3xThpjXch8BIs7oYUhF+UR76Ux3poVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XsS0Sa1H;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54794606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54794606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XsS0Sa1H
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A2A761A03D6;
	Fri,  1 Jan 2027 23:02:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6FD35608D0;
	Fri,  1 Jan 2027 23:02:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07CA21155006C;
	Sat, 02 Jan 2027 00:02:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844570; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=L1xBIYiP00ILYmbQKI1QemVCb5nWpI72erceHtvDMws=;
	b=XsS0Sa1HaAfflQ1RGJe5IbkONJFQIHWjduiHXhQFDoXMS3xlexC9j2bRcTyRwtsXH5VHCN
	uBCGIajX6TjhSegYSinvJI0xx70pM21ZR5nh0HiQ3Jv3Ne674yizldSZ68yFkZl5pwFcNA
	JL+z+KuT65p/bjktYGPwMerLnMY+v+mn6X8gE6Ke08x34TnHpljKagUxAxjGHN6LvOnRXV
	xQB49Z24GeyoOYYrz/ABryquqdlymkKrjlMj0ds/O3MSRl2kPelTvFkCShbZ0Bb6nAaAsH
	QwsjZ/ABeI8wFko4xT6P9YHi5ZzVCyr1QyAz1fUstfnSykLYUDuiCp35yQEZSA==
Date: Sat, 2 Jan 2027 00:02:49 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Alexander Grec <alex092lap@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: hym8563: report the alarm to the RTC core
Message-ID: <179884453893.3048436.3489497770759232607.b4-ty@b4>
References: <20261229132211.1408577-1-alex092lap@gmail.com>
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
In-Reply-To: <20261229132211.1408577-1-alex092lap@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 29 Dec 2026 15:22:11 +0200, Alexander Grec wrote:
> The interrupt handler clears the alarm flag but never calls
> rtc_update_irq(). The alarm can wake the system, but the RTC core does not
> hear about it: a program that waits for the alarm on /dev/rtcN blocks
> forever, and other timers in the core's queue are not handled either.
> 
> Report the alarm when the alarm flag is set. When it is not set, return
> early instead of clearing it. Writing 0 clears the flag, so an alarm that
> comes between the read and the write would be lost without a report.
> 
> [...]

Applied, thanks!

[1/1] rtc: hym8563: report the alarm to the RTC core
      https://git.kernel.org/abelloni/c/ce43776f9624

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
