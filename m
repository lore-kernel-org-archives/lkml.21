Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341269;
	b=z/+B5xUEa5cjHEl5jHZHxgPvs0cpJL9n75G1h0LK/MjK63ttCQd3AcSxIgqQpyFKnaBv
	 2I9GNKVri1A+lM/ildWQI8hyIMb/+GfgMc6Is7pVkdgDKwnciIIc4H20hknviSNj2VHgd
	 nuVLrCJQHunckrHnFJbUDvbuom+RLyOXSmgNB6a0lz0886FOCqJpcjxwR/Hg0tBPqlKc2
	 OQl/D5LjSSbDTzgrMMETYVD6NPxVknN4+sLchiBnnqe7pLDHSUvxoc2vgDAdN1GJvGCOe
	 oM9shCFYTCv9NhQqhIItfHva29w1ZJP19cdtTi5IOZAqAGfiTy5pVuBqzjRqlKDeK9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
	b=cDSirlKh2KJcOYQcXV/ubSupoPKCDxWjXWGbGn9FFw+5EiVeNqqcL3x7ktKQ7umsdWjv
	 zPpuP9kMRDKFzR/qserozf6sw2pRHyxxkrIVtRAusnMQGJ914tq6Xt8Ii0cdfpqcpqXCy
	 Ep7bfUmnbERkbweDjUeiYDR4B9bbONF3h6KViTqZV2RU5mBNr1lLPEHcDG40cSDHp45na
	 i90PIes6SHvRX+Sjfy1gc64a7+eETGaryBsMrdRchuIOr4j4OZFTJx8p6IDe2Rba8dqQi
	 4dKgzI/VUrGKYRrwZqs+ZiqtNgMdHuNMKxKskvw9ogm955QyGv9FWhM9zybcsS/+2vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=omnnVNEm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4101606A6AA
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4101606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=omnnVNEm
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso779554a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:27:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341267; cv=none;
        d=google.com; s=arc-20260327;
        b=oyIV8DbxYI9+/09zjGduTinQbu2YnE/HOS4+3P8WyG9czOtIkbFumPoGpej+CShXle
         1iW90zRYA66yTOvg4Mg/dLlvEPVticPDhKG/xOutVNu0v9duFiyz12kRwzlfsQGWxEDT
         ysETdguP6SLwIKPe6sOmKNEvrEjYTgRWg3LIVfXyAFGqzKqlg4JT8Ul4WJkFh66dqHtx
         0ypo6ar2NfamjgxdF3gUqRQC29ykpwzQerq14VI+RNoPNUQuwDnrLqenVp/zMsAN45Mg
         +JmUdDzFNjJ+qgZvwqvgGNAFl9Ms3ZdBituP0bmhRXdO2dqlwsGxEFpIVDaoV9ncnQB9
         y4NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
        fh=5yJbm75f4/cDJpMkX1PDt3VsaNY5pAQL/STt0LAC1wk=;
        b=ll14z2LmSanAMI2kAcHUlycelZ8Dj9yfbR/KOZu/RGQjV44KGMxZv859pPKs9FNNyG
         8WcpinRyDq6F85IC3ojw/0IpjGnb0rcV5H9tvaJb0Ehum+BM1s90GWj+Fgt7jNiG0Nzw
         /szgAPKxKBMTXSpZVQQgIDAVJRxksH3iRzgot62/2/JoDxHF/uMVw+FX7Ku/04vi/ff1
         Q697WY4mM/9EWTcnJ2W39Es0lS7RiDc8JNW1F+B4UdUZ3S590AVZ7LtUXJd312bvO2L3
         lNuCaP/u/s8FxHDflOTEBo8+/i7m8Wj4kTqueVVwqyb5lHhAwXRDcILaQ5MpsK0eGXBc
         xeNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341267; x=1797946067; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
        b=omnnVNEmAJ5NQfyKV+sUIupHMm3iD7E51+SQ+zZGF+EigAy5i7vvt23QNEM4o/r/jD
         JHOoRW0cqqU3zGjYXiaCAe0nGESdxH6Uv+VGHOn6LyuAE/zY190bwvhE49yZKwAz/no/
         H3zO+TlL6r9bfJ1XwRXFoDI8ZQ8/nG/IVz+SWMTRW03P8qjz6i/TK8wVO1FTai7V8PoS
         DEP3ZUE2OtqqYZN9ChuwAnUsTF8iOR+X7O5PdFs5N+Hk9OmcEFg6IFpM3X/By7w1jg0m
         HquTLRexLn5u+2rQU12xFeA9ImvSdhRuHdKM8WzhK6gdlbwSjhZp/7R3OrfIhlidxhht
         5pYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341267; x=1797946067;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
        b=tf5sejwEk4tiYrJLoGOR737UIfm4q5PwvF6z58Ugw+ZUMRObRL9b4cHmix293h5+lf
         X9+monQq8lTE1RlMATHDXM+c6bCJzQAZvUmG/Dj1PEJ0BrYnMpoLEV5atPPOpMwlxJGL
         Cr6aSbezfjqxks2C9ig7gH52/KrqDG1EzXJtOa4ExUGDZQRKlNT6F9sp4A9A68DIs8sD
         tJh+ok2Ytoocwj+i5VUf9zQzgB1MHWIqWLboctIsGTkBETLFyzCVfDFMKqS4gqYCY2ij
         Mpah076R9xNdx0kHRYX8q5wBCE3cPmWdAL6YK90Fms6wNZBhcmNVUWO0oYXzNQDaWEGd
         dNlQ==
