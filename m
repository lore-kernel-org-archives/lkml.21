Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416261;
	b=vlTMgN0Dtgk3WG4BX4I5NgTGbYCU14SsIJdjLT8MyVbCykUVNX3ZlDOWB37RUuZnrHna
	 oQEl96d8szNCHIA/ELXgQusOASYKqP5FTYYjG14Y3BAEJeSXyWmAQiaqqjlVqUKpsT1lG
	 TpIH0zV+uDqB9o/3M3DDB9ug3wvO12Ji8P+gNAEiAVNl3YY8+AZi4+25EiEwZ/QgF/C29
	 BjmW1X7hKsNcPiUqxXfDfWPYBEgxEJcYvAdFgVFxPbdlRNynLBuav3Aeus0VW63cZFU1h
	 59efjzQJZTPnZV+XiqRpEFaEywfhkSDRiVZRs6Bvj/1C5JqtUXyPXWqbjdkKe3JbGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416261;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9Nu3Hs+YY88jCRVMjpWGHIFlalwcEWQHnECgQFVKcxU=;
	b=dO47WLGv24irX2J9bJzYlXJRH9VviKIH2auBHyeAbBKLs4ZkcZrUmmtcKoBrsviRFpbl
	 AqTWeLyIzWOxAzp01TNffKNdItjledU2kXklK/MoI0OKJSodBi7umpdgpeJ6yjHQLPZ3E
	 JgV2nVXiRBRqoyGZoCcfg2QDNCXWnElYCvO6dV0Jm9rgo9UhhCOgt4WlRyMaREH8x/VG0
	 +tkVBVYAAcRsLlJ3mObaUsUmLydZLS37gxCGc9auNjg3vOJG28kH8V3B2dl37oUec0CVB
	 9HseKCMKZnuNcKs2cmGQMLw3dKBSNt41slf0M7ZPd4Wqf6ipWUzb2qiZnnpWLX5//Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4pdAF3x8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="4g/RKI4+";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0B8606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=4pdAF3x8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4g/RKI4+
Date: Wed, 16 Dec 2026 11:17:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797416259;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9Nu3Hs+YY88jCRVMjpWGHIFlalwcEWQHnECgQFVKcxU=;
	b=4pdAF3x8EYcMfXL/ffUeFbvqcEao/T1lR6UyCpl2sc+hcqowaIWXYrYyB9V80m4pISjuap
	oLZ7Oax8iHZy9riNveGoJVI3+40/FSHYI3tkMErLZAAxnMlc87AwLHY6tT7zhc+U9RNpTt
	3GHSVyAdiw6r76TZWj+1OQpyTaGUnP2m/qdL9GOYMR6mbQgQP2MsrOrg3KSlF0VjVNehfK
	WWOeHJ21AcsqkUKx8h7/LINZQg/BH/i7ex+ICiPcuyN8GM52Un1F8OR124md9KkBTiB6yv
	8FktdqhILpZ6b5F0l/ADH3HKJZcE+HiykVUg3NWK9gG8q9iRGPB/AFyjfTWUDw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797416259;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9Nu3Hs+YY88jCRVMjpWGHIFlalwcEWQHnECgQFVKcxU=;
	b=4g/RKI4+jtUmV5GpjIlPaGsPfL0Zq0z3YS0YmBTVqsshIJ0z57yHVCYujfVvVqa9JcHfWZ
	vO4BYxDzEiJGJVDg==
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
Subject: Re: [PATCH 3/3] misc: hi6421v600-irq: Use regmap update bits
Message-ID: <20261216101737.InQTGwoO@linutronix.de>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
 <20261212085118.67875-4-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261212085118.67875-4-shanshanzhang711@gmail.com>

On 2026-12-12 16:51:18 [+0800], ShanShanZhang wrote:
> The mask and unmask callbacks are irq_chip operations and run with the
> genirq interrupt descriptor raw spinlock held.  They previously acquired
> a private sleeping spinlock and then accessed the parent regmap, whose
> SPMI transfer path also takes sleeping locks on PREEMPT_RT.
> 
> Serialize the read-modify-write with the regmap lock instead of the
> redundant private driver lock by using regmap_update_bits().  Together
> with raw locking in the parent regmap and SPMI controller, this keeps
> the IRQ-chip path atomic-safe.
> 
> Fixes: bb3b6552a5b0 ("staging: hikey9xx: split hi6421v600 irq into a separate driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

This looks correct.
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
