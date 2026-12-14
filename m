Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797215307;
	b=aJjlolY5C6YQlyFOANMyw2eotPdSH0ZiQ5PnRBIfSn5hC4ARRIdGlSWRCCdwwSpH7v6C
	 HZCHsritcWWXiWSXMmzTjSwzFFhrnhQmn3SI61+iYVdIPZprGp8bdFp84/dhfLhZJtLXg
	 L+y/YBRVg6RmQLJTx8+3Ab2qNwKHqf2j24HVQ8tPBGeZxAfALOBXlavUkhmCAqOxn1s2s
	 rfGfGRSfewKMqKw5dOOkfXqWA1uQfaBep3ko7r3tsF3x6vAoflek1Smgc1doTDnJMpH+2
	 BMohyp7qYRK+MF3Eh9T+n8I6OdeC1A//+vw1bJPVFS10nelIIshPsAs7Mqzx+dZG0hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ctHruieb783KQBPVy41/JJNm6tJdmB/54beegHz7yqw=;
	b=igbpPqYWMdC/CTOQi4C16bC8c+XQBwqNwqznw66j2fPPSKlR1TzU0lQkRqrPXO6mgp+H
	 +IxqTY0eHX5Ephxo8mgLaDLYK6+CoyGvdgGIPUySHR6M19QEfMM3ifluR5oStYkiYfopz
	 m8X5pBWDvvmuhw8RBNo6euIlRJdKrIOjyYNaw7V4ydjljTJerw9pfpeccgejDdVs9UeEo
	 mQYSPnsCKVYdefE/MtYsQiXW5o/sjGtJkhZY8Am0MVgYGXeV5Q4GoJRD9jGYTVTZ0cZMo
	 J4+k/5/l8voUwXIsHvA5f6j/vJOVoi7P1TPwwc3EtvlARLAX7rOVi2m2dUK/Eab9SQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/xz66Sg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFB3606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFB3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/xz66Sg
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc28257948so25934415e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:28:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215306; cv=none;
        d=google.com; s=arc-20260327;
        b=p+l7acZlDXZGsIbLS/4Hwme5WnNyL/LuxTUL/1nfrbr/QzE1wOJbbC66xfo03zpUAp
         1w7VZk/D7rRDG/cW/+OO1vh854mbN4q3KPDiUucc2BKvCyhTjPBeZ/fBetugs26Uqlb3
         Lr+J/tc4nmmeM4H2wJ/f+zqG24H+qT3oFTktdX8lpxfVnnnCKwEThp7Nlsm1yJw+NhAi
         Kbsyra0INZJK552dgFq5eNAPoHdOSUqgdtbvj+cPDv9R8iXxYxJPHwe85j429UD+Wlud
         a5dDE9gFGpTuBtBhEGFgecubot1Y9kiHYTgr3nysgFEBpWeEYnsR5/tpeNVTkAwqHA3H
         wClA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ctHruieb783KQBPVy41/JJNm6tJdmB/54beegHz7yqw=;
        fh=h/wV0AMdXf13Su9gjiL4YiWSuWhWRSuhG8K8JfZw6GE=;
        b=YBMr3hPsps0iuP+vAM3gt1l/kliw2B0pmZfgYCIKTNkBUPMixZMEuqEmncnm3GYavI
         LBmFz3cqg2EjxYQSRpdIkesu/Jwegs44/s2OH4rP/HbpBAUD9P8agssQpBqJmEEfcQFC
         deseYoMkx+tZy/3XoFpGXWGhDxuqqSKKWXyd2colMX0FvH5XybTfTBwwSGq6fSLj90TX
         bGCpl3Nsqhxda2hMR2mNcl0wk+DV45cs0zrJ4CP7QVZb81OjyKJiWAFtySFOmY9bNOM5
         G+twPiW4w1SUe36eRLFceVGaaEhS4guXVgYh0gaTpX3NBPs956Hgg6uoVeXUv8RsHV1z
         qC+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215306; x=1797820106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ctHruieb783KQBPVy41/JJNm6tJdmB/54beegHz7yqw=;
        b=J/xz66SgyCZ+mrKKCVS/wYGTIEdlfxMC/3W+JZrV9tAbOFP34a5GhykS4rU3eE0UOo
         UAnvt6LjdgMuizy7tebdbdV0K/HscdEJNhESQNWcwrQV1atb+lFgsl3mjHzMLF/LK6/Z
         HYYCnvbSb92bHhbb9GH7JZRUkJcn8q3OF9z6n6CvtSi9YmZccLBswZwxXIAQwCS+0Z+d
         kQM15EItO4bLSXXDt+SDg3po3x92MnvS9C8O6PqYeJGJDiLr8HIk5IITR+ZUhgLUACbK
         n6DiuAIlvYSOvi1LIPu8T7O2skpYXbFkfOHp6e++SrZVS+ePoZA210ZzDDCxR3dhVTdC
         6s8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215306; x=1797820106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ctHruieb783KQBPVy41/JJNm6tJdmB/54beegHz7yqw=;
        b=aOXDF+6P1xd6BUHH7O0mR4DSs38c6Fqh9JxauOiMofkIBSN2KXjhWYicgeGcxtn4q5
         oem1UJI3BMQHkAQ/rv7zeBy1qIJz4o0zX2VU/MlJG1dZTBIm9LBZXCpfYht6zKF45c1K
         /T59OOqn50ydqPwdPwt9VbSOJyl32azi82qlH9a1WpoLQUfVKalbSsOTsXRYozfGmVpK
         fdacHa4ncJcS8gbkwwKOz2xsyUJ/K59M4ut5qjJM8EtC3eyFJTi7JK0z33gNP5IVu0fx
         5TJ0Qk5KrMfxGpC3eQvxoJepPRUu0O+fj5updq02BknEItabwOWVo9IJWDNNfXd3O44H
         C9tA==
