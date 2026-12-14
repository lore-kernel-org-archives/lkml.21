Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272800;
	b=sZFfL+8ckvicgrWdzFGiZxu4n4TslgT49bwfYITTM91MM8VWQyf5Wm0AV8geeOMOs1So
	 zmMEuwxjCNVd3fPYcyt0hzHTUrz9x4mPLY+A46TvoK1gVmnau7CdMG4SeJl8k8Mca9j8i
	 h1Cfbe34iAEafph5A4hOCZnewPUXV9PAdsKVxZ+NO+r9iP0ZTOC3g7QbutjBqfGI94UHw
	 2NJZpeTEPC4ocETE2TxDm6D7qLoQYRCAWTRZGBqa8ac8k0pW6U9EUhTiNyZfqYGGBHFC/
	 xUNdMB4vROjksgdzxFdFOnEzNCDDcaoH/kl2YBKh6vuTp4l8T8n+H3w39VxkIyYG7RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YlRluCxKc/OfUCCZ2nVHUguZW9B1rAeHIRFgokXm2+4=;
	b=x1lZSXVnjqW07FxW3+voprNonzVKoZdO+V5PMTz5jjhaPbDgJmmMUWbYYVwohb1RqCvA
	 JXmTuzwVlfK4GqXvy3CAcQHHkPljlpbY5Otcg1vwg8pr/ZgzCLOArKJrGpX0Hg4dGZz0E
	 OOazsW+bAwFQlfM9HqtNuOZ3RTZf4Y6CBsuL0rUp7ixrYzrB+c1K0K5qOx6vxLyhqUIXa
	 6Aq9eSsSeSkLvOP2UxWeYr5gYIYQUrg5eZ+bu/L8I0a4QVtytw1ePJKePdbvTITPCsRAp
	 NxTFrVDtI32Y2CQcgFIdMHpiPDrTAU3bWkObnn8XgcEwfkKrNobfdjwcvaK6ghfuKBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P5OGKTjp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C8B606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C8B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P5OGKTjp
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so44799505e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:26:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272798; cv=none;
        d=google.com; s=arc-20260327;
        b=R+g4Tm8KjFXrRh6Q7y8XggvvtdPSY6IKRtXTJ/724dlihPBeFxuMUtR1srztdXprb9
         RN0cMT2TIryKQLtflWF0LjfBS8dQGNNAWg8dGxQ07Mf6Jt4A40janvPQdF6XosTUljG8
         KO1QMDtaByVX2CXDBBMfW89D95a0tSrVL5YFC2FX5LtKUDJ8U8c9z3Oze7hY0Oj4Qw2B
         YxCsroX46utLJQ86WJRoeKKl7oTidcHoIaNaq0MgAJT6zkXD3AAjpPIbQpAbc71FBCBc
         G2+/j75JRzJHwgZ6iXyuQTHgCec1sFDoU3y5ex5zEBZYbM5vBzy2fWpUm0CO2QjpspZq
         HgGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YlRluCxKc/OfUCCZ2nVHUguZW9B1rAeHIRFgokXm2+4=;
        fh=LJawK4vhjuiOGvnb70tZQ9ieEbhI2ZDc5JtQV+CmGaQ=;
        b=HFOIEgAK8RtQ1m7cBYLV2rgB+pTeO+8oYR/qA2jYOekfBTYDG1wGRNSYivH23GlkvU
         5Fp9Msq9a4uqD3UVqUudR/Igt4auupUZ5wM1BB6CYfcUqtrhBEb5Jqkh9PtDFPhU2vZP
         OWPQ8V31rr9hhuqhzdTiepFs53ls5IU7dn+gX6h2wjEX5+5p1uTD0GsoqFyW0SYxCR8f
         VOY+bowe/HquWcfpY1sludJIJYJKPzos/QZBcQBzlL1kVixQwWcC7G5OFkjUhMuJdhDN
         uaTu4We9IDp7sTp+qdQ/Lef5pL17oS65TEvpL6j8yc/Cen73vHuyduSe2IVuuI2bbQzT
         wu2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272798; x=1797877598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YlRluCxKc/OfUCCZ2nVHUguZW9B1rAeHIRFgokXm2+4=;
        b=P5OGKTjpt28S1t+3uPv69kB9QdC52Eoh8nCwhTzrAtZvVz2/9Qyu3ypA+o+8xTvZXm
         RcQNihGn1I2HdNoCYHn6xf5xzab+K/Ej6ahvHiIbI6k1OpJ3MLrLNWqEEVEl1YpLRE2U
         jClxvbKPS+1mbAkkwVepePkmrRznS1j1L2065gGP7go1iP33+FSeWd4kcykjxW5+vZfL
         IMLa8ROeiDOFvWCLza9QMdHoKS1/bTGlSHnvs4iY8zW/cEDC4s/0+EYDczH0sztgWAlj
         2E1q946biDAbd1eA7UL0Os9PmYSVgQ6wDBPKt7j7DzEWvuOwKaJbJwombdFKP7/X4hJc
         ggvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272798; x=1797877598;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlRluCxKc/OfUCCZ2nVHUguZW9B1rAeHIRFgokXm2+4=;
        b=K0og/qxrvx9uYuz6e5AFziOocxt5cnZRCCDd+2ny5bGq4cL4+jtYPq72r3XMy2iBe0
         SzzFW5RqLZ1jD6p+DcHL/LtT5YWhXZgl6dEEoCZQo/huqGI/rJd8fAGxJwhPA4Wo84Rg
         vATbxQ1It9HiWgErYJm9Beb8Bxfpkhh87t5z3RuPJdchCZtnaPKJ0YsFW9863RoE3S/f
         kizEB3nkqmpLTf5VTy3EsdP0WBQPws6K8Ga07/WEZ7yJ8z4Bqfw79O4W+znH2+laP0DH
         /DACA9YteSOE9aJaImWWZIdX5o1FMxCpmP0y894n/HV68eg9EPJ4PT24M9qmUeM4ZBtt
         /hkQ==
