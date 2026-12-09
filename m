Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819124;
	b=4Pbw1+xgOrvIoTASChao+fL2/dZR023g8Pka4bjKB6cHH7cBR21RH0/5Tte+piMT4/9u
	 BsCIzZYZiFS5RAWmhdr6/QKAshdd/K86NrUYoCtusmmR/zxSmSNJx41We08EIW7BXWg75
	 JAc+lAaR7zSN3ndljK2nhn423G6tdBB/lKcCnZsqvLMryaO8adOIlUTmhX5BHlOKRhz1o
	 HNPDeSPRa59GfV8cmmskS1Ls5/CysOjB+GOnaeIo/vXLFv1OR3nEmiGWYjFDjVS0uNqtB
	 R+3tZ4ZGqc59NEeUTRYpRRMBpTO9FwYAwiAViodwmHS2a22azufx7nqzaZz4a80dWGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y/xjHi8F8lPb2/HzDm/5IXppKpxrUonqTmmeM39Wpxk=;
	b=ScyXLkT9lypD+/CUDAb6xU6mjOFFrAemJr92nyE6Md4DxNu2VD+JH6/+7Npaia9xIosB
	 dZcCLVeJzw9hnfbxOqhey9m1RZoqR4JG3rLQfltlUz5RDC97B2F2IHlwmNOMHwLODRhlQ
	 Yi4qE/WrQSJL3JxkUZSiTcNF5zRMpBC6XI7boKnrgUui5fMFWC0vkEyjeui+8V1Vuqzur
	 k9RLGIuYuuTZBJbvaMJwosU57u7wcupBkfIxE6qfLsIgcNZW2+Cuw0iIA89p6b7WirwCW
	 Q9OhRqeBejsExk6LS1wnjlp7utb4HvCdLsEAwT3Cs3C39yhPJufgUm3hNHCuBlW/0Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPSK9Rv2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEE1606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EEE1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPSK9Rv2
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67db23d8892so855820d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:25:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819123; cv=none;
        d=google.com; s=arc-20260327;
        b=Lt7/yJqpy52xJehxgP+cvELCOFlWivT4ulWI6RKgqkh4HhP92x3kk25XEQkOYSxJo6
         xMuvj0zUEw9SiX3W/ksQdLRBJ96osCjznIDEI7qJsGWZeOhuOQ51+j7iogr+icleIcH2
         KHBVpxKzgZ8g4cEKuG4K8SCMrk8KWYh+yZCQ6rHlL3GBF2zKHX1hL8mY2xZx8SAlYMRp
         179YcNoHGwP2NMo7HzZa4VYjlLRNq+wnO+qHsW0Y+V1x8VSrOLAtw/FPsuZVfJoNFKiC
         mxSk81gXQt89f2Q5ZrBpD+M3MkCizX03L5SBYSzp47pAwy/5zegyJ/8bFoZlecMEfugC
         syvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y/xjHi8F8lPb2/HzDm/5IXppKpxrUonqTmmeM39Wpxk=;
        fh=6Wy7hKpxYAIM4Ya+HERr/EOIiIZY2UpHPY8Cpilzwzw=;
        b=IIufib1MPrfDDUjvVvvo/0dXAZi/P65vVSCBj9hZhEKxRsNG5pBQMdn/LMiBx0Jatp
         HJPKMC9cCzOq0GzoXqAWnjeGnevPJNi5KhVXDZPpBif2ab3SGj+wLMHH+Ri9uoXr0Ga0
         zTDKAcsiLvdlR9F28KpGsTz2WRzyH7Mn9C9OcOv0HMai6ppiiraPzqRjlRWLsXZmfaNw
         JL24naIhtgWFO+swyIle6CCbSJg+snziWF0MygScoDCeq/l6Ax2o8zZ0iOh/CBUwxHAR
         nuRy/B52/9QOrU3VMJtZF2Qqn3avB+2d9wq5Xn8D8kP2Gcqwh7MERQ4HJ/W/xQAe2miZ
         2xxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819123; x=1797423923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y/xjHi8F8lPb2/HzDm/5IXppKpxrUonqTmmeM39Wpxk=;
        b=EPSK9Rv2bt7tkaFobM+EKAAP5ksUCOKZNO8sdx+5BKVNOB5OxXJwAOo/FLJ4Vd7zmQ
         d8GPYr51vY0oiFyCYtG6P8Z4RtjWZFkjfsEUzFZO/+hgZTD6u3LtCLOeNpx/ezxSj6XF
         rqqYSRah8o/0IpcIMZLBFt1Du/YlhGjlDfcx/P+nuh+9Mf51gDjN7NuWmA7eBmKLd0m+
         ZV+67TKbG/lCx8MnrY/ESLHYcKt4jornSD/jNt5ActfZ9n8AQcFGBtzxe1CkjE23SCV/
         +BLZ8Fa0zeHVHIxmHhVP5wCVMPha0wI9mEjhzXF4RojDIJmBejvTtb/KCDXzhq1xr2MR
         k0Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819123; x=1797423923;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y/xjHi8F8lPb2/HzDm/5IXppKpxrUonqTmmeM39Wpxk=;
        b=Dopn+KKhLt9Jd5SKxPPKkbjG38/4Tr86C2Yz2LOrQyjDpzMpIaAeU7qGJasZWD6eBu
         uWjkMw8ZZyDZ+OKWHfm0focpyxktRK9KfCI5DvJHBv6hu6FW3044qlz929Fj4oQTQdCN
         yhcLw1MfJKdh6clPq20HwmTgn0BV8vuFzfzdmHXbxUimSH9KLUNPVrcXQgAMwgXU+73w
         lFFGXjqGl9+8ovPpcCAATT69vEqGu/K/E5XAI6C9CU9mq3yeXmwtBYaEVgj8JZjb0Ezh
         uEjRA4MDXx1aG46bBOrWNhkfXh94se0QK5UYG88COkwV1/Ka0H6+r562gSBxf5kaLvhj
         Tnsw==