X-Forwarded-Encrypted: i=1; AL+hErFet8PeOObiS1v78yzYVYgO2HqkRnoZou5IEL+FS05lm4uOUVebIkzsJrPhE3H9gV04jMpV4sFn/04DXVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WbjOX0byxCBzdOMwFPrWZlvfW+BWSJfBt+X3jfb3KqptljLzs
	BUQBvzHHLiuS0a4VBokaRXPsdLayafzC7c0j0L6KlXEMYZubjYoYd2V+YtDizzYlIjwz2vR6d+A
	GItU4uXAJ1FdAHp7/pTAIkqNhbyi8XTY=
X-Gm-Gg: AZFdTZeYe9F/c3tiFu4qq0uteA7zGPC3aJOXGwszUJQANmph8sQe1M3rCpElIAi0Swq
	xWuIegmHezIQVQlmJrzup7IbnSAxP3c6Njy48pf9oHUNZVj+YVgo6jHGtVlUrm365F/kc2AS0zQ
	98b8qzbs+1mQCi2vwZwzc+jMPsTd/BIYPVwE4/jMlTD0V1FyD5yhEcqLA0JO4lPXwGp4iEOUyJp
	XnBIP/0Vyxh0GYQkK8oqqkcaaQ8upJpdK81TQRddNJ1IbO9XW+GlFE7PA2pwyVhLbvWEoTatcmj
	1lYtMs8wlOzf167RevJgbgJXYRj7PKUT0HpM2xqiWtcqCZAKP4McfJMd5//SIoamW/mRYVXsxug
	ftJ2TXRw43Mk9w6DUs/rEzUmCAL5hfosYR5POJdfcil45y235sonhTgC8LIBKA2Kv0xdP4gWefV
	WpsxXz8IKTENHYzLMorgQDIRH5kfsYO7SiYwfi/MdBVIkqYJjixNSQXzkA8iIAX70x3fl57gL/X
	BhocvOnA4sLyi4=
X-Received: by 2002:a05:600c:8b35:b0:4bd:83e3:2db4 with SMTP id
 5b1f17b1804b1-4bd83e3300fmr13383975e9.18.1797215305623; Sun, 13 Dec 2026
 18:28:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
 <20261211135630.1294602-4-kunwu.chan@gmail.com> <2faeb458ba11ed1e4434eb2d26bd946b3a81ce51@linux.dev>
