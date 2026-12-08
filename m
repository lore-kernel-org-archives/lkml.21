Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796723445;
	b=E2zJ61LDo8v6SzC6/DFPPyVAC+4wy7U7fhdtdHzNG1gdfXACLpHmaoXEuKmzE/77Tk2u
	 u3f++Psn/U5DuQ+AzroT9ugxeBs5Mc4rtOfqawx7SgNXiNwLl4ZYauXUwyPrkzztiieB+
	 OMK7k98mzIQbVeIjMjJF0FQyaaXevj8VgZu640yVtzr2Vbui2RsYKAIkk8QBKNcsUQTp/
	 quDNLzL8IwN9+PCzW83z/wFL6o5yFSdnhlRXK7koGSy1REZY3JOp2IK+QW+9d9wGl7Tph
	 hQYrbEczLFTNNPAoHmKx80xwEoPEB9XUrRKzuRB1JcYcCTuj9DWLOKChsEJsOCFI8Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nve3YyKX4k+6YN2+xPcGXjlzuBrhV68pcO6HPVDE6uA=;
	b=Xvhquw4mvU3i0MOz0z0CDakhC80zLxy1qsrpR6OOulVe5mE4ds1TfcjVdxDcO6WZEApO
	 mlt5gbK26j9Os/kvdGMQjTqDjt6Qyze2l2a8oJ9ETGvyM9yREyet25qQykCi/iEPCSFmI
	 UVnUsJ4me49+3z/nIXPG1gC4+WljD9sSo+cEasHIgR/93PmXf0wKC5RB3qroZdC1YmN/1
	 mtAfk3PZKI0q+/CWW2JtEuLDqAH52utIRLEP5m154ZtINuPE9FZXp93AEqUtsg/iPBsVL
	 v555Nxq5PjI29MjBgNEC48NA7mipIt+2+Zju5PXZHrUHeEsDYS4g93TfgKZhQkiHoow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykk6sC8Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41CC606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykk6sC8Q
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso38673385e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:50:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796723443; cv=none;
        d=google.com; s=arc-20260327;
        b=XX+9rgizjf2o5s3KCdOcPmx4F+Xn4tKa++jZj2cZE89ed/9QQyUWpDr3k29Y4718FK
         seD78Op/fJHNzjt9exAwR+BbOhS5NYQEGTChrowLZRG0pdSGcfbHASqD0dWjU3Nxu0vX
         HrdQM4htckdzQyF5W0ifPIFigIhjc5irVMQMBuvTzrI4ncURv2eDIYHk5qZWf1/X09+D
         JE61DcZFDE/xQCF5+H6tGW2wpM6X67XrD2IZrXzKjSf0KjTDH9GgpnJFNepS3yw6cPPl
         oy4owhJHZKd3fccG4G7NCOzqRwWFUZcs6rRXOz87H2HwZ4WliKwPxzfl/Q1p2wEt+BHZ
         kZLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nve3YyKX4k+6YN2+xPcGXjlzuBrhV68pcO6HPVDE6uA=;
        fh=z+rGvYPJVUtqPX/4nP/kZavkM5uWaudI3CIBGC5cgG0=;
        b=PKpyEgCqpaBIEzV4W8UkadKGTuokP/hiPjkkDoO4Z5r12hB5E4JNEAYZhzqwcfzQCj
         Pg0O5R0pultRqNg0sCNKx7nvjWMxJ3iQ+kVI0Wg4mNKPBVmfawPi+UNYJNcjDD4ywsf7
         CGSGo/IdLI5UYwgFhgJMm1r1mpwD+o5UryC+mvQXWasBLx3Ej26gGAx612pzCrYkUrAF
         N86UZAieCt/7nbdrLbd5CM7M46LmiYhFt/7K5yXZYr09rlC09oCfu/4bMWSzrmvSBGXP
         mzqtGWwZdX+JPpFaBsX+f3TrqyvRr9kcT9zIuOezv4nAgCPDEQN3k166tI1xLc4UtGn+
         q2qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723443; x=1797328243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nve3YyKX4k+6YN2+xPcGXjlzuBrhV68pcO6HPVDE6uA=;
        b=ykk6sC8Qj8bc+F4kx8T0GJ+fDF7CZpgo0F7z1frNJAzTe06lZDENafYwfy5Odq/sd8
         PYL8+Etqv/9lBeHyNVrutfm1UYB7AeWHwhP7FAO9wunbJxfOPKNo/cz/N5ogo8jyZIZj
         mPnVl1uV1dNSauRu5VqKLZCIhiHtV1xKLv4CYlhJ/wW3ssV4q1G6KAkAbSfAi+0a7mdO
         A9MQjyNxyGCA8vuS1uIQXBrvqpzgPFB3hLNSDynp2leuteDPWWJThuF8TVgwrw7y2rA0
         4jTu3Og6wtZOFBpPU0vBAFX1cE/T95IlZES5l93cuNOW2KtvvQmI3b0HL2CDokpVTMaQ
         00Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723443; x=1797328243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nve3YyKX4k+6YN2+xPcGXjlzuBrhV68pcO6HPVDE6uA=;
        b=aeffVV+5JoxCl3TOLmmkfLpU6O1fSeES0l0+9xtX5xFgcYdRWwB8zHr/YC2mqave9J
         3HGu8nHFWVS0LIf5J7SCD5E5VFwZJrENNxoMBX8IGvkqH41K6P4p/CPqhU3R+kDD/9qD
         d5Haibzle6V/Ex0LhEdxYv/IK0UpR8PsI8XZprlLTo2pA6dGqc8OUhBKl6KoBaTtSPqD
         RlFMX4h8FdFMjmqeUvE+DGyQBwYX/O0j25tu8XfD5oOs2C7tOWEpDCxN1jjbayshpxce
         jNi0m+yhYxxKlOJsBJ2hORhoCWqof7DvRjzMYcAm/UfOZwF7Sczve4n/94hgiRIurBmU
         tuBQ==
