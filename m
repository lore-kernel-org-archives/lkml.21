Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832477;
	b=yERhnmQVEgUY50Y1aXPtySGJBijcMVlNMCKaedG0hFP3sQOnsHK4oaVl9FX4iiDT79Bb
	 q4gPIi0wdI/ON/cJ7KPL/CkQn6/KvCtszPV77rYP+pHLwLh+THCKLbcfARRAZ749yprHr
	 209MSHdMNm3CdpmAY/BfsQV1diKESF/GVQaal98hJdQYSdN1x0GQaXFIwHfS/qaH56MQo
	 LGyeRVW8roUWzrm+i75CGjZqsk4O1ZGew1uKFjg19dwy4SW38JP9OL2pAZoFTpepmi8ah
	 cSPTQNdjUB43vlnTXwxMeBk3hVEAWSwXQJfB5V0OJ7QWvPCmP72JrfR1M+Z8nMrbSZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832477;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=IyY1GO1spqc7e3NmpnJWiLojeUtgUpgBvCfAD3KS9Uw=;
	b=YfN+86qwFHDerw3haYn1Hhpl+IFru1A/C0oKYWxOK/K66EPH0HtpZsXuqAU+jYjVSpm4
	 HPnHXUmLiZOyqiUT6EQvFdJbEMbhTU4E9k47OBc8kjSHLySArW80Ty5+7f+r6HJPEQDHg
	 z5cvU8QXADO4UCmft3m2I3mku7IPB4W8dqtbS3fm+VW6t/I61PG1J6chRB9PUExerz8Ng
	 q7WQEw1pqJrp5LHAdzRBAjO2F7slV7Bgw309WGSS3bnsMiX+6Sxuuns4jJMqXVG0ex816
	 hTiL0R5HxfLAnvuncsMt90Kx8B5dw5AG1Tx1rU/GtfhXvzSR8o3sNkmPYbwGJaahDHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HQEWlioU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ix5iH1WZ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF55C606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF55C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HQEWlioU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ix5iH1WZ
Date: Wed, 9 Dec 2026 17:07:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796832473;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IyY1GO1spqc7e3NmpnJWiLojeUtgUpgBvCfAD3KS9Uw=;
	b=HQEWlioULlRkwzyPPiL2wLz4Wrp+EFa5jFBxHwTUqtoatOKTYm+FWGBiF/iG5ZwROtx8+U
	UW+shrigT9usJ/bG2bVAUwEyOwGXbQxGMhm5McNY2EMI6OQ/9XvynRy2hg1M/0mSdLxfbz
	BtKSfp3hFF0Dm59g/adsWoPXFTkv2AheeNhj78N/dUnLtTqi50fjiLcUfADUxmKGQld7qt
	2uhJlPF6uI9zpxu7B3DqbVTmrgc102b5FRqKS7H9zxXAKX6YfDoRq0iYfoOOMAshHaMQlI
	1hDLcRnyXYwN7Qq53Dl5h/idOH0tZb4ywtsdQIisJVwTAK81v0wKyWLSauJlnQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796832473;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IyY1GO1spqc7e3NmpnJWiLojeUtgUpgBvCfAD3KS9Uw=;
	b=ix5iH1WZku5oYiKnWx/IoHPlut+CM4aVfvPJ21WsuA72tvSazuxBeIoJXPVMJp+e/JDv6N
	LndxCCRdpfFOcMAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-kernel@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Cercueil <paul@crapouillou.net>, Marc Zyngier <maz@kernel.org>,
	Paul Burton <paulburton@kernel.org>, linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] irqchip: use a raw-spinlock regmap for the TCU
Message-ID: <20261209160752.slh3RX2G@linutronix.de>
References: <20261209120316.301331-1-shanshanzhang711@gmail.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261209120316.301331-1-shanshanzhang711@gmail.com>

On 2026-12-09 20:03:15 [+0800], ShanShanZhang wrote:
> ingenic_tcu_intc_cascade() is a chained interrupt handler.  The other
> TCU irq_chip callbacks run with the raw generic chip lock held.  All of
> them access TCU registers through regmap.
>=20
> The regmap currently comes from device_node_to_regmap(), which creates
> a generic syscon regmap backed by spinlock_t.  On PREEMPT_RT,
> spinlock_t is sleeping, so these atomic accesses can sleep.
>=20
> Create an MMIO regmap with a raw spinlock and publish it with
> of_syscon_register_regmap(), so the IRQ, clocksource and PWM TCU
> consumers share the same raw regmap.  Behavior is unchanged without
> PREEMPT_RT.

That looks okay. That irq-chip locking is already correct so the regmap
is the only piece missing.
I did ask if we could make syscon's regmap use a raw_spinlock_t instead
but somehow nobody tried. This is roughly the fifth driver making his
own private mapping. The last one replied that the registers are not
shared with another driver so it is not an issue=E2=80=A6

> Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Sebastian
