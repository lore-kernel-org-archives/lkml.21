Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796248288;
	b=e3lLB4QXOHj9cvcHwuVvBxDh2A/TsvcO3TlANydo+EC1xWl88/CC7FdeC9WPUd4LwXDF
	 zJ3JuEpm76dFkreq6b9SBKZftYsRU0GrIm7N9HrVPDTB0Y4prMhwdGDXG1QV/Jtclzk8/
	 deliscP7578UdCyB3Zkc3DBeI3a6WGI4nYhSbsDcJKi9qEpQeAAb2Ls2PUiDu3XBhSRrM
	 XswyV9irjOBC2lFqwWu+buoAhGfOmiI15Zz5+386QxLYU3HlfkUqQaQ2xpdXtg9iIG4uu
	 FwitupPMxmR4TgzPGCXVJRDqU88q3Xbqp+TgMUmDH7hT3lBmcgpGoh/waQ2AP/u+DFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zkCzbpaOSd2Z26SK1gmP336ANIZOydY1d67PC+f8PMA=;
	b=H1OIkYJ6rgehDENK+D8SbO4WqbxWmFnxRsDS/7EPAIAV/DO9B4HzdJMQEvea9kD1Q455
	 8oCwKPeh83mbHXvBri6TeDGZSM2QWRi6ATp69yylQ8BDQK5m3/LOp7MB016P8rbbGOrS9
	 hzHiyFKwLlXp434/7YnJjf6ZGzPd1DR5VlgWFi9fzZns8JkwVwkVYKG5c58+udT5KQY3b
	 uPzJa8lZVEQSGqKZ1KyEEwVKEen6X9oFbV6PONvyvjjMEQRScu4MQjTbkvpZcE0rTKgqJ
	 Dr6zKxDqOWtfdy1Lmq8F8XpeH6p+X66eM27ozE/ZIFwTu9U8IE615rKOW2k3zYD6/Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GbaJNLoU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DA3606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DA3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GbaJNLoU
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso12164445f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796248286; cv=none;
        d=google.com; s=arc-20260327;
        b=DzVMKdrxLkXw4iKhJf0ap5K1eBSFpMPLg6xFocF8a5qnDINlTL5M/CNQH3Kz1NHitR
         jdYXx8D3qqgWgGfh0IB7p8bH91LRChxMiJ+T3UlSxV5CverOhp31FFMJzUhEuhCP80eO
         NZgho8SzPNCziBb8qpVfjygSKVn2THkYfLaiCVoGIrrZRcjgOj+X6UYd3a/zvh7FUWwL
         YUI2rexqdnXo8hQidA3GRmYrods3Erw5YPEpZjK6AXhlxiJxZXrCAtRtglFuub4qR+6U
         PvIa91YbUuHprQfLjoxT0/mvdm16YlJ5qVDf7g3EhfTeTEfwkkAfZXjeoTQtOaLDnmF5
         UEew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zkCzbpaOSd2Z26SK1gmP336ANIZOydY1d67PC+f8PMA=;
        fh=SeDfSWsDNLg5Aeonj80f2Psrv/StKMvkTfF/EO0lmNY=;
        b=atsYg7l5k5Rn7z5LQvmf1zcjfFIhA4eLrf/8fhUpwOdXNqBBW5ltXcoU9cpao5c1rO
         IImzn3yiZpHSGff4cbTy3RfKlI2Gc7w4YvshcY8HI/BP3tqtr1jKaSNw/StlIWbnJjt6
         ViqDNQxOhqBJcTREMcUCM2rD1YrqtEH2B3HUQebamE0nwOIRLfCOs77CFPzyZbY/RT+X
         8u6EnD+ohRJqcNm04iLj/20gnLsWdYFGCiny19LQubQrGYHkDAgUXX0td91XNTN0vY/W
         LUD3WqGYbRmi7sERxk/men0HHkYhscdyUAKoZv6zmZkgr8ZvKfvFmAwOWATLcQawhInP
         4VUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796248286; x=1796853086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zkCzbpaOSd2Z26SK1gmP336ANIZOydY1d67PC+f8PMA=;
        b=GbaJNLoUPvUQOubnySVLxtK6IJYMy6wxRz63Fxq/vcxks8gy0egQ8+htvs9z0EHo6R
         J6T1147fk9c3OFhxI1Gvs6yO/Q5KlhD9/quD7e4g/7Qw9jv81VdZ6tZ/AKEXVkaCubQp
         ZNkEmaKHQsQFMGr5QdqPrvHPuidcuXCF6pA+OZRnNlCaOHyPCXy9Nto4+tN3kD0+Z8ht
         icUTk9bEtJg1ts+eveX2Zb4bB5aVPiSFNqLsdmfs8rekcKtiNYDxQQDfLFZlKBKSIc/d
         EtxJ1J3drh4BNMcZlWsV3Yd10ZKkGaQtZ2Z55d3QKwwsH8ncOC6hIkdlAmjmXin4Rdvg
         JnVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248286; x=1796853086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zkCzbpaOSd2Z26SK1gmP336ANIZOydY1d67PC+f8PMA=;
        b=tw/tAZyJz+7sypeCQ2R27AJH/ZUOLWk6CaAdtU6DFNWmtw7GWBZRJAqaMOwKBv+2f2
         ctSTtQ1tTKgA9VF1uqSccVMDUoJTeKfXWPWc4RM5kzGoS9y5S0YbYm6HKsqu4nU1oC4h
         uHTo2QeK9meNPLd9K8hB8f2Zz8o6dybZtU5/h0iUhyTM1aFMTkIdZ6SKy1Wj2BiaZaIl
         0AwCw3VQnjK/YyV31FbV9NXCncZ2ZlQkPXdgltx5Upp31tdhwQAsGesqNkI8uRSGwc5s
         fQ7OsoR1nYYQaOtt7rSgrOpsKdhi/Hvi2QFQMRDRmpfQk1ve8m53caM81/nwbZ8W2pPB
         WnZQ==
