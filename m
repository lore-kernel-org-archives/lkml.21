Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796193193;
	b=Fc+G7nV4wfYeW9hld58yysHCBN5oTFaDZJmDGbejTcOt4hGGBbJK/Xm+hAZQjvuFNF5Z
	 T4BO/LM86SaWkJA9+rafO/ScNDmO3dIyXkwl5TKa9tiJXkP41bo+VYOpjQyPCDE5o3on0
	 sfZUFxkV7V1Tbs6KD/KIEN4AbvjB3wU977Af9Nw0d0yOuFI53sUjYmT0RilCBob5D4Ezr
	 YGzCuLADabEcs6I54gvHE0SW5Cj3BY3aHJWtfy4VUc1TDw0fCSRrn7GDbfgLDhEcBGBH1
	 L1lRdlaUcxQGArcaunAy8QEOHlqp+R5+n2A95yZv6p+I4ldMSzML+Ajl+/G5meAT2Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DzPo2c8FKugsk7UcM9KK3Uss9naV9Pr3MACTzmhOuMc=;
	b=tkj4PHcCHKGUsK+Pr9WsNtz75ntX55iUuOxn8zzcYwyBCnTK0uUjOt/j2zNB5pBFhPy3
	 AJ5A6nJMXt8TSk7lZENBaI1PtcSDdYdr8D/60dytEGIIK6zxYCvoehKcEjp8s+Scxa8/O
	 Rq/6KeP/P8UNvjixNn/O18cwrrbEX/7xQj7wA8lSGYH62IRQAubud0Ac7GzLRLkbAgWIf
	 2fnrdwuPyZPS9RFI6LEw+DSZf7x0jIHxvaToUT+lLMS76VEYQz7Nlp/dkTqXUVYA27W1m
	 +rP661oGuF45vpfGdZuvR0P3CrkdxrF1KKeqIGs6eFqoDra+M/lYi/SJTFc/FrqjODg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="fXCDL/Xq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00E7606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fXCDL/Xq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so117635545e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:33:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796193191; cv=none;
        d=google.com; s=arc-20260327;
        b=bfm5ok0fCREOF/EK5qeNZIBKBhck/rAzplsY3C6SkV6RGrSxCJgD1qXCrWGOdgsTU1
         E864ZqchNhpMc2+g3DCyZw6VibVVUBaWznHagvKR1RADwsL9kB0jfZTWVohhMPr1pWCj
         fPQNMLw4hik1eFWpGBSnGIWJ35kDcqvj5/9q9txgP+B6Qhm4zWsrqSkPp036PhX4il2R
         OzSsPve0rj5qCa4s0NDPa6TA02IhvSWO5nab5m8NnNept9At77lhGYz4uYcookqlfzkj
         0N5I9tf0PxLssQPww3j9cCa0ZBsLbEcP5HwZrTc5qVEVUKJ6jSRZBnbyNoP6OA/9zMbw
         ZrVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DzPo2c8FKugsk7UcM9KK3Uss9naV9Pr3MACTzmhOuMc=;
        fh=su9B5sgPyGWm2ZTH5zLYkpNhuVIIZJp+ZIYHQq7TqmQ=;
        b=E6E1vqNAhVQ2Bk+vGjVitX5HY5DTPfCrGdog92JaLlBFpzPAAoOs0xSNyELSswoU05
         FMxLjO+VQGG6KiWNOz4woSADgXMXiKLo6mlZXcLli37fj4e+m1EdWvVl0IoYJAuCyLIh
         wf/xjB6mwuYSEFdCgfGFVH98+mHBQez3zIiuXJH+1IuDztRTmSFzbcgb39GquCjbMKqt
         VdmHDpQCCWuGPUqUE50bXDYcLYzz+JpLxLxHG95KZyaESJhpXMyXW064d5LBgHCP0xG+
         /5bOaxaxzA8SvPfE08bIsbLNxGFz1l9pOh6UPpLnQtrP/+rKCwR+snbkqa0jyQZry3yo
         SR7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796193191; x=1796797991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DzPo2c8FKugsk7UcM9KK3Uss9naV9Pr3MACTzmhOuMc=;
        b=fXCDL/Xqe+N5UrlQB1XN4XVn6G4jdEVzbf07wfH1Sf9m7ZJCkWhQ+RCnwo5uLS/7uC
         QU41cF+lmSGdY5OAqis9T0yIeBr2HG/g8T6wlt0xNGx5sPTJcnjxPjHmtxbLSCIdwWhX
         fVgLyIvsoM4BHiXmcWN4Pcc7y+NBIYr6nVC07f7i5eLNVO7EZXK8KjSUAm3BwCvNUq9D
         JDtw0tgU1vseiQ1IPxp04uv0t2RLTrsHvRtyFHg9znkBTZPwsBmJTDwgrrVkY+L9gjIp
         UriF0xmqHfpzkiiuhM06mLyeUG4HDlhHWqO039uWrl6eEEGCBcyQFcGmDgBODdkATCWN
         52VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193191; x=1796797991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DzPo2c8FKugsk7UcM9KK3Uss9naV9Pr3MACTzmhOuMc=;
        b=2eIQw2441UX1irHRr4CP57Dfy7Yh1vVwHOwi8MsZFsz1wCd40JEK3dzfVUygJ1xFgl
         fKPIWyfNlpDfcCvThVjOZSyo0jr8oLKy+2gbi2areLjM88Vo0m55LD48nS01pP5Qx+wE
         kZ9p8mJL1HMLNvE5+eqeMtDIM4xJyex4hbZCxhfaclgCJql/EyWYBEg16lMNBeBLps7I
         8ZLzBEpTGx9Nl/AvtzK/UpFK+KfECOQW0R52i6pU7/eTtgl0iZkinOaLU/4jNGIe5UzX
         jjRj1WzZU/hEhhWWP/v1EJFHzT5/Hb4A6EmNiZoyAiOXsK4oDb0Pxl4vrjTO5pn1zuJs
         4XWQ==