X-Forwarded-Encrypted: i=1; AL+hErHRJwJrJST86OFNImqDbFfP0+EIt0FXmJcrDOk2eFLTWDt6Sf6v0Zdz68tz0BfNuExiTbQoYG5CSpmHv2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCkgOLNukkGdXR3EBmQ+mMwmKneSd1wS+42PaBt+p5eD9QHByg
	MUQmHAmQQo3R77s3uYEKVLcbQPJOdqAI5dvQTxHzv33rqD8raVNoISNcIhGdZFofpVBYH8D9tqo
	yBM3RGqhQn1nlK2Xp8EX9jMlezVEMHlRZU0BrvALIqQ==
X-Gm-Gg: AZFdTZcfVbO7QCfokuQe0LHZXKI4OBGtPYnaljeKglUwCJRgny7ssy7htqJICr1EcgU
	GV97tFBWNCM28tNHxBMKc5t6yxJqtWF4YFZsrYwWObsJsyWqeRkDbxi2z1vRXW2EOkPM79AOqfj
	1B/yuQe8JNVPE/w0flMskDrcyaGDO+aOzyINL7Kwxu8ogLk7oa8vZoGVZ5tsUzmALRaGfGFuQKF
	QSlJY259hsfWBsTyqYUnMGOvOiGpP97PadQz9di5kOPAEfZAfoYi5dm7WtJRWT24fnBxoMPzEg0
	bQG4P0BJKBsK/qwADpdXtz8YXd6iIiWV0yqn1hG0aaGSZcFlV0pWmqj0WR0bj8+Ku22Tyy8D7nI
	VVJlB5tx3xSvZ1yBfVEgZEBgT6NCH4whbQesVA3KYcbPW3vEQfV6Kc6LbCPmLpROY9prAQ5e9Bx
	m2zASXjJUdJFSvLg==
X-Received: by 2002:a05:6402:cd83:10b0:6bc:df72:a4c3 with SMTP id
 4fb4d7f45d1cf-6c7fb25ec9amr1108986a12.43.1797341267112; Tue, 15 Dec 2026
 05:27:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-16-vincent.guittot@linaro.org> <20261215113049.GJ1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215113049.GJ1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:27:35 +0100
X-Gm-Features: Aa3M54ppKppf8gg4sAw70It5yREzT3MwO6TUyLKMdjr2eLsObzhfbSU9g7sKSos
Message-ID: <CAKfTPtAPbwNTaj-=LDq5Z2ALuFVNN+jkoDOwj+zUe4evcVqDDQ@mail.gmail.com>
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:30, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:13PM +0100, Vincent Guittot wrote:
> > When a task is alone on the CPU, it stays on CPU and can't be pushed to
> > a better CPU. In this special case, we use the tick to check and push
> > the running task on a better CPU.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
> >  1 file changed, 75 insertions(+), 2 deletions(-)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 312594284855..9599645b8cb5 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10284,6 +10284,77 @@ static inline void fair_queue_push_tasks(struct rq *rq)
> >       queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
> >  }
> >
> > +static int active_load_balance_cpu_stop(void *data);
> > +
> > +/*
> > + * See if the alone task running on the CPU should migrate on a better than
> > + * the local one.
> > + */
> > +static inline bool tick_push_task(struct task_struct *p, struct rq *rq, struct rq_flags *rf)
> > +     __must_hold(__rq_lockp(rq))
> > +{
> > +     int new_cpu, cpu = cpu_of(rq);
> > +
> > +     if (!sched_feat(PUSH_FAIR))
> > +             return false;
> > +
> > +     if (!rf)
> > +             return false;
> > +
> > +     if (WARN_ON(!p))
> > +             return false;
> > +
> > +     if (WARN_ON(!task_current_donor(rq, p)))
> > +             return false;
> > +
> > +     if (p->nr_cpus_allowed <= 1)
> > +             return false;
> > +
> > +     if (is_migration_disabled(p))
> > +             return false;
> > +
> > +     /* If there are several tasks, wait for being put back */
> > +     if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
> > +             return false;
> > +
> > +     if (!fair_check_pushable_task(rq, p))
> > +             return false;
>
> I are confused; __fair_check_pushable_task() way early in the series
> seems to already check most of what you checked above, no?

__fair_check_pushable_task() check the basic condition that prevent
from baing pushed during balance callback like being current, donor or
throttled. In the case of push during tick, the condition are not
exactly the same.

Then fair_check_pushable_task() check if it's worth trying to slect a
new cpu like beign a short eligible task or being a misfit task for
now

>
> In general; repeating this list of conditions seems like a bad thing.