X-Forwarded-Encrypted: i=1; AL+hErHIUqdwoim1zgi2/Ra1JEaKj2mfuvE46nLBedrkA7lN6WwCIBtMKFlPenDLrqR0Bl+ik5j3N+vhdctuWR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VlXhiaSq0N6JNYLuRK0Xw9Kd2A8A8gJ/WjGzA69UleHOsenxH
	9tEqhWAalFCuyVcpUkPWU90Pkjk4xIMVj8pliOWyFUgC/TAOa2SeMOX13aV4Rt7TPSgUxUKnsx8
	syYgiBILmY9J6+HLk9gO9J2X3OHmmcC8=
X-Gm-Gg: AZFdTZdmUkt+1f7kIAxe+RKXlnsnvWO/+d00/gIhk8GgONDU7yKO2V/V7iYrd3ZkZ8x
	QrtnP3jjmmO2GU84c+Jcnep1X9qC0BqT25PCN0KOlMwh06FWt8EzBteTihowWUJBiiofVetUOKv
	dykPj5524fTQ85bQvrC2l2v+nylKRJ1i1dJFLmyR6snoDfUz3mB2F07UB4OrSLRROdtNkOCAEh9
	WyU+1Y0oNU9+qmWW0r6Fsy6G9mcOzlZ2l1wbkfpLLPOZB/YSLhRm7UypXGCzlNfyp/o544ucexu
	Sduq9az3X7eprxCh3wyDIuEJLoCCAfw4bWQDt44rH7krPd3V6jOVewVl0MmaZVkgA0PLaCxRb8C
	sodDlL50YL1z/v4wIGRyo6W+TMws+A0tjx60BUWofR9EdgKpyQB1z7kW9B8ftoHxbagIxDFspSP
	BaDYN60jn/aPC9
X-Received: by 2002:a05:690e:12c5:b0:67e:cb3b:7d70 with SMTP id
 956f58d0204a3-6802d7603demr1248235d50.0.1796819123083; Wed, 09 Dec 2026
 04:25:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126072829.97792-1-laoar.shao@gmail.com> <20261126072829.97792-2-laoar.shao@gmail.com>
 <axgWb1np_g7Mj-kB@pathway.suse.cz>
In-Reply-To: <axgWb1np_g7Mj-kB@pathway.suse.cz>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Wed, 9 Dec 2026 20:24:47 +0800
X-Gm-Features: Aa3M54pRTDGmwuhvByPor49VB70IGuQWEEwWfgriaQUMIMs4JMJDptsQSB1N6tE
Message-ID: <CALOAHbB=cC6YFgzMmCP-+Gj+97J6mw=Hb_QGhfAG0BVNEDW-qQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] livepatch: Protect the per-CPU stack buffer in klp_check_stack()
To: Petr Mladek <pmladek@suse.com>
Cc: jpoimboe@kernel.org, mbenes@suse.cz, joe.lawrence@redhat.com, 
	song@kernel.org, live-patching@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sashiko-bot <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:38=E2=80=AFPM Petr Mladek <pmladek@suse.com> wrot=
