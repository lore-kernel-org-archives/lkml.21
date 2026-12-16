Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797385471;
	b=mUVNITOEdSZFIpaVWkCdUbcRP9D5ejU+Z/EepfxYSHs+t88yko34hxAK7f5FOe7vA3ef
	 gg9sQXzmiIp28T+7886ME+H9rcdLoKfMmiEW9b6EwyY3NYuilmEv9yUrhCeg/rUhVHeZj
	 wsBREvjLnhO9G+vxbkffufZ78UcwiMzAeZqHtJ14BtnTmZHiiImrcMnHGb15SV6bmdDha
	 J45LSccZCaR801CduDEMQnZ+uZ2r4uGukibMNwilPPr7Sj8MCWkG38B9S2wlKmLy7pZbj
	 LiYsobbwcIUMQ5v0VdwK1sDgDtNF3AqWm1Nb6d3hwfW6irWDOn1I01kJc4nN3x20mbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wJUvEop2wWoX3tf7DlGa3OAJuGZSLlcUKFTezvcgraI=;
	b=VVrnvavtrtiA9+85fv7aOcPBXFKX4s3WcZ3icMNxgqEQ/yXL0azYhdVOHwqFKVtSVCRa
	 mgDIF1/ulrzLrAOQsjOMJpv/AOEPmc3xoXfQGhTjx1ud91PU+Q0+cHcb7x+owT8bfOS6/
	 VQbPQ2auNIc/E4/6K+jAwEyuYkhcer2W7aDlmJIAupkuw4KDVVSJtXrp3dVL/6o7x626C
	 /eRSek9ODcJP5tjFp3I1ZJhLhDHPMVKJfOTZNGxQCqOV0szV3cBoZmr2Tz+L/zuFuyHFT
	 zpwtuQO0XQlCTrHsOSdWrJdQgcxSfZDiK7tdWYFx6oIp6OOor2wPEBBSFCIWtGP9f/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZTEFBOME;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0AC606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F0AC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZTEFBOME
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so9526715e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:44:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797385468; cv=none;
        d=google.com; s=arc-20260327;
        b=aK/ZV7D4x3pQIVFF12CIXVlwJdETrJs6D73l6jrl4xpa81gwTIkfjZ8neP9jCCcxFw
         Rg62XWieGNYKnK3DbfOhlRaL9QlFAa08nQEjQvMZb0CsYp3yotwuyjdgsFfCDJ3CGZj2
         +glL9JGUg9yBwZarAcLkMIYoSw817G6/xtS4No2JUYRa9ZhPmMbAN+jQK0AF2qX5BIaG
         /8cnooLPIQk+my5qUc6Ec83IbtbpvsPnnt/Ec5zJl3vbhHLwNfUoKDyhjabq2oDASsJA
         u2634nvJPX1i0nSAnPeoX1N2L/3aJEZx1J6C3+A169y7c4nesVBX37qrMlLsgYdnM3Fw
         9CBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wJUvEop2wWoX3tf7DlGa3OAJuGZSLlcUKFTezvcgraI=;
        fh=cZbVA5HoXCZpTr/f0qEZlb/3++iIoAF0CWMmwlJBQUI=;
        b=mUsZo1ssjf59qRJFRMBWpUAV9lwibBVS1B+YOLqWIWhHlCDjPf+JU4CseUOYYBNnU9
         xCJYCB92DbgF7Vj96YxC8UPZY1dgWdOmfSKBleh7xS17DmvBye0E+BzrrjAqh1BMWJbc
         AJMNTB90qfsIlukMNGG5xVNxkkXOkiuF9x3qPcMNjjmMcmn61v/fScXZAkp56qWTsvfg
         EtYNw+zqjdqeHTibF4nf6IfOJiiRSFbAw+D5rFf4gHUv+BK2j3upZKccA/YapB/RjESX
         lZCVdAqXZ6eOgl621rn3C1EA/FFkfWSXQ4f7qqSnoXqGRe6pLFyDWjDSrtPH+wNCYaKw
         0ZUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797385468; x=1797990268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wJUvEop2wWoX3tf7DlGa3OAJuGZSLlcUKFTezvcgraI=;
        b=ZTEFBOMEqG/2UeINecEhGYOJdf8uI0HG4iNiOS7hX1ZiuzLynPImozny6wSQl58F7F
         U3Sbmq6dGMGdC2b1wf1A9JJl8yu1IVtg7vHD1bjSeNYpzGcUotVVrc391BvLnG0uJ/1g
         UHmP/DSCarrkCxhVYpGXMR0YIN6OGaLxrG3VvjOb1+hCB2wfotSfFYaWv42ZXtefDmBh
         tiYzVI3Z5CPFolKubcMiu2L9Bvx2ZW3iDFF4VlWTMathVRVSwboNjrX1H3RWNFYEOdAG
         Gg5Jps/GUBiwMEKzBzUNUzpO1mmszZzPU4j6VHdPystI7h1K1p0epW3p7p67EERD+Woe
         7Ibg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385468; x=1797990268;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJUvEop2wWoX3tf7DlGa3OAJuGZSLlcUKFTezvcgraI=;
        b=LIYN7JrneR4zpRPRmz4Egagt5QoOVspV0xyUQExgVNO+PINpjPqw3A3oPuOUhl2gT5
         9KSeaafRq/jE1EZ87JliEyBVDmNwATainOugF2X+m33wEJyMTgxqN3e2BsQXI0XBLMk1
         4RSg578A5Xqga376gqrKR1zg5MT2lQymYGPjyliaItpbdHbuWYVjwXfdWvIBBA2UvVlm
         TdIPztAcrmRHjYNX1stclr4FEinzDH8WdXgLh8H9MpL2OZJ3dPDLki2kwoGHW3IjwvQp
         +OKT6dFqnWgQMyTSvqOS44DQtttHbs0IGZ/S/BJR4qcre1TvmwSPt2y4FVDTP+1F/3J7
         Gzyw==
