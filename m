Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636748;
	b=DStMmYb8Q3CNp9ZTMA5w4UlpX8KWijtQmi9SHP3liAtAy7wGOb65H4aZYqN2TVLZkDW8
	 Ep8dkKronQ8WQbn216dRlQhDsDrI05CDUMuH0yG9wdAiR2MvU0B/qmDUCFIsk+ZsIxvUU
	 evxDQtyEavGPFOYDRCN4HvFKmiwodDkhbZSc5j6y9U7S9x8JYj0nSnSsuRzTFhnvHunVH
	 NjqeWG2bHZS47eaRDn7LRiamJiB4tkSj7BdWF912zT/RNYeftKF5cw+0ZNRtDgFIPcWW1
	 szuoFgOwkpIGCZkH//5gM7Luypjs60brSRMgtBRh2tGI81iB4NFTtyG9lWDCRnXAw8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636748;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=yJGqrzo1Ec9K1zFYG3VsgkjLKjx8/47r0Ax2ztAnkOc=;
	b=1zt5Jg0g8cYosKaxmlRDnYBeYr18jl++5Ly9gcIKebYcGkCRp3Yk1zDOcUbbyPaJwvYn
	 t7RIXQ3KdrsbE/YYgIw8h8yaehVQAbG6N2158kLCAr4vaocanExFiYfe6ECFYhLh0VpGp
	 nrRrBnWIF/VU7Ff5HNRLqKlQhhXDVElVZG1SOdnFqqiP6qliVbQYHfhiXRpEX4i6c8XDr
	 0PeM7Q80cMdUeHBJaNs3tzs4ZjZzK94wvBQkcjSKpnmxUWWUaKjQ/9BQzpAHORdftVTWe
	 3WYAAbVNbJ7WGwHxfruqWMXyXZhZFeWNTW2R6wmf7CpYLZXCL/J1eYYJxuAanESrjZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=byDn4BuN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QfvF2i+5;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE77606A31F;
	Mon,  7 Dec 2026 09:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=byDn4BuN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QfvF2i+5
Date: Mon, 7 Dec 2026 10:45:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796636746;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yJGqrzo1Ec9K1zFYG3VsgkjLKjx8/47r0Ax2ztAnkOc=;
	b=byDn4BuN5drVD99Vsc6PSWb3QA2JY30j2oV/hIGb3proTyoUw81UdLlsZEDTLnqIb4v+eI
	LXUSnmZixwpJHv6fFlNC/m8N5Tau0Hg0ja3Dxe6981FeTdISZGwpdkeKBrL5ho+R2+rslW
	+cqcLMFE1FZmd1esMn8wt+b417Ldh2zUs8DJQXosmt800mrEJTCnSsG4vCkFdz/bCQmMZZ
	eaGaZPYowvc6QbsiHhB5tlXflimpW3bPkPqdGPgzXjCXaLEauJsaA7xRRVnxhcxx3Nx/tH
	IZT5tgFeUgs+CVpyVq64MsGS0yBTt4pszlywuFeNYyVzHR4BMQbbYVFjEphQlA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796636746;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yJGqrzo1Ec9K1zFYG3VsgkjLKjx8/47r0Ax2ztAnkOc=;
	b=QfvF2i+5OZvR7ZaLROm7cJk1BzHlYobb0lmc3zyqgOshFYMdnJYL6lyNryNTU8+KUkZ3+P
	B1cCTeV8pBQH99Aw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: lee@kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	clrkwllms@kernel.org, rostedt@goodmis.org,
	quic_adharmap@quicinc.com, baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Message-ID: <20261207094544.Ax0LCyGs@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261207065439.18991-1-shanshanzhang711@gmail.com>

On 2026-12-07 14:54:39 [+0800], ShanShanZhang wrote:
> Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
> regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
> pm8xxx_read_block_irq() also needs raw_spin_lock_irqsave(): on
> PREEMPT_RT the PMIC IRQ handler is force-threaded, so this code runs
> from the IRQ thread while the same lock is acquired from the hardirq
> flow handler, and a plain raw_spin_lock() could deadlock against it.
> 
> The critical sections only perform MMIO accesses and short udelay()
> polling, which is valid with interrupts disabled under a raw spinlock.

This looks like the right thing to do.
The two irq handler
|         .irq_handler = pm8xxx_irq_handler,
|         .irq_handler = pm8821_irq_handler,

are used are IRQ chips if I see this right. Shouldn't those two be
registered with IRQF_NO_THREAD? The commit message had something
about setup_irq() but I don't see this.

> Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Sebastian