X-Gm-Message-State: APuU4Z/8Op8Kg0OiEOVU70klet7uT3aeHr0gvx141ur6hCHFEWuPKW74
	95BO69IECM5B/9orvYO26YKP1PkZ7AniG6TwKm0zUT0+kjJMzeY4j49LdFSB+bw5Gdhou4VMpPs
	GAHLmA0AeOwba4kabgSWqWw8ugW92UnYAn+g12uc=
X-Gm-Gg: AZFdTZeftCDtdNcrrb1+RqYreBnHf8eogOl4un2YO1R4rFatjoCeUZtdGu1OrqL4IOu
	r25evq4szYTtrzdcnbb8tDsfLHs0Fm07h0vNfdIDgLhgQKALQCrJcfrT89N7JB3LJVxnv9Cer5x
	VFKHtArFOYj93n9Q6BFImpB51WPJ5vbTXm7V35t/GmPxFsSY1WgBSQZRyZ9vxTs4g0iZA4BFQ2h
	R2hxxAag/xWJG69QSWSDULualXOqGQN8YpPs1u07Ql7ByY6BYQYt8hpjbTMMIadpHWIneXj1wKi
	LMZPgBlVuKl9rMYdWHxCXgKNs5TzSsYlQa+Uw225Dd+3rL0Oo7cJWcpJ2sOXQ7JuxAWkR1zHBRE
	ig842WrvsczQva/b55skrjtp/qKVwI8gz6kXLCDQmd4qBX70Vbb1FQegTUDy0ntO1/WmifmzOzb
	lWCHRvg8Jsy1CzV1BZehJLuMiC98Jjqjqc4/vPLOLh9rqc7kZjrE3t7qmanUhfWOF3EgJfe5eAE
	aDpSuHuFfpyKpP2xQxTUozHBhhNjapGLIkr/4L/8F4+eNr0FrdAYqdtCoocXDmS6eJMj+p/vg==
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id
 5b1f17b1804b1-4bb9dbdff35mr488351885e9.9.1796193190380; Tue, 01 Dec 2026
 22:33:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-4-jstultz@google.com>
 <03af50f0-fa65-4abb-8053-79b65318ebd8@amd.com> <a97433d3-3c8f-467b-b5c4-c67580f8e005@amd.com>
 <CANDhNCoo4KK54GP1xLtEZ38P0c7t0W1V6UUJepaJ59xtPNhSxQ@mail.gmail.com> <acd1232d-fde5-41ae-93af-73b6b9998fae@amd.com>
