Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727276;
	b=3AnpyoG2IIqKrlSZXN1q3XkPM+q8Qsh4UW5rf6JLNK1N6ph8vRYmOEbwsbIx3hJqRLGi
	 ZrNQta8Z3SqFlMabSqYoirlh4Gp484zwSW3vMaZ1u7jHaodMORNKCCidGAVJOXe4fSGQP
	 6YULJ+8NLrj3nbVXVH2Ik8PXG7fMKFNxokFaPEZAwToT/VHR1FTj2N31Yqd/Qj9VqMUwD
	 IV2E6Gnsu+sQXfyoXQsoysfmDDwhlijAo3h7yDPosIQ6a3IkKUsr0qi+hWnvDI9pBvd0N
	 dTGVgme6AjcaDDf9l45+8tpzskEXPzf49+PEvXEQvvHXSxcJIuyIZ0tEaA1JKjEn7xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727276;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=EwPL2E4LROvNfJ4TKZVaaY1tSpdiBROghCcx7Is+dUA=;
	b=iKyYAcvk9RfiGyGA58WsT8Xpo+QEJoptqYjHtLFaiyBIy6Ilz/1+02Jt+MDcGEXI3AHG
	 d23u+9nyem8eq/yC9JTkYlRkxRRzjWMelugZLFD67GOCCf3F4z/2Qh++LVs9FzcOGJqu+
	 pQX7506MKRqG1JHlBl5llDgOGUDMz5C19owdRRegQDw2XZDEz5enFsIhIv+YlSBbeyCEv
	 WTgd1O7H/RtjH6gEWZ0BxrnRULA7YHaSOoLwisJTE7oUTDViiyL06sFwAmNJtwmdCvdiB
	 r5I16y67xkYOFnvmaPQG2jzuNanle6eotQ9OogyTvlKPW+6JFsmajBVMwZvKanrtbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0lwnk81P;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="fQAB/syB";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEE3606A31D;
	Tue,  8 Dec 2026 10:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCEE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0lwnk81P;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fQAB/syB
Date: Tue, 8 Dec 2026 11:54:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796727273;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EwPL2E4LROvNfJ4TKZVaaY1tSpdiBROghCcx7Is+dUA=;
	b=0lwnk81P7eb0ol48Ft0Dbn4sRVbC3Qtwzo3CkyT9JJfKOAkKnPPpKcwShTdMRZmdJYWRYB
	Cyq/zh2i3L/pvA3NX56thxg28OQtqxNcrNHiF68/H/NqmP1MRRVw326H2+obFri+5oKbhT
	1JV6Gtqbz7SYKoBrQmhCkqeodMyfgpuRht0Fu1HEUDhJ7HWURSUppeVCY4Pv9IGxut4FR6
	5wpZxHFq3WYmCtVzcF3LqInRxTh3mwKaVZ8yAiKuYKkILBaiISkKpV/mAU1yl5cmT9U20I
	pt57w1dWFdlJhPIuD0+Ti/Q5WHLe5eQi184yLVj+Du564xKHNTxTDJ0AOnDtHw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796727273;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EwPL2E4LROvNfJ4TKZVaaY1tSpdiBROghCcx7Is+dUA=;
	b=fQAB/syBhApNdkSxP3molUFsNdtc0hNwe78gMR/vfcBghdWaW0z6Sw15/dj5uSPag9Xlhj
	n+1xvYc5Hm1aLxDQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: lee@kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	clrkwllms@kernel.org, rostedt@goodmis.org,
	quic_adharmap@quicinc.com, sameo@linux.intel.com,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Message-ID: <20261208105431.EV1q0XES@linutronix.de>
References: <20261208090233.214120-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261208090233.214120-1-shanshanzhang711@gmail.com>

On 2026-12-08 17:02:33 [+0800], ShanShanZhang wrote:
> The PM8xxx PMIC interrupt controller is a regmap whose .reg_read and
> .reg_write callbacks go through the Qualcomm SSBI bus.  The regmap is
> created with .fast_io = true and without .use_raw_spinlock, so it is
> protected by a spinlock_t; the SSBI bus serialises ssbi_read() and
> ssbi_write() with another spinlock_t; and pm8xxx_config_irq() takes a
> third spinlock_t, chip->pm_irq_lock.
> 
> On PREEMPT_RT all three spinlock_t instances are rtmutex-backed
> sleeping locks, but they are taken from atomic context:
> 
> - handle_level_irq() calls the irq_chip ->irq_mask_ack callback with
>   the raw desc->lock held, and from hardirq context.  This leads to
>   pm8xxx_irq_mask_ack() -> pm8xxx_config_irq() -> pm_irq_lock, the
>   regmap lock and ssbi->lock.
> - request_irq() -> __setup_irq() -> __irq_set_trigger() invokes
>   ->irq_set_type while holding the raw desc->lock with interrupts
>   disabled.  This leads to pm8xxx_irq_set_type() ->
>   pm8xxx_config_irq() and the same three locks.  __setup_irq() itself
>   is not modified; it is the caller that makes ->irq_set_type atomic.
> - ->irq_unmask is called with desc->lock held as well.
> 
> Taking a sleeping lock there triggers "BUG: Invalid wait context" /
> "sleeping function called from invalid context" on PREEMPT_RT.
> 
> Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
> regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
> Register the PMIC IRQ handler with IRQF_NO_THREAD so that it runs in
> hardirq context on PREEMPT_RT as well: it only reads the PMIC status
> registers and calls generic_handle_domain_irq(), so it must not sleep
> and must not be force-threaded.

The reasoning is that this is an IRQ-chip which is not not behind a
slow-bus and as such it processed the requests in hard-irq context. It
should not be force-threaded because the interrupts in delivers would be
woken from a thread. So an additional step for no reason.

> pm8xxx_read_block_irq() uses raw_spin_lock_irqsave() to keep the
> locking discipline of pm_irq_lock uniform.  The lock is shared with
> pm8xxx_config_irq() and pm8xxx_irq_get_irqchip_state(), which are also
> called from process context; taking it with interrupts disabled
> prevents the hardirq flow handler from preempting a lock holder on the
> same CPU.

This way more verbose than I would put it but okay.

> The critical sections only perform MMIO accesses and short udelay()
> polling, which is valid with interrupts disabled under a raw spinlock.

Worst case is 100us so the worst case is not short. The documented worst
case is 20us. Might not be sort either.

> Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

For the code change itself,
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