X-Forwarded-Encrypted: i=1; AL+hErHajiMX7VE5/20NVeqJt1EbjvrwWKW9gWN4DRYfuE2BkjtuwQ8EZQVTQSq6rDD0lXO9wQqk5TODQE/J/h4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKXk/0LlXEGSMOzOb+5YKH+Sm/3h+xghpBOIxy5jOp3JngkRoE
	2bFYHW+i4Au7I72aZDnysIWu2XAeY5HM8LOiAoAAlMX1lP1xjIyZxcKuLhiurA7OrJ8DQYrXEci
	5+wUsbhEsKpTbtDtNpWss8GZRSr8FAEDMw0pyvCY=
X-Gm-Gg: AZFdTZfXU3S6V+OAk2xR45BlEzb3s/w473uJBWmcN1XQXF9gPYnDV8bGpyPHC0ueJiX
	V6JvZdZkX/rV7uO71fwbai54zLSbwoos6xbAXbILpPFBeeM/ZESrA5ZTZSPRXhQIav+GCNYIeOZ
	qQvqvgrfeCY4qx/oSDHST1eN7CR/ORMZfl1hzRHDNnJZyS1HIRFt4DIGFdwgQmM5x3Ip1XBrj9d
	1naFwad6U5MP8zBS5W3Niu1sKoFdnnqUScWbsAPVKfTQVDaeWElBNmFovqifvhXxatVyaGhC8+G
	WTGxbpmNP5dxGX4pGv9hE2qmzC6dV+6bVGipuyr7UILtWKX0aWTj7tNRSOiEn4Za7MlktkgiXTf
	PenQcBnqTo/DnIabqlyEf77me2DFb9EmYqqeSDN7LzxvICyeGaN1KaozuI6q7mMT2BBQvFytDYv
	DwcYIpScVi6TkopHVWBGUAlhfxvKeVbIFBIlN+VKEjuESfdJCfPkwqev9Z+lHUQsodkAChiJYzm
	Vi77KJxGrVQg4hEfNZlyAW5A5gn5nrx+97/B41lIQVB7wBvMNR1jE+MJfdc492F90v8GjvrQHc=
X-Received: by 2002:a05:600d:b:b0:4bc:ae4:81f3 with SMTP id
 5b1f17b1804b1-4bd936d2afemr10299495e9.32.1797385467869; Tue, 15 Dec 2026
 17:44:27 -0800 (PST)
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
 <CANDhNCrcruBpooqLgvdQgisZzcqy-+QSEWBQtJv1=fu75a4Q_g@mail.gmail.com>
 <525e8e49-f74d-42db-ad43-96fd13c146bf@amd.com> <CANDhNCrZnA93dMCxNb0auqaH=HpO9UUzXjEYgNQWLjD=qZ0Afw@mail.gmail.com>
 <b615e46e-ba9c-475e-9283-4e55f9bab98b@amd.com>