e:
>
> On Thu 2026-11-26 15:28:28, Yafang Shao wrote:
> > klp_check_stack() stores the unwound stack into a per-CPU buffer and
> > requires preemption to be disabled. It currently relies on the caller f=
or
> > that. However, on PREEMPT_RT even read_lock(&tasklist_lock) is a sleepi=
ng
> > lock. Therefore, we must disable preempt explicitly in klp_check_stack(=
).
>
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
> > @@ -253,17 +253,27 @@ static int klp_check_stack_func(struct klp_func *=
func, unsigned long *entries,
> >   */
> >  static int klp_check_stack(struct task_struct *task, const char **oldn=
ame)
> >  {
> > -     unsigned long *entries =3D this_cpu_ptr(klp_stack_entries);
> > +     unsigned long *entries;
> >       struct klp_object *obj;
> >       struct klp_func *func;
> > -     int ret, nr_entries;
> > +     int nr_entries;
> > +     int ret =3D 0;
> >
> > -     /* Protect 'klp_stack_entries' */
> > -     lockdep_assert_preemption_disabled();
> > +     /*
> > +      * The unwound stack is stored in a per-CPU buffer, so preemption
> > +      * must be disabled.  Do not rely on the callers for that: on
> > +      * PREEMPT_RT even read_lock(&tasklist_lock) is a sleeping lock.
> > +      * When called via task_call_func(), this is nested inside its
> > +      * raw spinlock and is a no-op.
> > +      */
> > +     preempt_disable();
>
> First, I thought that the read_lock() might be safe even on RT
> because rt_read_lock() disables migration:
>
> void __sched rt_read_lock(rwlock_t *rwlock) __acquires(RCU)
> {
> [...]
>         migrate_disable();
> }
>
> But it is not really about the CPU migration. It is rather about a
> nested call:
>
> CPU0:
>
> klp_try_complete_transition()
>   klp_try_switch_task()
>     klp_check_and_switch_task()
>        klp_check_stack()
>          *entries =3D this_cpu_ptr(klp_stack_entries);
>          stack_trace_save_tsk_reliable(entries)
>
>    Interrupt
>
>         __schedule()
>           do_sched()
>             klp_sched_try_switch()
>               __klp_sched_try_switch()
>                 klp_check_and_switch_task()
>                  klp_check_stack()
>                    *entries =3D this_cpu_ptr(klp_stack_entries);
>                    stack_trace_save_tsk_reliable(entries)
>
> BANG: The nested stack_trace_save_tsk_reliable() is storing another
>       stack into the same klp_stack_entries array.
>
>       =3D> It will break it for the outer call.
>
> Result:
>
> Either we really have to disable preemption to prevent the nested
> call. Or we need to prevent the nesting another way.
>
> The easiest solution seems to be to disable the preemption.
> But I would use preempt_disable_nested() which was created exactly for
> this purpose. The advantage is that it is really a NOP on
> non-PREEMPT_RT kernel.
>
> Also we should make the reason clear, for example:
>
>         /*
>          * Make sure that the preemption is disabled even with
>          * PREEMPT_RT where read_lock(&tasklist_lock) is a sleeping lock.
>          * Otherwise, __schedule() might try to switch the current task
>          * in klp_sched_try_switch(). The nested klp_check_stack() would
>          * mess the klp_stack_entries[] array for the outer call.
>          */
>          preempt_disable_nested();
>
> But wait! Is it actually about read_lock(&tasklist_lock)?
>
> This would regress with the next patch which would try to check the
> tasks under rcu_read_lock(). We will rely there on task_call_func()
> which disables interrupts. But it is not used for the "current" task.
>
>
> So, I would keep lockdep_assert_preemption_disabled() as is here.
> Instead, I would disable the preemption in klp_try_switch_task()
> when "current" task is checked. Something like:
>
> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c
> @@ -323,10 +324,21 @@ static bool klp_try_switch_task(struct task_struct =
*task)
>          * functions.  If all goes well, switch the task to the target pa=
tch
>          * state.
>          */
> -       if (task =3D=3D current)
> +       if (task =3D=3D current) {
> +               /*
> +                * Make sure that the preemption is disabled even with
> +                * PREEMPT_RT where read_lock(&tasklist_lock) is a sleepi=
ng
> +                * lock. Otherwise, __schedule() might try to switch
> +                * the current task also in klp_sched_try_switch().
> +                * The nested klp_check_stack() would corrupt
> +                * the klp_stack_entries[] array for this outer call.
> +                */
> +               preempt_disable_nested();
>                 ret =3D klp_check_and_switch_task(current, &old_name);
> -       else
> +               preempt_enable_nested();
> +       } else {
>                 ret =3D task_call_func(task, klp_check_and_switch_task, &=
old_name);
> +       }
>
>         switch (ret) {
>         case 0:         /* success */
>
>
> The above variant is for this preliminary patch.
>
> The next patch would need to replace preempt_disable_nested() with
> preempt_disable() because it will be needed when called under
> rcu_read_lock() with PREEMPT_RCU even without PREEMPT_RT.
>
> Ufff. Does it make sense, please?

Yes, it makes perfect sense. Thank you for the deep dive.

It seems a fix tag should be added:

Fixes: e92606fa172f ("livepatch: Convert stack entries array to percpu")

The direct check of the current task was added by 383439d3d400
("livepatch: Skip task_call_func() for current task"), but the
preemption requirement comes from the per-CPU buffer, so I'd tag the
percpu conversion.

--=20
Regards
Yafang