In-Reply-To: <acd1232d-fde5-41ae-93af-73b6b9998fae@amd.com>
From: John Stultz <jstultz@google.com>
Date: Tue, 1 Dec 2026 22:32:58 -0800
X-Gm-Features: Aa3M54qzGaYJPyy-8KQujCAcr4R2q-aX9A907BTV8YW1e6TsRrqqZd6JASqyY9E
Message-ID: <CANDhNCrAKD08mSoe0Fy+meo6WCVgThUeQdNkiG+3KnH8Z3m5Sg@mail.gmail.com>
Subject: Re: [PATCH v34 03/14] sched/proxy: Reschedule when a blocked task is
 woken under a proxy
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: LKML <linux-kernel@vger.kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Thomas Gleixner <tglx@linutronix.de>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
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

On Tue, Dec 1, 2026 at 10:24=E2=80=AFPM K Prateek Nayak <kprateek.nayak@amd=
.com> wrote:
>
> Hello John,
>
> On 12/2/2026 11:36 AM, John Stultz wrote:
> > On Tue, Dec 1, 2026 at 9:06=E2=80=AFPM K Prateek Nayak <kprateek.nayak@=
amd.com> wrote:
> >> On 12/2/2026 10:30 AM, K Prateek Nayak wrote:
> >>> We can perhaps re-arrange the checks in proxy_needs_return() as:
> >>>
> >>>   if (task_current(rq, p)) /* implies p->on_cpu && task_cpu(p) =3D=3D=
 p->wake_cpu */
> >>>       return false;
> >>>
> >>>   if (task_current_donor(rq, p)
> >>>       proxy_reset_donor(rq)
> >>>
> >>>   if (task_cpu(p) =3D=3D p->wake_cpu && !rt_dl_task(p))
> >>>       return false;
> >>>
> >>>   /* Do the dequeue; Don't touch p->blocked_on. */
> >>
> >> So the enqueue_task_rt() and enqueue_task_dl() do actually look
> >> at p->blocked_on to queue that balance callback so I guess that
> >> clearing is needed after all.
> >>
> >> But the re-ordering should be still fine - if task_current() is
> >> true we still haven't lost to schedule and the task is still
> >> queued on the original rq.
> >
> > So just that I'm understanding you properly, the idea is just to
> > rework the logic currently done under the blocked_lock, so after the
> > patches in this series, proxy_needs_return() would look like:
> >
> > {
> >     proxy_clear_curr_donor(rq, p);
> >     if (rq->donor !=3D rq->curr)
> >         resched_curr(rq);
> >
> >     if (task_current(rq, p))
> >         return false;
> >
> >     if (task_cpu(p) =3D=3D p->wake_cpu && !rt_or_dl_task(p))
> >         return false;
> >
> >     if (task_current_donor(rq, p))
> >         proxy_reset_donor(rq);
> >
> >     clear_task_blocked_on(p, NULL);
> >     block_task(rq, p, TASK_WAKING, 0);
> > }
> >
> > ?
>
> Almost! what I thought looks like:
>
> {
>     if (task_current(rq, p))
>         return false;
>
>     if (task_current_donor(rq, p))
>         proxy_reset_donor(rq); /* Do proxy_clear_curr_donor() within */

I don't think that would work. If there'a a chain A->B->C  where A is
the donor, and C is curr. If B wakes up, we need to do the
proxy_clear_curr_donor() (since its C's->blocked_donor).

If we hide that under a task_current_donor() conditional, we'll only
call it if p=3D=3DA.

Also, your example skipped the:
    if (rq->donor !=3D rq->curr)
        resched_curr(rq);

bit which is what the patch at the start of this thread is focused on.



>     if (task_cpu(p) =3D=3D p->wake_cpu && !rt_or_dl_task(p))
>         return false;
>
>     clear_task_blocked_on(p, NULL);
>     block_task(rq, p, TASK_WAKING, 0);
> }
>
> > I'll give that a shot here.
> >
> > I'm wondering if a if (!sched_proxy_exec()) return; shortcut at the
> > top might be nice too since we may not want to trip up the rt/dl task
> > case and do all the work, but I know Peter wasn't happy with that
> > being sprinkled around.
>
> Ack! That makes sense given the rt_or_dl_task() condition.

I'll add that in as well then. The reordering/reworking the logic
feels separate enough I'll do it in a separate patch from the original
change here from Mathieu.

thanks
-john