In-Reply-To: <b615e46e-ba9c-475e-9283-4e55f9bab98b@amd.com>
From: John Stultz <jstultz@google.com>
Date: Tue, 15 Dec 2026 17:44:15 -0800
X-Gm-Features: Aa3M54pAUXJGqqyAbpgj7enBV3YNmdniLI2NAvcx_mb1z5Cfqn7kevEpwoubAss
Message-ID: <CANDhNCrGMFTVYgkCoug6w-4CHgWXj+OOT4Wi8_f6x8wy4Do_9A@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 1:34=E2=80=AFAM K Prateek Nayak <kprateek.nayak@amd=
.com> wrote:
>
> Hello John,
>
> On 12/14/2026 11:56 PM, John Stultz wrote:
> >> P.S. Your mileage may vary :-)
> >
> > Unfortunately it falls over for me, though differently. I start seeing
> > list corruption warnings and shortly after a null pointer crash:
>
> Thanks a ton again for testing during the holidays. I think I chased
> the lis corruption races using ww_mutex selftest:
>
> - activate_blocked_donors() splices the owner->blocked_head and drop the
>   owner->blocked_lock way too early. ttwu() can then concurrently try
>   to remove p->blocked_head from the list while holding individual
>   p->sleeping_owner->blocked_lock which leads to "stack" list
>   corruption.
>
> I've pasted the full diff with individual explanation in comments below.
> I hope I've covered all (most?) edge cases this time around.
>
>   (Tested a bit more with ww-mutex selftest and sched messaging)
>
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 5fe234586f62..cef8649391b2 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -3975,8 +3975,8 @@ static void activate_blocked_waiter(struct rq *rq, =
struct task_struct *p, int en
>  static void activate_blocked_waiters(struct rq *rq, struct task_struct *=
owner, int wake_flags)
>  {
>         int en_flags =3D ENQUEUE_WAKEUP | ENQUEUE_NOCLOCK;
> -       struct task_struct *p;
> -       LIST_HEAD(stack);
> +       struct task_struct *p, *tmp, *current_owner;
> +       LIST_HEAD(active_donors);
>
>         if (!sched_proxy_exec())
>                 return;
> @@ -3987,45 +3987,77 @@ static void activate_blocked_waiters(struct rq *r=
q, struct task_struct *owner, i
>         if (list_empty(&owner->blocked_head))
>                 return;
>
> -       list_splice_tail_init(&owner->blocked_head, &stack);
> -
> -       /*
> -        * Now that owner is on_rq and we've 'stolen' all the waiters, dr=
op
> -        * owner->blocked_lock to recursively wake the whole block graph.
> -        *
> -        * Notably we hold rq->lock over this entire ordeal such that the=
re is
> -        * no concurrent scheduling to see half states and push tasks bac=
k on
> -        * the sleep list.
> -        *
> -        * Furthermore, since the primary @owner; the root of the block t=
ree;
> -        * is now @owner->on_rq, no further sleepers will be enqueued. As
> -        * such, it is safe to drop @owner->blocked_lock.
> -        */
>         guard(inv_raw_spinlock)(&owner->blocked_lock);
>
> -       owner =3D NULL;
> -       while ((p =3D list_first_entry_or_null(&stack, struct task_struct=
, blocked_node))) {
> +       /* XXX: Leads to an unnecessary lock bounce on first iteration. *=
/
> +       current_owner =3D owner;
> +       do {
> +               /*
> +                * ttwu() can remove the donors off the list it is queued=
 on
> +                * with p->sleeping_owner->blocked_lock held. It is not s=
afe
> +                * to drop the blocked_lock until all the tasks queued on
> +                * current_owner have been activated and their
> +                * ->sleeping_owner pointer is cleared.
> +                *
> +                * Once activated, concurrent wakeup at ttwu() will obser=
ve
> +                * p->on_rq =3D 1 and stall at ttwu_runnable() since we h=
old the
> +                * rq_lock throughout (See the comment below).
> +                */
> +               guard(raw_spinlock)(&current_owner->blocked_lock);
> +
> +               list_for_each_entry_safe(p, tmp, &current_owner->blocked_=
head, blocked_node) {
> +                       BUG_ON(current_owner !=3D p->sleeping_owner);
>
> -               if (owner !=3D p->sleeping_owner) {
> -                       if (owner)
> -                               raw_spin_unlock(&owner->blocked_lock);
> -                       owner =3D p->sleeping_owner;
> -                       raw_spin_lock(&owner->blocked_lock);
> +                       activate_blocked_waiter(rq, p, en_flags);
> +                       /*
> +                        * Now that p->on_rq, clear sleeping_owner and ta=
ke us
> +                        * off the blocked_head.
> +                        */
> +                       smp_wmb();
> +                       __proxy_remove_from_sleeping_owner(current_owner,=
 p);
> +                       /*
> +                        * At this point, p->blocked_head is free since w=
e have
> +                        * cleared p->sleeping_owner and p->on_rq =3D 1 w=
hile we
> +                        * are still holding rq_lock.
> +                        *
> +                        * ttwu() can see one of two things:
> +                        *
> +                        * ttwu()
> +                        *   retry:                             activate_=
blocked_waiters()
> +                        *   LOAD p->sleeping_owner (lockless)    LOCK   =
owner->blocked_lock
> +                        *   LOCK owner->blocked_lock             STORE  =
p->sleeping_owner =3D NULL
> +                        *   LOAD p->sleeping_owner (locked)
> +                        *   if (lockless !=3D locked)
> +                        *      goto retry
> +                        *
> +                        *   Serialized by owner->blocked_lock on both en=
ds.
> +                        *
> +                        *                                      LOCK rq_l=
ock
> +                        *                                      activate_=
blocked_waiters()
> +                        *                                        STORE  =
p->on_rq =3D 1
> +                        * ttwu()                                 STORE  =
p->sleeping_owner =3D NULL
> +                        *   LOAD p->sleeping_owner (NULL)        UNLOCK =
owner->blocked_lock
> +                        *   LOAD p->on_rq (1)
> +                        *   ttwu_runnable()
> +                        *     LOCK rq_lock
> +                        *
> +                        *  Serialized by rq_lock on both ends.
> +                        */
> +                       list_add(&p->blocked_node, &active_donors);
>                 }
>
> -               list_splice_tail_init(&p->blocked_head, &stack);
> -               activate_blocked_waiter(rq, p, en_flags);
>                 /*
> -                * Now that p->on_rq, clear sleeping_owner and take us of=
f the stack.
> +                * It is safe to unlock the current owner and switch to n=
ext
> +                * activated task now since all the tasks on the active_d=
onors
> +                * list are ->on_rq =3D 1 and ->sleeping_owner =3D NULL.
>                  *
> -                * See the ordering comment in ttwu() near
> -                * proxy_sleeping_owner().
> +                * No concurrent list operations are possible for their
> +                * ->blocked_head without taking the rq_lock which we hol=
d.
>                  */
> -               smp_wmb();
> -               __proxy_remove_from_sleeping_owner(owner, p);
> -       }
> -       if (owner)
> -               raw_spin_unlock(&owner->blocked_lock);
> +               current_owner =3D list_first_entry_or_null(&active_donors=
, struct task_struct, blocked_node);
> +               if (current_owner)
> +                       list_del_init(&current_owner->blocked_node);
> +       } while (current_owner);
>  }
>
>  static inline struct task_struct *proxy_resched_idle(struct rq *rq);
> @@ -4039,7 +4071,7 @@ static inline struct task_struct *proxy_resched_idl=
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
> @@ -4067,16 +4099,28 @@ static inline bool proxy_needs_return(struct rq *=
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
> @@ -7350,6 +7394,18 @@ static void proxy_enqueue_on_owner(struct rq *rq, =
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
> Based on queue:sched/proxy at commit 0aabd2a8cd2f ("sched/proxy: Add
> deactivated (sleeping) owner handling to find_proxy_task()").
>
> Full disclaimer: On a 512 CPU system, the ww (die) mutex selftests
> hangs but if I boot with maxcpus=3D8, it does finish. I've considered
> not-crashing as a success criteria for the fully online system and
> a complete run as a success criteria for maxcpus=3D8 config but my
> testing is nowhere as extensive as yours.
>
> If I find anything else, I'll update the thread but don't let me
> keep you guys away from your holiday plans :-)

Unfortunately I'm still seeing a lot of:

[    5.811153] ------------[ cut here ]------------
[    5.811161] WARNING: kernel/sched/sched.h:1741 at
do_set_cpus_allowed+0xaf/0xc0, CPU#47: torture_shuffle/443
[    5.811668] CPU: 47 UID: 0 PID: 443 Comm: torture_shuffle Not
tainted 7.4.0-rc6-00363-gb1b449b4691f #95 PREEMPT(full)
[    5.811668] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996),
BIOS 1.17.0-debian-1.17.0-1 04/01/2014
[    5.811668] RIP: 0010:do_set_cpus_allowed+0xaf/0xc0
[    5.811668] Code: 48 8d 78 48 85 d2 74 0b 48 8b b8 68 13 00 00 48
83 c7 48 48 83 c7 18 be ff ff ff ff e8 fa 65 3c 01 85 c0 0f 85 6e ff
ff ff 0
[    5.811668] RSP: 0000:ffffc9000110fe20 EFLAGS: 00010046
[    5.811668] RAX: 0000000000000000 RBX: ffff88810aed8000 RCX: 00000000000=
00001
[    5.811668] RDX: 0000000000000001 RSI: ffffffff82f26df7 RDI: ffffffff82f=
4f818
[    5.811668] RBP: ffffc9000110fea8 R08: 0000000000000001 R09: 00000000a01=
83787
[    5.811668] R10: 000000000000002f R11: ffff888102c63038 R12: 00000000000=
00038
[    5.811668] R13: ffffc9000110fe80 R14: ffffc9000110fea8 R15: ffffc900000=
17d58
[    5.811668] FS:  0000000000000000(0000) GS:ffff8882353b3000(0000)
knlGS:0000000000000000
[    5.811668] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[    5.811668] CR2: 0000000000000000 CR3: 000000000384c001 CR4: 00000000003=
70ef0
[    5.811668] Call Trace:
[    5.811668]  <TASK>
[    5.811668]  __set_cpus_allowed_ptr_locked+0x143/0x220
[    5.811668]  ? __pfx_torture_shuffle+0x10/0x10
[    5.811668]  __set_cpus_allowed_ptr+0x64/0xa0
[    5.811668]  set_cpus_allowed_ptr+0x3a/0x60
[    5.811668]  torture_shuffle+0x12b/0x230
[    5.811668]  kthread+0x103/0x130
[    5.811668]  ? __pfx_kthread+0x10/0x10
[    5.811668]  ret_from_fork+0x27c/0x340
[    5.811668]  ? __pfx_kthread+0x10/0x10
[    5.811668]  ret_from_fork_asm+0x1a/0x30
[    5.811668]  </TASK>
[    5.811668] irq event stamp: 115948
[    5.811668] hardirqs last  enabled at (115947):
[<ffffffff8275cb10>] _raw_spin_unlock_irqrestore+0x50/0x60
[    5.811668] hardirqs last disabled at (115948):
[<ffffffff8275c624>] _raw_spin_lock_irqsave+0x54/0x60
[    5.811668] softirqs last  enabled at (101236):
[<ffffffff8132c3c9>] __irq_exit_rcu+0xf9/0x170
[    5.811668] softirqs last disabled at (101231):
[<ffffffff8132c3c9>] __irq_exit_rcu+0xf9/0x170
[    5.811668] ---[ end trace 0000000000000000 ]---
[    5.811668] ------------[ cut here ]------------

also at:
[    5.811668] WARNING: kernel/sched/sched.h:1741 at
sched_change_begin+0x1b6/0x2b0, CPU#47: torture_shuffle/443
[    5.811668] WARNING: kernel/sched/sched.h:1741 at
update_rq_clock+0x12d/0x290, CPU#47: torture_shuffle/443
[    5.812311] WARNING: kernel/sched/sched.h:1741 at
update_se+0xbe/0x570, CPU#47: torture_shuffle/443
[    5.812311] WARNING: kernel/sched/sched.h:1741 at
sched_change_end+0x14c/0x1a0, CPU#47: torture_shuffle/443

all down-call of set_cpus_allowed_ptr().

It did seem to boot, but eventually I hit:
BUG: scheduling while atomic: lock_torture_wr/531/0x00000002

I'm working on a series of just fixups for upstream (and changes in
Peter's current sched/proxy stack), so let me get that cleaned up (and
maybe even sent out), and I'll re-apply peter's version of sleeping
owner and your fixup on top of that to make sure we're not hitting
something earlier in the stack here.

thanks
-john
