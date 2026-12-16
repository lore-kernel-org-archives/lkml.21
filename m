Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416771;
	b=0qB5+i0KEDU7/qRQJE6Y7l/YTIQaACkmF4aMSER4MLGyI/V8dUA2oKSMzckJeOnc+AQj
	 ngY8DZPr/j6JKzaHmIAUFCXOknGNEonNf9hQ/rbNjB40C3GtSrPctVImSi96m/kfNAiFq
	 mbg3icXq1iG5MA+CZzcPRZMDil3IshDWfXOrEniwmgO6EstcdjWa5A42erTv1Llc711b3
	 fS9Q7gp0DqwNjsl81+SekRGSliqVm+vCAhIsDCtJD1T26Ub4CqPkRIxHMV2/H6+IXjylL
	 FMM8R1b7meOpbIQoQa1zb6XJs9T9cPI4UagGHaiofTYksTFBdgrEHk0ABmrweilp32Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416771;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=S01YALezUScyQyiTNlxVIXnOKlY9yFVKWVV85y+cE60=;
	b=yW/SnSrgVOhkuaIa6rfA9kkmdvTr73zicwZZRDG9NEcv1arxtBjwRNtdmgOAB2c5JewI
	 pylqDwEAwr61r98gSWuQMmiXfyWLDW3m21BAhEVQcbaEEufBcwoHFABL8jpwp5ec/xhUM
	 COZXBae1Tt6Mr5USynjQYXbzUa5DzN81GzRGlPy8YWyuwdxHvOIpBOlST5rQpcd9UAXho
	 X4lv4cL7flj37DgZO1Q7eieFqNSV4ZQcGRARCody3T5uRwodfjD4rTsXO3/3H1yjgDlod
	 jppJXcedgawn32EoH1HjiK5mObvFrv17G04wB5nK5pv+cmMkLhwH+AHdQq78yMJ7Q8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Xm1wQnr1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+pmyD54B;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08AD606B71C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08AD606B71C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Xm1wQnr1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+pmyD54B
Date: Wed, 16 Dec 2026 11:26:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797416767;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S01YALezUScyQyiTNlxVIXnOKlY9yFVKWVV85y+cE60=;
	b=Xm1wQnr1MJY4oWTF08gmJvHbDz4br91xAOe/61cHfloLXFXn33armJGU4GQJW1+g8fAf6H
	JY+ljyZk41ck4qyPQmciFwH1WdxOm7mnnV1H1oW5ucyW3pjEC4VkWAUKqHEICEYBYaD/RJ
	vB2sxh0P7eghNwQqHxGAHd0YwNgka6QPcghP9hxRRdojpNus6VzdydC2Her9lKo9cKOtaT
	f8dcocbcLtr05SkPD5cfPMG/7BIW4cY7KoWeA8MmRZh0S5a7e+vs0JzBrNnyS2ta1sSgFq
	FdzGrVW0DglqWK4UTy5S8AaPxL4JjCIgJPme3EiQpFJxPCNZAK8ohsI4oyCa9w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797416767;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S01YALezUScyQyiTNlxVIXnOKlY9yFVKWVV85y+cE60=;
	b=+pmyD54BSTGskzt53ihaX2mscdQLpfzDy5J/qdW8BrejtBgPWBnjmYbZQqRNJQ1qlB2pW3
	VDTgjFTkM4R/3tAg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org, Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH 1/3] spmi: hisi-spmi-controller: Use raw spinlock
Message-ID: <20261216102604.tOM9A8Ps@linutronix.de>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
 <20261212085118.67875-2-shanshanzhang711@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212085118.67875-2-shanshanzhang711@gmail.com>

On 2026-12-12 16:51:16 [+0800], ShanShanZhang wrote:
> The SPMI transfer lock protects the controller registers and the bounded
> MMIO polling loop used to complete a transfer.  This operation is reached
> from PREEMPT_RT atomic contexts through child PMIC drivers; for example,
> the Hi6421v600 IRQ chip callbacks run with the genirq descriptor raw
> spinlock held and access the parent regmap, which forwards register I/O
> to this controller.
> 
> On PREEMPT_RT, spinlock_t becomes a sleeping lock, so taking it in these
> paths is invalid.  Use a raw spinlock because the critical section only
> performs MMIO and never sleeps.
> 
> Fixes: e562cf3aea3e ("spmi: hisi-spmi-controller: move driver from staging")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

I am not sure that this is the right approach here. Someone with
hardware should look what this change means in terms of latency as a
result of this and whether or not this needs to become threaded instead.

Looking at hi6421v600_irq_probe(), it is a bit odd to have
|         ret = devm_request_threaded_irq(dev,
|                                         priv->irq, hi6421v600_irq_handler,
|                                         NULL,
|                                         IRQF_TRIGGER_LOW | IRQF_SHARED | IRQF_NO_SUSPEND,
|                                         "pmic", priv);

this will result in two threads in the forced threaded mode. Not sure if
this was intended. The handler uses generic_handle_irq_safe() which is
either an oopsie or the interrupt handler was expected to be threaded.

So am hesitating making all locks raw here.

Sebastian
