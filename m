Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544605;
	b=zmGp8Jh9vD4BwCnEZ4oOd5H00Z8UaNi8kFhjewkf50UCiDCotxdkpYBB3hdN5LipNzyt
	 FsBUcEi5XHrZ8gw67JbM/AGhGMMRtcHbPrwRrFcCnZhz0m1bxkS8eITDrhu9YM8u7r6K6
	 +qv0dcvM4nblszEXUtau9sVgtyAlAjjysMDjJrKGgN1/tCjyxD8DAi2nf6wsW4GQ5p1RN
	 qZ9zzlN+WyBOg8+oIRM/AW+ovXaX5ypRK8y1aCdDhS9jF5SUNRFEXs5DfGjpzZricg/c2
	 ERLcirjo89MNa0ax1Vs95JDTqByvYqK3eyM9gpNtL6hm6zB7vrG1M2XAEUDNF6XuGdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EaHdkjPqjI1Rr2ZCoy+POCB+ybGC2yveXchkntdPViI=;
	b=s/o5TmDh11AOmNPmwac0slf0x2zC8yv9/6/vkeorO0avl0EgUWDOqFtISm6MGBDyQBVP
	 kYPKyiGeubR/ak40wLpk0eS8eQivhhbYxM8nznckL52XDuwcE50ix9SaFtxDgbzBJFCza
	 944Uf+CFb+6BJyo6wPky0j5I0Zij6tV05psvGm4R5QbdTkIcnhi1B+jb5A8LNlKwyPVqn
	 ak9VJGT8usmni/3DSYcFwVj6ExnX1gZBSxxQRj4OtGGluT2X1X3MSCnorrl+0bX2MM6D+
	 7uLS9IokhmnnhnDLXqG3QYeRvYdkLFNBfKUhf0CAvyZtkRHpk5nlaONCdGGUzV6Qz7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kQJ4du1h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670AC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kQJ4du1h
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a9be758734so763390f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:56:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797544603; cv=none;
        d=google.com; s=arc-20260327;
        b=dwqfTPQOZhwPLiOegXq8bEE3G2Qus+IHQol6F0Zps4q0mYHnypRA/oZM4AZF5HXSri
         Hvf83e5NPdb7ipem0uy7ek9k+u4h/Dk/EkLS6lRB4EEOLmtlW3NsP9rDOltDGiKsfVeN
         vNWK61bIHiSBZPmqRDgbZ1+3B7LA5vKOduR90n9oDN+oukLdlHNuJ779VjYofsi7vN0E
         BIubdbp7Jdxerh5Iu+HGNBiuONR6aRzqQLl1jvW1MqDAKglLXKI/Ue+p7FQBSInOs7u2
         yt1la+DpI91x4XC533Upya57GJX/6Cw6RaslVvHRk+uatEe1LjBs5UVcYUA2YvIA6n5R
         YCuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EaHdkjPqjI1Rr2ZCoy+POCB+ybGC2yveXchkntdPViI=;
        fh=EBBB+VrxTV9xiwJGdyXBNfqL9T6MznVjLusoheOKqcY=;
        b=gTGWahsZ4lrSPxQAVc5X1GQ9LfM+BOaBFmOwuyweU8FM/AYSFyGuj5capT7exIOANN
         OSXcf9vNKPdGJXO0JSH02ThNqQABLFA7i2UJi77BupwPJGrhhddflUtodxpdqrdlsEDo
         92paSfHhnub/0XW+CTSfT1dVQqurdl8eI9HyXBuLNqwEL1BIMUzan5ni3SWlw/uYot5U
         0jhWaF5c3Rv5BLdN3Si6Y5pi/sd6ejY56V1uWEJUXkzVworrS0ybZjSHrSA1Dqb5Sh6W
         sglPscnz5OhGEIIxnokHhAn8GRrl7bHu4gm19vHkh9cFdp2P8lN4z9crVjvdx9jbJvby
         ebkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797544603; x=1798149403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EaHdkjPqjI1Rr2ZCoy+POCB+ybGC2yveXchkntdPViI=;
        b=kQJ4du1hS9L546/EnM2ZvXAXw4agGMvhuza53fAm4z5OY3Q+pKR//dfK236JZ9/8nJ
         +cp5p2Fd4ku+j2IrNbk2EuSdV6clAgB868MocgSw3fqyP75W9SH9ht02QAfrJs5rwCkn
         sYtt0CLKVCwzTqBBtqn+a4QzM19XkS0fAKucSlsA5Al6jN17PFtGZ46hRqPt1MGHgcZn
         8BJbhiZ0tAqZ2eu9JSNYSBG+XS9SJZ3OigZzLVDDFVjvOC7TRUwkMdf/x8aoTf/o9Tbu
         uWqmcOlHN4dbLsdb+f51jPoyz5XvJJmz3cD7+tKWZrQF1GW6WnBF6KWHXuJHqU/idEG1
         eyFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797544603; x=1798149403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EaHdkjPqjI1Rr2ZCoy+POCB+ybGC2yveXchkntdPViI=;
        b=d0DJeYjsgXavDNUTFwNmNwKrtPramCPv104+UD5XdTebZdAR3IKjH3UAtpFVNuz2rt
         cldRt+tCbOEXBX1gf9Ml6B57YN1MXIeILTiiv60stRGIdkL3NtWvuaD061sH/AcUvl3n
         hjEsp/6zs0tEM/bLwNnzczFcFrGl9wD09B7q4iUiHfmZSX72TDAzDQo1eYVFfqDaTPSx
         HEGxQb3OXawe2Pe6N9qzrZgPtfzIw6GWPhmub1tVqwvCKBqobY018g+oqgZQgRZLOm6H
         AYRFLA4mwoY0xEtGSu+GrxJqkpv9b5kqDpq/jFJRyRJ++yPlZjUKe99eVLZuHRKxmzfD
         7uiQ==
