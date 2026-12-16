Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428828;
	b=qRvbbN7nqKJ8+ex/pVQ01BefUUjvSgCZ8yCtBVyoHW++pc8bRwcuCN0eVKzsl8qLuv9+
	 NeWYUVKcIRr8N3MVFQLDi3vUEK5WtkUyclvKGRjhA+5H+GL89K6LpVFEU90B2HBWjrYIl
	 mELR1PDh18GirDBMYToyCpzHxqraAbXgIGbgeSWT06/Z+qOqtkRDFpq+rAsd4khIsaf4X
	 DMOZE60SLzpGUCJODSHGI98ybipGuYZrJP4FV3wl708tIEIRARfol1tn6tjcGJ3a6f0lF
	 QBZJPFRoIm6IixLALR1qsv5KlU+bydvwd+hmXvMew/sydj3uycYVMGVVA0G4Pmza6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428828;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CoWi+6ej39/loNns2KvHJnsgwsOcCdZiuBOdTUQO1kA=;
	b=HN+NPfFsQrmu7vImbaSjH2f+aHYMlPXdR8a6wrCNtI/cRM6ArhO2QcL1BgoIAg3l+h5f
	 l52JNt0B5QgrKLw9Gdjrcwt5DW2EIMGSLjw2ne9F7myzuywMBKqnQKMiUetZ9wG7WOXrI
	 YOwhuO4FMu4lAqmmtCshoOHhEhKmr/MfKx/5EAyzm8MD+JSPinatQdV+Cjk/uHY1CX5IR
	 cAhvNEGb14vrP3GBzRE4Q8wAt0W2/r7oE6XkvYqSiHMuxxWMCLoQJB/1QAUcTM6Q4yPic
	 TgFkaGyA2P6WTOV1J68C5uzQMNhgThKnRrZlZv/x7VfU9SKRI0o0FM+3Dp93E1GE+6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TX1Itanw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=14ddbVgp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1494606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1494606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TX1Itanw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=14ddbVgp
Date: Wed, 16 Dec 2026 14:47:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797428825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CoWi+6ej39/loNns2KvHJnsgwsOcCdZiuBOdTUQO1kA=;
	b=TX1ItanwNkRDeEa33n/+c1O4ynNIksC+ArCPG+ustnA8WDvuqOv6SrFR7Xzw+FRvf52AEY
	rR1iDy/J+SVrVBZJvOiEB0Td5UVGacXHgtRECG1nFb8L1C2Fr5heqOr1+2fEsRURQdk5ug
	KxDJkZeBbq44alnepUqzKUJnM6Htz8oQuTGKDqfnTgfbfiepeCvCMP0I1P+SEEOuOQsfRH
	uYWkRkxL2sCogp7Lv/wmWN4Xq8+mth9fgqotQ0GKdWuxU9VEKM54+XAqUxfiabTienQ152
	fuMf402MFZo3PljpfQ4UKj59tTIODizojHWy5kQw73a85QQsTd/JfSZGoEft3A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797428825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CoWi+6ej39/loNns2KvHJnsgwsOcCdZiuBOdTUQO1kA=;
	b=14ddbVgpPPdRXIHIUDf/AXDU7iQQS8tMslRf6211e1jGyMgWWGCFuAIsCiELI4Sv+AHZyO
	tCV3WBAcWu97GbBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Radu Rendec <radu@rendec.net>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>, Rob Herring <robh@kernel.org>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] irqchip/uniphier-aidet: Use raw spinlock for register
 update
Message-ID: <20261216134703.UHFQjmmR@linutronix.de>
References: <20261213090520.163639-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261213090520.163639-1-shanshanzhang711@gmail.com>

On 2026-12-13 17:05:20 [+0800], ShanShanZhang wrote:
> The AIDET interrupt chip implements .irq_set_type(). The callback is
> reached from irq_set_irq_type() via __irq_set_trigger(), or from
> __setup_irq() while configuring IRQF_TRIGGER_* flags. In both cases the
> IRQ core holds the raw desc->lock while calling the chip callback.
> 
> uniphier_aidet_irq_set_type() -> uniphier_aidet_detconf_update() ->
> uniphier_aidet_reg_update() then acquires priv->lock with
> spin_lock_irqsave(). On PREEMPT_RT, spinlock_t is a sleeping lock, so
> this is an invalid wait context.
> 
> Protect the DETCONF register update with a raw spinlock. The critical
> section only performs relaxed MMIO accesses, so it is safe to keep it
> in atomic context.
> 
> Fixes: 5ed34d3a4387 ("irqchip: Add UniPhier AIDET irqchip driver")
> 
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