X-Gm-Message-State: APuU4Z8PzYPI09a4OFRtESCgc9/VWvggFC/YTtqGa5kMBtKoX+y39g0c
	DQHL/ZQDX4FUEf9kB3aF+xKA6IZmcFApASqcZXQ7TX4zagaxcndc/kWCndEj21qkgXNhRuIWBk/
	guj0j2f8mXRLVyxR9D9iKVv3MRkpehOSPO9W0mJM3WaSsI5++EoYdZBDMyg==
X-Gm-Gg: AZFdTZfZHj3ikIC2pYpco+zPXj3nlB8Dy9w75FdVmxDKPPKaigrsz25OohObA2j28HT
	u6Pakxhjdn4C5yV5nPAf2cIQhSWRp7w8s+UHeJ05rspVv7+SPOGre9F/W859gfBp6TAHCS9xNbq
	OxBO+QwT2Ix1GNSeE/k0+Uh8NGoS5V3fkDpC4nutZEuE9UzS6PfDRzUyAiLF4yuH/nnlgl2qsbH
	A6d/w/yoYXITFWDd/6ghP1itkNxLYuA0URgI5Un8U7remWcR5qoQMloHU9cC3AyVLTEtw1IFt70
	0MLyH31NRQLrYOnIr8DNHBBrV3lFp/HBV1Ns07FFlE2Oj8UvvrDVciofiX3q/xlwEONZFgDROFi
	5dWeT+Qt+2Oyj3dotKpOk+NCBu8/UgOd4f+BtcsmV3XVIAobvPiUAH9O55B2ceB3S9o0otdt36C
	T4rZeWtHhIo77oRtWxvr0wNbZw39hkwdvmm2iemITRzGJgCJjcVlOhqFGibctlEWNz6xzUwoBhw
	mRYBq4S+npLsfTaRztJi34ISoUq5XUjt8ncR6Xc+wX1hYdF5Tk9/KN5eoUuaT4M6lfuVnvupFc=
X-Received: by 2002:a05:6000:4541:b0:48c:4658:602b with SMTP id
 ffacd0b85a97d-4abb400bbf3mr57556918f8f.10.1796248286056; Wed, 02 Dec 2026
 13:51:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-9-jstultz@google.com>
 <40553a43-a60a-45c0-bc36-68f6df72d33a@amd.com> <CANDhNCrWGoHwkhqv7nqD-i04mksJzJFscbV1uaKuh-3=tOd5kg@mail.gmail.com>