X-Forwarded-Encrypted: i=1; AL+hErH1IIEf/B4WLmT+nGTUXV+4jMlQx768BfcdvaPk9wQOfUvJQe0r79Ny3ts2QbRohpVlw+aDKUm48MdfMdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAFMwf8UInElcxl32PpwlmUJ9mNPTxGaU4Cb9ZzjZKYfBiN6fw
	Y2/Kwpt+lluwzY9Yy6ZCsqivz7Kj3G8UEk0gahH0gNMRdepQvh8PyXhKzKoYTVepKlaqzjg5o8E
	aCCbtazys/wgtbHQT8bMUPsXBIfjuJ5EtIVCvcpA=
X-Gm-Gg: AZFdTZeeEmWKoAWUZaHepzEw2SVmHwRobdyi7+9yQEvh9FUQB13sHTA+uA3B4HfLwbf
	Ocs5y1+Irz5iWZUlsXk7Q3VjFfRuDXrqEq9MXfBqA8CZ++KzNIok3nlZykUcfiDTIPFTmUlWxBR
	SN0VdaM+OxApvZwiUAX9EUgMMePvqUHBM8y09aqYFwb4kyz+9a0QgC43V7tUFqvKsuLZd+LCOAK
	Ok5noNE/nWlUur6Cx2u2ukmi4RIAt73GOOtolKkqPlCZB3cZgXsZWt4g+xhxDs1tR26lM+GAUn9
	GttXoykxiV50OTiS7XHTQiW5yPNKD/VSg1ktxfU6TXU98L+5ODbq79BDteEKiH9VIIQdNRK1j7a
	jIgP5LTSc4PKhQrVJdHOGtmehIAkMiWJyq8904/y/zmSJuhMgj+Yio5RtFlN4DguTQyrhAIT7r6
	TJ8g592Q6zijQSasG5FbPuVYqN6JKm2oAAkCQgDMt2iHrw2uczC5c7LwF0MZ7X4A41FJ/QGNpzt
	eQuEoKOZdAUeCYIapPcO3iT2j+X9NwZhfYzINf0iYxat5AQ3jOb6TPx21gaueJuWqyopeiRh1NT
	7QfZsEreBgLQB/h6FunZ
X-Received: by 2002:a05:6000:29cd:b0:4e8:ce77:9a6f with SMTP id
 ffacd0b85a97d-4ec1d891d4dmr4210533f8f.14.1797544602303; Thu, 17 Dec 2026
 13:56:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217165341.2976299-1-arighi@nvidia.com> <20261217165341.2976299-2-arighi@nvidia.com>
In-Reply-To: <20261217165341.2976299-2-arighi@nvidia.com>
From: John Stultz <jstultz@google.com>
Date: Thu, 17 Dec 2026 13:56:30 -0800
X-Gm-Features: Aa3M54qKyBc0V32_7HCfhdHH2_388FGikytLr_FHCEitdL_KpSnwKR-Ihbzs3jc
Message-ID: <CANDhNCoscWBZeqS__jkJMysq6RLoPT7FLCd0V_vFFemY+SNPgA@mail.gmail.com>
Subject: Re: [PATCH 1/4] sched: Let switching_to() decide whether to keep a
 retained proxy donor
To: Andrea Righi <arighi@nvidia.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Tao Cui <cuitao@kylinos.cn>, 
	Peng Huang <penghuang@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:54=E2=80=AFAM Andrea Righi <arighi@nvidia.com> wr=