X-Forwarded-Encrypted: i=1; AL+hErFSoe9WtVNOkDsOBItrphuvUyFoO4WhM71MOaltqzChf+N0b9p/fXcSgF5SUo6aZK/psFU9BMBczpd8U1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yQ4gIk3h9TfgSuyV8yfdR4KDIfy/aHTwY0GI0pDMGSPb+18BY
	WVjOz89jC4OJxmBm+FAJY8xuD1gZA4cc2Yna4/cpkRAJib03LgHSKaIt3jvzNCBUDKRBl4YZCxG
	hB0MNOg7B+izC62vwOIWOe3QhqVo9MK1cA/YNapE=
X-Gm-Gg: AZFdTZdqtnsaqU4Sjd0mFVvB2n2j7/YS56saybFLbIrjqKI9cLWrZD3XVGn4+5D6kc/
	SRdZefTEP6DyP/KHsJs15c5muVtG6URXr5ck7+lKmaVkLFxuShIsEAnhfomKjaRdkP3UdMDRWTu
	sEnIPZ7ca4SEO+Y/jMnSqu0R/WZOBBnWVXzB2LwCmzCOBJhag5qB4p77wVeSHobi5raHtu8T8yL
	eameNZQ4zBP0hZPQHC7uWQcitouX3AzT2AqCDROKix1jBo24do+uzpgBHcEn4p3FjKHwlQeJ3VM
	tTVcHF3gobwynFMi4inkaF/F5+OMQZnukE0i7PWiOSglVKCVGHEIWsBGDLJjT+2zozQhk7OqG7N
	O2eHABD433Y0Z+n3yB636/1qdH29ydk0c/UViF9d1TQKlCRoX6apezuEmJ9yL/CW8PDReuNsOZ4
	CxdtrqIjoaS8Z/kc8gpQ==
X-Received: by 2002:a05:600c:45c3:b0:4a1:813f:2a60 with SMTP id
 5b1f17b1804b1-4bbeb8512b3mr247947095e9.11.1796723442549; Tue, 08 Dec 2026
 01:50:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-4-kunwu.chan@gmail.com> <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
 <d672ccf1b72ce44a74cf689fc2db9f08166b55f8@linux.dev>
