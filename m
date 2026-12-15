Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299604;
	b=MMdo9sc2sjnwqoZPGrGcXW2Hbntkm7+LZ/Bpa3bpzpLFnwQlkz0cf0ZmUxqMxkbhe6vj
	 GjbH6V9Fx+vxAaUUp/hmy246GTRnZyftSgcvjxoI0qPydMrFqaP12lMmJXPsccxDx6gkH
	 V+vdMGQBbKeesJcxOUlRVrS1mV0gYOfa53VWDWNZvQZOYYEGbespVVDs+BL10tYPIcAb9
	 Um3ln8PYxAyKB0cyhXyaXClxwO6NIaN51sDJu7AgPdJTcOKORq8cqY0Hy/Za51sQPE+5u
	 j/SVC8wlN1RZZ6YtEYQI1OlJfzByxXysvFKm/zyNuw5MOybk8nU9yH93GXcFMHgAgsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299604;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R7Xzok8GcAt74xllcDq73k1CdP2YJ5HFpNmX1ih1z44=;
	b=Wnwatcmw4Vf0x4tYR68KYl1DraxFtBIJ6Cx9tKxbYLg1L1ZA7I6ywqA7Yj67p35GPGkr
	 PvbsR++GEIUzSzfJG/axbXMcxeKI517ROBPUnZFuivSgYsvhTHN3aXYLvzlo4adwDIoNu
	 4wqGoSm9oQbc7vXKNKQ5RL0Dc5zhJRNcOEW3swVn5190jvPdX3TtImc3lEabFxRkXUZho
	 U6mak/vXy4wBjOS5u0/w+bTg2kdnKLmiZ7TPjpv1mRJ2KE/3i+rrrTc9zuJF09PbFIwKc
	 fNuOIX4XdPMreATgAD4G/BVebvAl1bWlhPvykT9w7YQaYeeNdk6iDQHtfZuvHBfGKaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DPjkb/1l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C159606A31D;
	Tue, 15 Dec 2026 01:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPjkb/1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5C91F00936;
	Tue, 15 Dec 2026 01:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299603;
	bh=R7Xzok8GcAt74xllcDq73k1CdP2YJ5HFpNmX1ih1z44=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DPjkb/1lwYe0VFdNJFaiqWqfjMurY71H7jQBaCFMQ7ItwoIrcR5IYLOpvfCFE3iem
	 g8y3NL7DbGwWXakD1QyQdnDjmZrovqJ26pLP2gzEcTTGd5E21CAFuClsaQNiDNAV5a
	 pNXD60En0GDNbO1oKWzwpWMvoUcn5wT3yLsen9A5YCP94Foaa2szwugL4IcQcWV8Ns
	 g0dRll/JOkf1lj7klSdMqN2CEp86/gBVAYYxojv1TajNi8qwDXnJiPQhV++eXIwmox
	 8Qi+42KBapYW4et3bwIcAMueD2AWn78hYoP8BOHlOPCk0sUsRPb4AhztiTrUsjR+gX
	 +KaRng+KbUWZg==
Date: Mon, 14 Dec 2026 17:53:22 -0800
From: Drew Fustini <fustini@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 2/5] riscv_cbqri: resctrl: Add cache allocation via
 capacity block mask
Message-ID: <ayCdkkm0RmmFj72I@thelio>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-2-bd3fd85c9eff@kernel.org>
 <sashiko-outbox-264939@kernel.org>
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
In-Reply-To: <sashiko-outbox-264939@kernel.org>

On Sat, Dec 12, 2026 at 03:34:32AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] riscv_cbqri: missing smp_mb() between rq->curr store and
>   __switch_to_srmcfg()
> - [Medium] riscv_cbqri: resctrl_arch_set_cdp_enabled() returns -ENODEV
>   not -EINVAL
> --
> 
> commit 7a17f0fc6c4716d2989be472c281b621a814493b
> Author: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> 
> riscv_cbqri: resctrl: Add cache allocation via capacity block mask
> 
> This commit wires RISC-V CBQRI capacity controllers into the resctrl
> filesystem for L2 and L3 cache capacity allocation, including CPU hotplug
> domain management and task/CPU RCID/MCID tracking.
> 
> > diff --git a/arch/riscv/include/asm/qos.h b/arch/riscv/include/asm/qos.h
> > index cf19e8438bb93..33ee49625a6ab 100644
> > --- a/arch/riscv/include/asm/qos.h
> > +++ b/arch/riscv/include/asm/qos.h
> > @@ -24,7 +24,7 @@ static inline void __switch_to_srmcfg(struct task_struct *next)
> >  	u32 thread_srmcfg, default_srmcfg;
> >  
> >  	thread_srmcfg = READ_ONCE(next->thread.srmcfg);
> > -	default_srmcfg = __this_cpu_read(cpu_srmcfg_default);
> > +	default_srmcfg = READ_ONCE(*this_cpu_ptr(&cpu_srmcfg_default));
> >  
> >  	/*
> >  	 * RCID and MCID inherit from cpu_srmcfg_default independently.
> 
> [Severity: Medium]
> Is an smp_mb() missing between updating rq->curr and reading
> next->thread.srmcfg here?
> 
> In fs/resctrl/rdtgroup.c, __rdtgroup_move_task() and rdt_move_group_tasks()
> update the task via resctrl_arch_set_closid_rmid(), execute smp_mb(), and
> then check task_curr(tsk) to decide whether to send an IPI.  That Dekker
> protocol pairs with a full barrier between RCU_INIT_POINTER(rq->curr, next)
> in __schedule() and __switch_to_srmcfg() during switch_to().
> 
> On RISC-V, switch_mm() is skipped when switching between threads sharing an
> mm or to kernel threads, and membarrier_arch_switch_mm() is conditional.
> Under RVWMO, the load of next->thread.srmcfg can therefore be reordered
> ahead of the store to rq->curr:
> 
> CPU0 (resctrl move)               CPU1 (__schedule)
> resctrl_arch_set_closid_rmid()
>   WRITE_ONCE(tsk->thread.srmcfg)
> smp_mb()
>                                   READ_ONCE(next->thread.srmcfg)  <-- stale
>                                   RCU_INIT_POINTER(rq->curr, next)
> task_curr(tsk) -> false
>   (no IPI sent)
>                                   csr_write(CSR_SRMCFG, stale)
> 
> The task then runs with the wrong RCID until its next context switch; during
> rdtgroup_rmdir_ctrl(), closid_free() can immediately reuse that RCID for
> another group while it is still active in hardware.  Adding smp_mb() before
> reading next->thread.srmcfg on the switch_to() path would establish the
> required pairing.

The read of next->thread.srmcfg is already in mainline from the merged
Ssqosid code. This patch only changes the read of the per-cpu default
next to it. The window is narrow and srmcfg is only stale until the next
context switch. I don't think that justifies a full barrier on all harts
when Ssqosid is enabled. This issue is not likely to be serious on real
systems.

> [Severity: Medium]
> Should resctrl_arch_set_cdp_enabled() return -EINVAL instead of -ENODEV when
> CDP is not supported?
> 
> rdt_get_tree() -> rdt_enable_ctx() propagates this return value directly to
> userspace mount(2) when mounting resctrl with -o cdp or -o cdpl2.  Returning
> -ENODEV causes mount(8) to report that the resctrl filesystem type is not
> configured in the kernel rather than rejecting an invalid mount option,
> unlike x86's resctrl_arch_set_cdp_enabled() which returns -EINVAL.

The mount fails in both cases and only the errno differs. I can change
it to -EINVAL if I end up respinning the series.

Drew