ote:
>
> Proxy execution retains mutex-blocked donors on the runqueue. A BPF
> scheduler with SCX_OPS_ENQ_BLOCKED admits donors that block while it
> owns them, but sched_ext is not currently designed to pass it donors
> retained elsewhere, regardless of SCX_OPS_ENQ_BLOCKED. To enforce this,
> explicit hooks in __sched_setscheduler() and in the root enable path
> block a retained donor before sched_change_begin() records its queued
> state.
>
> These hooks don't cover every way into sched_ext. For example,
> rt_mutex_setprio() has no such hook: an EXT task that is PI-boosted into
> RT/DL and blocks on a second mutex while boosted is retained by RT/DL
> and handed back to sched_ext as a queued blocked donor on deboost. The
> __sched_setscheduler() hook also only triggers when the requested policy
> is SCHED_EXT. When the BPF scheduler takes over all tasks (no
> SCX_OPS_SWITCH_PARTIAL), switching an RT/DL task to SCHED_NORMAL, e.g.,
> via sched_setscheduler(2) or sysrq-n, also moves it into EXT without
> blocking the donor. In both cases, a BPF scheduler without
> SCX_OPS_ENQ_BLOCKED receives a queued blocked donor it never admitted:
> the donor is enqueued without SCX_ENQ_BLOCKED and, once picked, proxy
> execution runs the mutex owner on its behalf, even though the BPF
> scheduler opted out of it.
>
> Rather than adding more hooks, let the incoming class decide: make
> switching_to() return whether the class accepts a retained proxy donor.
> When it doesn't, sched_change_end() blocks the task instead of
> enqueueing it; sched_change_begin() already dequeued the task from its
> old class, so finish the block without dequeueing it again: hand the
> donor role back to rq->curr if needed, account the sleep and clear
> p->on_rq. The callers hold p->pi_lock, so the task cannot be woken and
> migrated underneath.
>
> On the sched_ext side, switching_to_scx() refuses retained donors unless
> the BPF scheduler admits them, which covers every class transition into
> sched_ext, so the explicit hooks can go. The root enable path also drops
> DEQUEUE_NOCLOCK, since the hook was the one updating the rq clock.
>
> A BPF scheduler with SCX_OPS_ENQ_BLOCKED now inherits retained donors on
> class entry instead of having them blocked. A queued donor is passed to
> ops.enqueue() with SCX_ENQ_BLOCKED as soon as the scheduler isn't
> bypassing. The current donor, like any running task entering sched_ext,
> keeps running without going through ops.enqueue(), and gets
> SCX_ENQ_BLOCKED the next time it does.
>
> Update the enq_blocked selftest, which checked the donor state after
> root enable, accordingly.
>
> Fixes: be8be8acb268 ("sched_ext: Block proxy donors before taking control=
")
> Reported-by: Tao Cui <cuitao@kylinos.cn>
> Closes: https://lore.kernel.org/r/20261112144935.583937-3-cui.tao@linux.d=
ev
> Reported-by: Peng Huang <penghuang@google.com>
> Closes: https://lore.kernel.org/r/20261122042605.2996910-1-penghuang@goog=
le.com
> Suggested-by: Peter Zijlstra <peterz@infradead.org>
> Signed-off-by: Andrea Righi <arighi@nvidia.com>

I have also been getting automated AI review reports on this, similar
to what Tao and Peng raised, so I'm glad to see this getting sorted!


> -#ifdef CONFIG_SCHED_PROXY_EXEC
> -static void zap_balance_callbacks(struct rq *rq);
> -
> -static inline void proxy_reset_donor(struct rq *rq)
> +/*
> + * Make the execution context the donor again once the old donor has bee=
n put
> + * and rq->curr has been set as the next task.
> + */
> +static inline void proxy_set_curr_donor(struct rq *rq)
>  {
> -       WARN_ON_ONCE(rq->donor =3D=3D rq->curr);
> -
> -       put_prev_set_next_task(rq, rq->donor, rq->curr);
>         /*
>          * A pick that dropped the rq lock checks next_class after relock=
ing to
>          * catch a higher class wakeup, see rq_modified_above(). Don't lo=
wer it.
> @@ -3856,10 +3868,21 @@ static inline void proxy_reset_donor(struct rq *r=
q)
>         if (sched_class_above(rq->curr->sched_class, rq->next_class))
>                 rq->next_class =3D rq->curr->sched_class;
>         rq_set_donor(rq, rq->curr);
> -       zap_balance_callbacks(rq);
>         resched_curr(rq);
>  }
>
> +#ifdef CONFIG_SCHED_PROXY_EXEC
> +static void zap_balance_callbacks(struct rq *rq);
> +
> +static inline void proxy_reset_donor(struct rq *rq)
> +{
> +       WARN_ON_ONCE(rq->donor =3D=3D rq->curr);
> +
> +       put_prev_set_next_task(rq, rq->donor, rq->curr);
> +       proxy_set_curr_donor(rq);
> +       zap_balance_callbacks(rq);
> +}

So something here I'm trying to work out in my own fixes series that
has been driven by AI reports, which collides a bit with your change:
I'm thinking of going back (basically) to proxy_resched_idle() instead
of proxy_reset_donor().  I've gotten a lot of different issue reports
that all come back to proxy_reset_donor() being called when a
rq->donor is woken.  Switching rq->donor suddenly from what
pick_next_task() gave us, to the owner (rq->curr), means we can end up
running a task that just blocked, or a throttled task (which can cause
list corruption), or with a sched_ext task where we skip
dispatch_one().  The older method of breifly switching the donor to
idle before rescheduling seems like the safest approach (though I'm
trying to recall if K Prateek's original suggestion for
proxy_reset_donor() this was driven by a corrrectness issue or
efficiency).

I don't know if that might reduce the need for some of the logical
changes here, or not, but I wanted to raise it, as this seems to be
the source of a lot of trouble in edge cases.

thanks
-john