In-Reply-To: <d672ccf1b72ce44a74cf689fc2db9f08166b55f8@linux.dev>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 17:50:31 +0800
X-Gm-Features: Aa3M54ruuOOWqy3sogUANcr8p_1oDGpzP3-iq8iefozW6wHbxhGmyza_Ny4wLtI
Message-ID: <CAN_Opa-bg3qot4VjnxQ4uEO2qrUx7hYM+ABjZpyzCcZQ6k70MQ@mail.gmail.com>
Subject: Re: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
To: Zqiang <qiang.zhang@linux.dev>, paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, puranjay@kernel.org, shuah@kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:27=E2=80=AFAM Zqiang <qiang.zhang@linux.dev> wrote=
:
>
> >
> > On Wed, Dec 02, 2026 at 12:18:01AM +0800, Kunwu Chan wrote:
> >
> > >
> > > Avoid the completion callback round trip for expedited GPs that can
> > >  finish in the caller. If the cookie is already complete after taking
> > >  the locks, return. When starting a GP, scan each retired rank once
> > >  and use normal GP completion. The fastpath preserves the guarantee
> > >  that a cookie obtained before synchronize_srcu_expedited() polls
> > >  complete after it returns.
> > >
> > >  Disable preemption before taking either mutex. On a scan miss, queue
> > >  irq_work before unlocking because the fallback callback may need a
> > >  later GP.
> > >
> > >  Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > >
> > This generally looks good, but could you please take a look at Sashiko'=
s
> > feedback for this patch?
> >
> > https://sashiko.dev/#/patchset/20261201161815.1637481-1-kunwu.chan%40gm=
ail.com
> >

Hi Paul.

Sashiko asked:
> Does calling __srcu_gp_end() here still wake a kworker on the boot CPU on
> every fastpath grace period when ss_state is SRCU_SIZE_SMALL?

When the caller starts and completes a SMALL GP, __srcu_gp_end() tries
to queue callback work on the boot CPU even if the list is empty.
With 16 spaced calls from a non-boot CPU, I observed 16 worker wakeups
and 16 IPIs. In a separate case, I kept the boot worker busy so the
work stayed pending after the first enqueue. Only one of 32 attempts
queued the work, with no associated wakeups or IPIs.

For v2, I plan to trylock the boot CPU's sdp->lock after publishing
GP completion and skip queueing only if the callback count is zero
under that lock. The prototype made no queueing attempts in three
runs of 64 GPs each with no callbacks. In separate tests, callbacks
submitted on either side of the check targeted a later GP and ran
after it completed.