X-Forwarded-Encrypted: i=1; AL+hErHjXJ9OFo9chcdPjzRGbr4RbIbZ/qkPyDpgk3OprYzKCCQPhUTRAVIN+FVaWnutrAM/X/AYsBD2bk7T34c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RNHCpVrUohCM24GfvhBN5VJerAcvrNvkm4zwLVyGWZWDrdR1z
	Nan8faqyXEWaWcyiGe8MRBlkY6vL2HJfAP+Ha5zyBddeKQ3xT787JFYwrb9NQFVaPt30zlZ33Cg
	NPdfh3BaCaIPQQl0N6m/ZD4qLSm0/tLTcMY8PrWk=
X-Gm-Gg: AZFdTZc32KCVdyRBabK76vya9tn1m1VQR/nthn+mnvQyUu6LlnSwLMXXFleop9Bit19
	qhFNwTiBAW6ZfqBEmxN91jNiDtCtgXjqrw8N81rlWm0cuJREO1z3b5wnUh/SKDq52lAzrFi/Za/
	ZZBBI4/kq9dziDh4MduDqcY9OAquxwsbOqi/qVpdvi1Eln14lNVdnFN8N/JvSEEKfguFHvUOm2E
	fCLVBmaQc35Od2SzufMuyKNV8enAw1uty/ACGAX17gvhcGd1e9+Fk/CxZnAvGqxvzxwGopNcDR2
	V3VOfJRYWMm3laliZISl4Yiv6h3RJfX4Umdf47fM7kqOsXklXBnwyg7LoibsmI4tTk9keR1qbWi
	vmGdcvTAZBD1DX4BnRTlIkupwFwtifqerqqFTh+10VjaVrp4Lt6S61t5W1vkFZf+FofSCD7hGnY
	90Hkcy+ao2eNhYg3MWKUFf0+1z8NQBG0uZ/wuhQ+tc40jt4+14oZAS8IosboXiRuUg7AO9aAUgW
	u77oUPbH/TUT/dmisTvJCUp3Dnx3vYjAqgLv6D42WdRl/OhdeFQaupzGI53mNwHrs/g+gsyeick
	uqPZDUHTcnMnRg9a6hth