In-Reply-To: <2faeb458ba11ed1e4434eb2d26bd946b3a81ce51@linux.dev>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Mon, 14 Dec 2026 10:28:14 +0800
X-Gm-Features: Aa3M54rspENgjgBHCibqOlHUjD_-ywKXeQGGoI9a3L_YYpwfi6WFxlybOxOo2UM
Message-ID: <CAN_Opa8iGu-LY+-u8HC-9ub0YKkCitR=ZTj0qfd-ZAL4UU6-Qw@mail.gmail.com>
Subject: Re: [PATCH v2 03/17] srcu: Try idle expedited GPs in the caller
To: Zqiang <qiang.zhang@linux.dev>, paulmck@kernel.org
Cc: dave@stgolabs.net, josh@joshtriplett.org, frederic@kernel.org, 
	neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, boqun@kernel.org, 
	urezki@gmail.com, rostedt@goodmis.org, mathieu.desnoyers@efficios.com, 
	jiangshanlai@gmail.com, linux-kernel@vger.kernel.org, rcu@vger.kernel.org, 
	dwmw2@infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 11:15=E2=80=AFAM Zqiang <qiang.zhang@linux.dev> wro=
te:
>
> >
> > Avoid the completion callback round trip for expedited GPs that can
> > finish in the caller. Disable preemption before trying either mutex.
> > If the cookie is already complete after taking the locks, return.
> > Otherwise start the GP, scan each retired rank once and use normal GP
> > completion. A cookie taken before synchronize_srcu_expedited() must
> > poll complete when the call returns.
> >
> > If either scan misses, the caller has already started a GP. Register
> > the caller's completion under srcu_gp_mutex before handing that GP to
> > the worker. Drop the domain's raw spinlock before queueing the work,
> > while both mutexes still serialize the handoff. This avoids the
> > irq_work relay, which can wait for a tick on systems without a
> > self-IPI. The worker takes the completion under srcu_gp_mutex and
> > signals it after GP-end processing. The caller checks its original
> > cookie without queueing a callback that needs a later GP.
> >
> > When the caller completes a SMALL GP, try to lock the boot CPU's
> > callback list. Skip queueing callback work only if the trylock
> > succeeds and the callback count is zero.
> >
> > Suggested-by: Paul E. McKenney <paulmck@kernel.org>
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > ---
> > Changes in v2
> >  - On a scan miss, queue the GP worker directly and wait for the
> >  original GP.
> >  - After a caller-completed SMALL GP, skip callback work only if
> >  the caller gets the boot CPU's callback lock and finds the list empty
> >
> >  include/linux/srcutree.h | 1 +
> >  kernel/rcu/srcutree.c | 156 +++++++++++++++++++++++++++++++++++++--
> >  2 files changed, 151 insertions(+), 6 deletions(-)
> >
> > diff --git a/include/linux/srcutree.h b/include/linux/srcutree.h
> > index 332d228da2700..cd2cdb79ffeee 100644
> > --- a/include/linux/srcutree.h
> > +++ b/include/linux/srcutree.h
> > @@ -81,6 +81,7 @@ struct srcu_usage {
> >  struct mutex srcu_cb_mutex; /* Serialize CB preparation. */
> >  raw_spinlock_t __private lock; /* Protect counters and size state. */
> >  struct mutex srcu_gp_mutex; /* Serialize GP work. */
> > + struct completion *srcu_gp_waiter; /* Handoff waiter, under GP mutex.=
 */
> >  atomic_t srcu_atomic_gp_flag; /* Serialize atomic GP work. */
> >  unsigned long srcu_gp_seq; /* Grace-period seq #. */
> >  unsigned long srcu_gp_seq_needed; /* Latest gp_seq needed. */
> > diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> > index 16b1a6b677e13..ba379545023df 100644
> > --- a/kernel/rcu/srcutree.c
> > +++ b/kernel/rcu/srcutree.c
> > @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struc=
t srcu_struct *ssp, int idx, u
> >  return sum;
> >  }
> >
> > +/*
> > + * Check the inactive rank once under srcu_gp_mutex. Retirement limits
> > + * late increments for the wrap bound in srcu_readers_active_idx_check=
().
> > + * Reject SLOWGP even without PROVE_RCU.
> > + */
> > +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> > +{
> > + int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> > + unsigned long rdm;
> > + unsigned long unlocks;
> > +
> > + lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> > + unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> > + if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> > + return false;
> > + smp_mb(); /* A, pairs with the readers' B and C. */
> > + return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> > +}
> > +
> >  /*
> >  * Return true if the number of pre-existing readers is determined to
> >  * be zero.
> > @@ -992,6 +1011,7 @@ static void srcu_schedule_cbs_snp(struct srcu_stru=
ct *ssp, struct srcu_node *snp
> >  static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int=
 ss_state)
> >  {
> >  unsigned long cbdelay =3D 1;
> > + bool caller_small =3D ss_state =3D=3D SRCU_SIZE_SMALL;
> >  bool cbs;
> >  bool last_lvl;
> >  int cpu;
> > @@ -1030,8 +1050,15 @@ static void __srcu_gp_end(struct srcu_struct *ss=
p, bool is_atomic, int ss_state)
> >  if (ss_state < 0)
> >  ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* Size-state pu=
blication. */
> >  if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
> > - srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
> > - cbdelay);
> > + sdp =3D per_cpu_ptr(ssp->sda, get_boot_cpu_id());
> > + cbs =3D true;
> > + /* Order the empty check after GP completion and against enqueue. */
> > + if (caller_small && raw_spin_trylock_irqsave_rcu_node(sdp, flags)) {
> > + cbs =3D rcu_segcblist_n_cbs(&sdp->srcu_cblist) !=3D 0;
> > + raw_spin_unlock_irqrestore_rcu_node(sdp, flags);
> > + }
> > + if (cbs)
> > + srcu_schedule_cbs_sdp(sdp, cbdelay);
> >  } else if (!is_atomic) {
> >  idx =3D rcu_seq_ctr(gpseq) % ARRAY_SIZE(snp->srcu_have_cbs);
> >  srcu_for_each_node_breadth_first(ssp, snp) {
> > @@ -1098,10 +1125,21 @@ static void __srcu_gp_end(struct srcu_struct *s=
sp, bool is_atomic, int ss_state)
> >
> >  static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
> >  {
> > - /* Prevent more than one additional grace period. */
> > - if (!is_atomic)
> > - mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
> > + struct completion *waiter =3D NULL;
> > + struct srcu_usage *sup =3D ssp->srcu_sup;
> > +
> > + if (!is_atomic) {
> > + lockdep_assert_held(&sup->srcu_gp_mutex);
> > + /* Prevent more than one additional grace period. */
> > + mutex_lock(&sup->srcu_cb_mutex);
> > + /* Detach the waiter before dropping srcu_gp_mutex. */
> > + waiter =3D sup->srcu_gp_waiter;
> > + if (waiter)
> > + sup->srcu_gp_waiter =3D NULL;
> > + }
> >  __srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
> > + if (waiter)
> > + complete(waiter);
> >  }
> >
> >  /*
> > @@ -1693,8 +1731,110 @@ void call_srcu(struct srcu_struct *ssp, struct =
rcu_head *rhp,
> >  EXPORT_SYMBOL_GPL(call_srcu);
> >
> >  /*
> > - * Helper function for synchronize_srcu() and synchronize_srcu_expedit=
ed().
> > + * Try to complete a reader-free GP in the caller. On a scan miss,
> > + * hand the started GP to the worker and wait for its completion.
> > + * Take both mutexes before GP start to exclude an older callback tail=
.
> > + * Disable preemption across both mutexes to keep the GP moving.
> >  */
> > +static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct co=
mpletion *completion)
> > +{
> > + unsigned long cookie, delay, flags;
> > + int cpu;
> > + int ss_state;
> > + struct srcu_usage *sup =3D ssp->srcu_sup;
> > +
> > + if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER_RUNNIN=
G ||
> > + (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
> > + return false;
> > +
> > + /* Pending callbacks are a hint to use the worker. */
> > + for_each_possible_cpu(cpu)
> > + if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
> > + return false;
> > +
> > + /* Reader hint. Ordered scans follow GP start. */
> > + if (srcu_readers_active(ssp))
> > + return false;
> > + cookie =3D get_state_synchronize_srcu(ssp);
> > +
> > + preempt_disable();
> > + if (!mutex_trylock(&sup->srcu_gp_mutex))
> > + goto out_preempt;
> > + if (!mutex_trylock(&sup->srcu_cb_mutex))
> > + goto out_gp;
> > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > + if (poll_state_synchronize_srcu(ssp, cookie)) {
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > + mutex_unlock(&sup->srcu_cb_mutex);
> > + mutex_unlock(&sup->srcu_gp_mutex);
> > + preempt_enable();
> > + return true;
> > + }
> > +
> > + ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See init_src=
u_struct_nodes(). */
> > + /* Keep per-CPU sequence maintenance in the normal driver. */
> > + if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE_IDLE |=
|
> > + ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> > + !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> > + (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG)) {
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > + goto out_cb;
> > + }
> > +
> > + smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_funn=
el_gp_start(). */
> > + WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> > + srcu_gp_start(ssp);
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > + /* Match the scan and flip order in srcu_advance_state(). */
> > + if (!srcu_readers_inactive_check(ssp))
> > + goto out_reschedule;
> > +
> > + srcu_flip(ssp);
> > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > + rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> > + sup->srcu_n_exp_nodelay =3D 0;
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > + if (!srcu_readers_inactive_check(ssp))
> > + goto out_reschedule;
> > +
> > + /*
> > + * Contention can set ALLOC during a SMALL GP. Both states queue
> > + * callbacks on the boot CPU. Leave allocation to the worker.
> > + */
> > + __srcu_gp_end(ssp, false, ss_state);
> > + preempt_enable();
> > + return poll_state_synchronize_srcu(ssp, cookie);
> > +
> > +out_reschedule:
> > + /* Only the caller that started this GP can register here. */
> > + init_completion(completion);
> > + sup->srcu_gp_waiter =3D completion;
> > + /*
> > + * Queue the work after dropping the domain's raw spinlock. Both
> > + * mutexes still protect the handoff. This avoids the irq_work
> > + * relay, which can wait for a tick on systems without a self-IPI.
> > + */
> > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > + delay =3D srcu_get_delay(ssp);
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > + queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
> > + mutex_unlock(&sup->srcu_cb_mutex);
> > + mutex_unlock(&sup->srcu_gp_mutex);
> > + preempt_enable();
> > + wait_for_completion(completion);
> > + return poll_state_synchronize_srcu(ssp, cookie);
> > +
> > +out_cb:
> > + mutex_unlock(&sup->srcu_cb_mutex);
> > +out_gp:
> > + mutex_unlock(&sup->srcu_gp_mutex);
> > +out_preempt:
> > + preempt_enable();
> > + return false;
>
> Do we also use 'return poll_state_synchronize_srcu(ssp, cookie)' instead =
of 'return false' here ?
>

Thanks Zqiang.

Paul, could you please fold this into 03/17 on your dev branch
and add Zqiang's Suggested-by tag? I can send a fixup if that's
easier.

Suggested-by: Zqiang <qiang.zhang@linux.dev>

 out_preempt:
        preempt_enable();
-       return false;
+       return poll_state_synchronize_srcu(ssp, cookie);
 }


Thanks,
Kunwu

> Thanks
> Zqiang
>
>
> > +}
> > +
> >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> >  {
> >  struct rcu_synchronize rcu;
> > @@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_struc=
t *ssp, bool do_norm)
> >  }
> >  might_sleep();
> >  check_init_srcu_struct(ssp, false);
> > +
> > + if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
> > + return;
> > +
> >  init_completion(&rcu.completion);
> >  init_rcu_head_on_stack(&rcu.head);
> >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > --
> > 2.43.0
> >