> >  Thanx, Paul
> >
> > >
> > > ---
> > >  kernel/rcu/srcutree.c | 113 ++++++++++++++++++++++++++++++++++++++++=
+-
> > >  1 file changed, 112 insertions(+), 1 deletion(-)
> > >
> > >  diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> > >  index 16b1a6b677e1..d7773825e814 100644
> > >  --- a/kernel/rcu/srcutree.c
> > >  +++ b/kernel/rcu/srcutree.c
> > >  @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(st=
ruct srcu_struct *ssp, int idx, u
> > >  return sum;
> > >  }
> > >
> > >  +/*
> > >  + * Check the inactive rank once under srcu_gp_mutex. Retirement lim=
its
> > >  + * late increments for the wrap bound in srcu_readers_active_idx_ch=
eck().
> > >  + * Reject SLOWGP even without PROVE_RCU.
> > >  + */
> > >  +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> > >  +{
> > >  + int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> > >  + unsigned long rdm;
> > >  + unsigned long unlocks;
> > >  +
> > >  + lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> > >  + unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> > >  + if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> > >  + return false;
> > >  + smp_mb(); /* A, pairs with the readers' B and C. */
> > >  + return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> > >  +}
> > >  +
> > >  /*
> > >  * Return true if the number of pre-existing readers is determined to
> > >  * be zero.
> > >  @@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struc=
t rcu_head *rhp,
> > >  EXPORT_SYMBOL_GPL(call_srcu);
> > >
> > >  /*
> > >  - * Helper function for synchronize_srcu() and synchronize_srcu_expe=
dited().
> > >  + * Try one reader-free GP without waiting for mutexes or readers.
> > >  + * Take both mutexes before GP start to exclude an older callback t=
ail.
> > >  + * Disable preemption across both mutexes to keep the GP moving.
> > >  */
> > >  +static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
> > >  +{
> > >  + unsigned long cookie, flags;
> > >  + int cpu;
> > >  + int ss_state;
> > >  + struct srcu_usage *sup =3D ssp->srcu_sup;
> > >  +
> > >  + if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER_RUN=
NING ||
> > >  + (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
> > >  + return false;
> > >  +
> > >  + /* Pending callbacks are a hint to use the worker. */
> > >  + for_each_possible_cpu(cpu)
> > >  + if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
> > >  + return false;
> > >  +
> > >  + /* Reader hint. Ordered scans follow GP start. */
> > >  + if (srcu_readers_active(ssp))
> > >  + return false;
> > >  + cookie =3D get_state_synchronize_srcu(ssp);
> > >  +
> > >  + preempt_disable();
> > >  + if (!mutex_trylock(&sup->srcu_gp_mutex))
> > >  + goto out_preempt;
> > >  + if (!mutex_trylock(&sup->srcu_cb_mutex))
> > >  + goto out_gp;
> > >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > >  + if (poll_state_synchronize_srcu(ssp, cookie)) {
> > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > >  + mutex_unlock(&sup->srcu_cb_mutex);
> > >  + mutex_unlock(&sup->srcu_gp_mutex);
> > >  + preempt_enable();
> > >  + return true;
> > >  + }
> > >  +
> > >  + ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See init_=
srcu_struct_nodes(). */
> > >  + /* Keep per-CPU sequence maintenance in the normal driver. */
> > >  + if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE_IDL=
E ||
> > >  + ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> > >  + !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> > >  + (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG)) {
> > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > >  + goto out_cb;
> > >  + }
> > >  +
> > >  + smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_f=
unnel_gp_start(). */
> > >  + WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> > >  + srcu_gp_start(ssp);
> > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > >  +
> > >  + /* Match the scan and flip order in srcu_advance_state(). */
> > >  + if (!srcu_readers_inactive_check(ssp))
> > >  + goto out_reschedule;
> > >  +
> > >  + srcu_flip(ssp);
> > >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > >  + rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> > >  + sup->srcu_n_exp_nodelay =3D 0;
> > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > >  +
> > >  + if (!srcu_readers_inactive_check(ssp))
> > >  + goto out_reschedule;
> > >  +
> > >  + /*
> > >  + * Contention can set ALLOC during a SMALL GP. Both states queue
> > >  + * callbacks on the boot CPU. Leave allocation to the worker.
> > >  + */
> > >  + __srcu_gp_end(ssp, false, ss_state);
> > >  + preempt_enable();
> > >  + return poll_state_synchronize_srcu(ssp, cookie);
> > >  +
> > >  +out_reschedule:
> > >  + /*
> > >  + * Hand off this GP before unlocking. The caller's callback
> > >  + * may need another GP.
> > >  + */
> > >  + irq_work_queue(&sup->irq_work);
> > >  +out_cb:
> > >  + mutex_unlock(&sup->srcu_cb_mutex);
> > >  +out_gp:
> > >  + mutex_unlock(&sup->srcu_gp_mutex);
> > >  +out_preempt:
> > >  + preempt_enable();
> > >  + return false;
> > >  +}
>
> If srcu_expedited_fastpath return false due to srcu_readers_inactive_chec=
k()
> return false, the synchronize_srcu() need wait for at least two SRCU GP.

Yes. By the time either scan fails, the caller has already started a
GP. The worker takes over that GP, and the fallback queues
wakeme_after_rcu and takes a fresh snapshot for it. The callback needs
at least the next GP, so the call spans at least two GP completions.

I plan to keep the fallback in v2 and document that cost. I tried
polling the original cookie once after dropping the locks and
re-enabling preemption. In both SCAN1 and SCAN2, this avoided the
fallback callback if the worker had already completed the original
GP. If it was still in progress, the fallback waited for the next GP.

Zqiang, do you see a simple way for the caller to wait for the
original cookie while that GP is still in progress?

Thanks,
Kunwu

>
> Thanks
> Zqiang
>
> > >  +
> > >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm=
)
> > >  {
> > >  struct rcu_synchronize rcu;
> > >  @@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_st=
ruct *ssp, bool do_norm)
> > >  }
> > >  might_sleep();
> > >  check_init_srcu_struct(ssp, false);
> > >  +
> > >  + if (!do_norm && srcu_expedited_fastpath(ssp))
> > >  + return;
> > >  +
> > >  init_completion(&rcu.completion);
> > >  init_rcu_head_on_stack(&rcu.head);
> > >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > >  --
> > >  2.43.0
> > >
> >