X-Received: by 2002:a05:600c:3ba7:b0:4bc:307f:e98e with SMTP id
 5b1f17b1804b1-4bc3687864cmr120634075e9.10.1797272797448; Mon, 14 Dec 2026
 10:26:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-15-jstultz@google.com>
 <20261211163400.GF2668804@noisy.programming.kicks-ass.net>
 <CANDhNCrcruBpooqLgvdQgisZzcqy-+QSEWBQtJv1=fu75a4Q_g@mail.gmail.com> <525e8e49-f74d-42db-ad43-96fd13c146bf@amd.com>
In-Reply-To: <525e8e49-f74d-42db-ad43-96fd13c146bf@amd.com>
From: John Stultz <jstultz@google.com>
Date: Mon, 14 Dec 2026 10:26:24 -0800
X-Gm-Features: Aa3M54rMeyUsXeIRzsK0IJOM_TR5Ul7lat-9hO8nLb_nUWl4iWXSBLBMth0liPo
Message-ID: <CANDhNCrZnA93dMCxNb0auqaH=HpO9UUzXjEYgNQWLjD=qZ0Afw@mail.gmail.com>
Subject: Re: [PATCH v34 14/14] sched/proxy: Add deactivated (sleeping) owner
 handling to find_proxy_task()
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Peter Zijlstra <peterz@infradead.org>, LKML <linux-kernel@vger.kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Valentin Schneider <valentin.schneider@arm.com>, 
	"Connor O'Brien" <connoro@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Thomas Gleixner <tglx@linutronix.de>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Valentin Schneider <vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, 
	Andrea Righi <arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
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