In-Reply-To: <CANDhNCrWGoHwkhqv7nqD-i04mksJzJFscbV1uaKuh-3=tOd5kg@mail.gmail.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 13:51:14 -0800
X-Gm-Features: Aa3M54rGxfRyZbnMYoIzIwG1WnxTlzMEI9fiIuWNeKV6vF7dmKfqHKZXd77BKyI
Message-ID: <CANDhNCpRW3YVa3r3ZiBO0wMZ+7ahkYsLNzMhLi-JSp8b34dW-w@mail.gmail.com>
Subject: Re: [PATCH v34 08/14] sched/proxy: Invoke migrate_task_rq() on proxy-migration
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Yu-Ting Tseng <yutingtseng@google.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Valentin Schneider <vschneid@redhat.com>, 
	Suleiman Souhlal <suleiman@google.com>, Andrea Righi <arighi@nvidia.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:13=E2=80=AFPM John Stultz <jstultz@google.com> wro=
te:
>
> On Tue, Dec 1, 2026 at 10:39=E2=80=AFPM K Prateek Nayak <kprateek.nayak@a=
md.com> wrote:
> >
> > Hello John,
> >
> > On 12/2/2026 9:22 AM, John Stultz wrote:
> > > diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> > > index 6a9fec7a26f67..863f4e3a2051f 100644
> > > --- a/kernel/sched/core.c
> > > +++ b/kernel/sched/core.c
> > > @@ -3444,6 +3444,16 @@ void relax_compatible_cpus_allowed_ptr(struct =
task_struct *p)
> > >
> > >  #ifdef CONFIG_SMP
> >
> > I think it is more cleaner to take set_task_cpu() out of CONFIG_SMP
> > block since UP will just do a redundant __set_task_cpu() ...
> >
> > >
> > > +static void __do_migrate_task_rq(struct task_struct *p, unsigned int=
 new_cpu)
> > > +{
> > > +     if (task_cpu(p) !=3D new_cpu) {
> > > +             if (p->sched_class->migrate_task_rq)
> > > +                     p->sched_class->migrate_task_rq(p, new_cpu);
> > > +             p->se.nr_migrations++;
> > > +             perf_event_task_migrate(p);
> > > +     }
> > > +}
> > > +
> > >  void set_task_cpu(struct task_struct *p, unsigned int new_cpu)
> > >  {
> > >       unsigned int state =3D READ_ONCE(p->__state);
> > > @@ -3493,15 +3503,11 @@ void set_task_cpu(struct task_struct *p, unsi=
gned int new_cpu)
> > >
> > >       trace_sched_migrate_task(p, new_cpu);
> > >
> > > -     if (task_cpu(p) !=3D new_cpu) {
> > > -             if (p->sched_class->migrate_task_rq)
> > > -                     p->sched_class->migrate_task_rq(p, new_cpu);
> > > -             p->se.nr_migrations++;
> > > -             perf_event_task_migrate(p);
> > > -     }
> > > -
> > > +     __do_migrate_task_rq(p, new_cpu);
> > >       __set_task_cpu(p, new_cpu);
> > >  }
> > > +#else /* CONFIG_SMP */
> > > +static inline void __do_migrate_task_rq(struct task_struct *p, unsig=
ned int new_cpu) {}
> > >  #endif /* CONFIG_SMP */
> > >
> > >  #ifdef CONFIG_NUMA_BALANCING
> > > @@ -6929,6 +6935,7 @@ static inline void proxy_set_task_cpu(struct ta=
sk_struct *p, int cpu)
> > >        * was previously runnable.
> > >        */
> > >       wake_cpu =3D p->wake_cpu;
> > > +     __do_migrate_task_rq(p, cpu);
> > >       __set_task_cpu(p, cpu);
> >
> > ... and just convert this to use set_task_cpu().
> >
> > We get the consistent sched_migrating traces to follow this task
> > and if I'm not mistaken, all the checks in set_task_cpu() should
> > be safe when called from all the proxy contexts after Andrea's
> > fixes the.
>
> Hrm. I guess my worry there was the trace event might not be wanted on
> proxy migrations, as existing tooling may not understand it,
> especially all the sleeping owner activations potentially bouncing
> things around.
>
> Otherwise, I guess it does look doable.  I'll take a stab at it.

So, unfortunately (unless I'm missing another one of Andrea's
patches), we still hit the
   WARN_ON_ONCE(state !=3D TASK_RUNNING && state !=3D TASK_WAKING && !p->on=
_rq);
warnings on sleeping owner activations when using the full set_task_cpu() v=
ia:
  try_to_wake_up() -> activate_blocked_waiters() ->
do_activate_blocked_waiter() -> proxy_set_task_cpu() -> set_task_cpu()

I guess we could loosen that warning up as well?  Any preferences?

thanks
-john