On Mon, Dec 14, 2026 at 12:03=E2=80=AFAM K Prateek Nayak <kprateek.nayak@am=
d.com> wrote:
>
> Hello John, Peter,
>
> On 12/12/2026 3:50 AM, John Stultz wrote:
> >> Anyway, per the previous complaint, I tried moving it to where the
> >> actual task activation lives, that puts it under rq->lock. That has th=
e
> >> obvious advantage that the real task and all its waiters get enqueued =
in
> >> the same rq->lock section, so no intermediate state is available to
> >> 'confuse' things.
> >>
> >> The immediate down-side is that well, its under rq->lock and you canno=
t
> >> use pi->lock to close ttwu() races. So I had a wee ponder there.
> >>
> >> Previously I think you had blocked_lock in ttwu(), which is tempting. =
I
> >> settled on something lockless, which I also don't like, but it might b=
e
> >> the least worst of everything I could come up with.
> >>
> >> Anyway, I poked at it for 2 days, it boots, it doesn't insta crash, bu=
t
> >> I also didn't do very much with it, so it might be horribly broken.
> >
> >
> > Oof! So I do deeply appreciate you spending so much time reworking
> > this! I feel a bit badly as I hadn't intended it to take so much of
> > your time.
> >
> > Unfortunately it does crash for me on boot.  :(
> >
> > The first thing that seems to go awry is hitting the WARN_ON in
> > ttwu_do_wakeup() because p->blocked_head isn't empty and after some
> > more warnings we eventually hit a crash. I'm digging into that now.
>
> That warning might be from:
>
>   ttwu_runnable()
>     ttwu_do_wakeup()
>
> I don't see anything that does activate_blocked_waiters() for the
> delayed task.
>
> I have once crashed from BUG_ON(p->sleeping_owner !=3D owner) in
> __proxy_remove_from_sleeping_owner() before applying the suggestion
> from Peter on the thread which is included below (first hunk) - I hope
> I have interpreted his words correctly. With that I don't see any
> crashes / hangs.
>
> I do see !list_empty() in ttwu_runnable() -> ttwu_do_wakeup() without
> the below changes in proxy_needs_return() (which also required some
> changes in proxy_enqueue_on_owner). I don't see a hang here as the
> wakeup from unlock eventually wakes up the queued task.
>
> I can boot to prompt and runs sched-messaging fine in my case with
> the below changes:
>
>   (Lightly tested; On top of queue:sched/proxy)
>
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 5fe234586f62..70274e2a3d6e 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -4011,6 +4011,13 @@ static void activate_blocked_waiters(struct rq *rq=
, struct task_struct *owner, i
>                                 raw_spin_unlock(&owner->blocked_lock);
>                         owner =3D p->sleeping_owner;
>                         raw_spin_lock(&owner->blocked_lock);
> +                       /*
> +                        * Something changed! Skip sub-chain. We've been =
dequeued
> +                        * from this owner on the ttwu path and that will=
 handle
> +                        * activating blocked donors queued on p.
> +                        */
> +                       if (owner !=3D p->sleeping_owner)
> +                               continue;
>                 }
>
>                 list_splice_tail_init(&p->blocked_head, &stack);
> @@ -4039,7 +4046,7 @@ static inline struct task_struct *proxy_resched_idl=
e(struct rq *rq);
>   */
>  static inline bool proxy_needs_return(struct rq *rq, struct task_struct =
*p)
>  {
> -       bool dequeued;
> +       bool dequeued, wakeup_local =3D false;
>
>         /*
>          * If we're waking a blocked task and we are
> @@ -4067,16 +4074,28 @@ static inline bool proxy_needs_return(struct rq *=
rq, struct task_struct *p)
>          * wake-up path too.
>          */
>         if (task_cpu(p) =3D=3D p->wake_cpu && !rt_or_dl_task(p) &&
> -           cpumask_test_cpu(task_cpu(p), p->cpus_ptr))
> -               return false;
> +           cpumask_test_cpu(task_cpu(p), p->cpus_ptr)) {
> +               /*
> +                * At this point, p->on_rq =3D 1 and p->se.sched_delayed =
=3D 0
> +                * and no other task can queue on us. Order clear_delayed=
()
> +                * against the list_empty() check below.
> +                */
> +               smp_mb();
> +               if (list_empty(&p->blocked_head))
> +                       return false;
> +
> +               wakeup_local =3D true;
> +       }
>
>         scoped_guard(raw_spinlock, &p->blocked_lock) {
>                 /* Task is waking up; clear any blocked_on relationship *=
/
>                 __clear_task_blocked_on(p, NULL);
>
>                 /* If already current, don't need to return migrate */
> -               if (task_current(rq, p))
> +               if (task_current(rq, p) || wakeup_local) {
> +                       activate_blocked_waiters(rq, p, 0);
>                         return false;
> +               }
>         }
>         dequeued =3D dequeue_block_task(rq, p, TASK_WAKING, 0);
>
> @@ -7350,6 +7369,18 @@ static void proxy_enqueue_on_owner(struct rq *rq, =
struct task_struct *owner,
>          */
>         list_add(&p->blocked_node, &owner->blocked_head);
>         proxy_resched_idle(rq);
> +
> +       /*
> +        * Order against proxy_needs_return() checking list_empty()
> +        * after clearing p->se.sched_delayed in ttwu_runnable().
> +        */
> +       smp_mb();
> +       if (READ_ONCE(owner->on_rq) && !READ_ONCE(owner->se.sched_delayed=
)) {
> +               WRITE_ONCE(p->sleeping_owner, NULL);
> +               list_del_init(&p->blocked_node);
> +               return;
> +       }
> +
>         /*
>          * Explicitly pass DEQUEUE_SPECIAL to avoid tasks being
>          * set sched_delayed and being unintentionally left on
> ---
>
> If you don't need the smp_mb() + lock-less list_empty() check, you'll
> need to push the early return in proxy_needs_return() into the
> p->blocked_lock region. I'll let Peter comment if he like one vs the
> other given he suggested not taking any locks on the fast-path.
>
> P.S. Your mileage may vary :-)

Unfortunately it falls over for me, though differently. I start seeing
list corruption warnings and shortly after a null pointer crash:

[    3.763779] ------------[ cut here ]------------
[    3.763781] list_add corruption. next->prev should be prev
(ffff88810cf4d250), but was ffff888108bf5260. (next=3Dffff88810815af20).
[    3.763783] WARNING: lib/list_debug.c:29 at
__list_add_valid_or_report+0x7f/0xf0, CPU#59: kworker/u264:0/412
[    3.764613] CPU: 59 UID: 0 PID: 412 Comm: kworker/u264:0 Not
tainted 7.4.0-rc6-00363-g1844e3b8575f #92 PREEMPT(full)
[    3.764613] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996),
BIOS 1.17.0-debian-1.17.0-1 04/01/2014
[    3.764613] Workqueue: test-ww_mutex stress_inorder_work
[    3.764613] RIP: 0010:__list_add_valid_or_report+0x8f/0xf0
[    3.764613] Code: eb e7 48 89 d7 48 89 74 24 08 48 89 14 24 e8 38
d6 b8 ff 48 8d 3d a1 76 0a 02 48 8b 04 24 48 8b 74 24 08 48 8b 50 08
48 89 8
[    3.764613] RSP: 0000:ffffc90000fe3b48 EFLAGS: 00010002
[    3.764613] RAX: ffff88810815af20 RBX: ffff888108130b90 RCX: ffff8881081=
5af20
[    3.764613] RDX: ffff888108bf5260 RSI: ffff88810cf4d250 RDI: ffffffff83b=
84a90
[    3.764613] RBP: ffff888108130000 R08: 0000000000000008 R09: 00000000bd0=
38952
[    3.764613] R10: 000000000000003b R11: ffff888101fb0d98 R12: ffff8881060=
66300
[    3.764613] R13: ffff888108130be0 R14: ffff8881b9ceec40 R15: ffff88810cf=
4c680
[    3.764613] FS:  0000000000000000(0000) GS:ffff8882356b3000(0000)
knlGS:0000000000000000
[    3.764613] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[    3.764613] CR2: 0000000000000000 CR3: 000000000384c001 CR4: 00000000003=
70ef0
[    3.764613] Call Trace:
[    3.764613]  <TASK>
[    3.764613]  __schedule+0x1821/0x2610
[    3.764613]  ? find_held_lock+0x2b/0x80
[    3.764613]  ? lock_release+0x191/0x310
[    3.764613]  schedule+0x3d/0x100
[    3.764613]  schedule_preempt_disabled+0x18/0x30
[    3.764613]  __ww_mutex_lock.constprop.0+0xaea/0x19e0
[    3.764613]  ? show_state_filter+0x1b0/0x230
[    3.764613]  ? stress_inorder_work+0x19c/0x440
[    3.764613]  ? ww_mutex_lock+0x37/0xa0
[    3.764613]  ww_mutex_lock+0x37/0xa0
[    3.764613]  stress_inorder_work+0x19c/0x440
[    3.764613]  process_one_work+0x28e/0x6f0
[    3.764613]  worker_thread+0x1a4/0x360
[    3.764613]  ? __pfx_worker_thread+0x10/0x10
[    3.764613]  kthread+0x103/0x130
[    3.764613]  ? __pfx_kthread+0x10/0x10
[    3.764613]  ret_from_fork+0x27c/0x340
[    3.764613]  ? __pfx_kthread+0x10/0x10
[    3.764613]  ret_from_fork_asm+0x1a/0x30
[    3.764613]  </TASK>
[    3.764613] irq event stamp: 700
[    3.764613] hardirqs last  enabled at (699): [<ffffffff8275cb10>]
_raw_spin_unlock_irqrestore+0x50/0x60
[    3.764613] hardirqs last disabled at (700): [<ffffffff8274eb60>]
__schedule+0xf10/0x2610
[    3.764613] softirqs last  enabled at (0): [<ffffffff8131e50c>]
copy_process+0x125c/0x2fd0
[    3.764613] softirqs last disabled at (0): [<0000000000000000>] 0x0
[    3.764613] ---[ end trace 0000000000000000 ]---

Where,
__schedule+0x1821/0x2610:
__list_add at include/linux/list.h:169 (discriminator 1)
(inlined by) list_add at include/linux/list.h:192 (discriminator 1)
(inlined by) proxy_enqueue_on_owner at kernel/sched/core.c:7370
(discriminator 1)
(inlined by) find_proxy_task at kernel/sched/core.c:7502 (discriminator 1)
(inlined by) __schedule at kernel/sched/core.c:7745 (discriminator 1)
