Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341314;
	b=jb65husZxhrBa1LfXCzzq89pEgXEgDVSsKrfPSGqx4w1OThu6EFGHN47BpF3jT8Dm69Q
	 AO7gScLV+iTZqxQvk+kyjL1/XwKY/YhBhUyRx7GVAhSPKRYdAAuetzH/wOTAIQ0pwRpfE
	 Y1u1huUbCL/a4JOzd/T/1GGG2BSHogumffyFJdO8zmUq1kpg5NtWXibQtcAtcbd/q5B8c
	 T04Jdd4XKRoxgP7cOCcLB9w5latpsU1Eac+Y86C4+he6ZY6/ubg6+CMfGymHVHnvIaEw2
	 RWuebDeIBSuP5DjsEt75mXhVOy2k5rjtyaVGkTaFhX/zUxfUwqx12J74vQAPuyxb2dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
	b=wlumkMmGYTVXMWKc2zo/G+PRjpfKwB6o4eMYWOu3VeW/nNFuDlArJYsBFCyHQ071guKL
	 Bl+dRl0eUQ801YS7Z5850fVa1SCt74eSpVh30wBmnbPm4WLiC1FD295ZamQ7UKjMgSz8O
	 jG02bKKVczLxDRwnXu6KsawG9VE2B6BiE3RhnGAkV8Rf+kSaqFRghQdE1YlMr7KnjSLjj
	 6+fwBz/OC4obwx5yBNHBBZTKc26mBR1yTwdVyd3stCklGTojkv2ixPwoXL6ywKJEWGlym
	 kpSVmoH+ibCN9mvB7tv+iORlF0A61Zm5ahT25e3TC9UQyzLfTvXxxBH6gXT/NwK1csw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bxYh5ycY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8A960A2600
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8A960A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bxYh5ycY
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so701422a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:28:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341311; cv=none;
        d=google.com; s=arc-20260327;
        b=TbiHUXkf9Cn+GLH32in5pUG2oUBJ7kFOblDG6fYRTM7Ld21rg7R3rWRZprnJIyY0xI
         YzTwlUTznhscoIK8o4jItUKhUyXKJlshcmFXRXijt/+BwbgiwpQzbZdSg6oCiq0MSo8x
         4Hm3D91HVsYdL+ARlv2nE0Hgb3S3zRDeHN/lO+7HmaPV1Le3Cj8kHCs/SyDupdUmu5as
         RVUJllgNkcYWv96cUWzp6Ll1X0bTxpcc1ckdG2mech4BZW0C0yqsc2a3SkC628t+BwBJ
         uh+GJIktKViLI0a5NxUDsg0i5HtUZcF5Es3SpK1cznZ5Jfk+09jJ+VnrIllhOWdmJv/5
         RcZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
        fh=5iMu4tUzcfsBCsnoEbb3SOHt+JU+P6CqPn93G/ccB98=;
        b=sbhLFodZfDe3g8SIq0mU0mW8FFZfpRbDu3XBeX+zFuxMsEYq/bxb32FkKBZ8lBQc6p
         9i6E05NqGNVAC9HuA7uirtP4Eh+tg4kvT8zcFdvTeCzoecX6ECsSYeYHpqg8PEznJKGs
         5cwtFXThtbTU17d6ubHwkSW+4qmT633u+bCUwgSMfCnBHkLWSeLeVMW34ga11dEqxUjJ
         t0KYhLedok0puP1gJ7wPU9SOHT6fb7cDvDgMXDlp9YNRj+5UJr4GBzn0YwUeMANvRwhM
         blYcLEKlzUzQJ1jsH5GD9sl+ef5fiShcZMKpjsF8p+TmmGh9xF90CMt90+o0GbrMn5aD
         fcmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341311; x=1797946111; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
        b=bxYh5ycYMVXqBMdEi1qZrBlQDwpHfvrf+vE4WFimAw/C2lC5C8liwb9KQAuRb4AfNg
         ClcVVps9hliH0h0742nTAq14ZlMPKH0DgF3IBaGztP6mMWc+m2dOcD0l784i3LLeh4Td
         V4cGid1aF8NkD/R4xrBcXXjfks/jWi5qADShOb/MMhfzG3y0F28AgLYaiDtTzCWHcMwG
         O5ezrO5gPPgncvytrEkNIpF/Zx5VryhmhbGgoCpc9UiGrqqOCQWxmAXGhjTfRmNl14s+
         rd1AONscmGMgDIZV6p3JNJXUxcVsVu0l8+z4x4/TGZ/1SK9qJVi5NQ8chgaq9Qqu2IwI
         +CIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341311; x=1797946111;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
        b=EbqyvT6JJPcvbtMFYkowYeznINwb7/gbjGN5NDwmWkIUZSNNPMMh4zqkFtSGzh5wfE
         txGu2RCLoIApZE5P7yYGcYeS8vLsOtkK7NODOJceqarFLlHVqVG23UdVZjfco4TiyICz
         31tFQwTPj36/KI/PQadtFh6SBb+yHBK1OxMJyB879iabkpXJoVJbD744E++aE6/6txs/
         6FBZYCQOrxJVTYQ2N+toQAl7xPoug8/tf14YX0wERnvZgawHOMEt8E1YXzj0ajR/Jh7K
         VlPl81a3v32xhLXwXAwLUf205dZItrfY7hJNrqhv8eGrqgfVTUe6OyGcv6a95miXc9Fw
         W6ug==
X-Forwarded-Encrypted: i=1; AL+hErHyy12va64IgiWj7ic5AFLx+0MvzDStwSNI4Z9aKylWrS9vq8YoOr97KRphTns2kCQHMRrd6eSLMB6YYzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7/52I3niDTIqwC8ylAgm3Q+TOpmT53Z9QhGRFeBei+ymMr/HY
	/6wABPOJwJ691voheF5Fxz7xNpnj3Odp3OaGfjh8LnDgnuh1jemGlAbVkxYJvnOVjmkY+xaUH7+
	U4Ibq116DOBQCLN04QbL3B6z609hRq5dno8B4tGbYqA==
X-Gm-Gg: AZFdTZdu13gPJNXxTdGgmMC8/HI2zkwtvrsUlBXD0c8WYfOoM6PVKQ1oFJIV82zHjce
	pycCO4JDc4g3MrSxh6SU21F/c+1cfy+sZnkoT/UqlEaOc4d03CTQbwcXW0qmVWCqrbL/1QarFbj
	Jgv2A18Ur9rHb6/5o8wZltQ0l6eHdk47TVO6YVgbBdA9SuNh2G+lcOxAlgXKhpbvr+GGRrvwNjJ
	ROl2HVZ5Q4D6jiX2CZua5ulbq4L+TpJGttdA53hpJv+KA2xrHo7Jzo5shT10B+v/i0RXUmPBEcy
	Ayb0i9Qh8roBgh4AceS/VSxYZ1A9JNt7+B70KjO/vSkx7OauXx/69isJqfLiXfnQbhU6DmLQzzU
	PbLBZ/TrtyJcStPlsZ2BByhxcU9IhWvtLyAnQ2bo/yzoF09md9M9OQOAz7bHCXaGIieNuB6rSSz
	WbkyziXBA38/12Bg==
X-Received: by 2002:a05:6402:460f:20b0:6ba:b1fd:6e6e with SMTP id
 4fb4d7f45d1cf-6c7fa5c3843mr1289415a12.31.1797341311277; Tue, 15 Dec 2026
 05:28:31 -0800 (PST)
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
 <20261211141119.1442608-16-vincent.guittot@linaro.org> <20261215113227.GK1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215113227.GK1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:28:18 +0100
X-Gm-Features: Aa3M54oVt9fUSOtg3e7hb8QLMzeiVvkikqMslRxYTicz4WfOIlUWsp0WU0_rer4
Message-ID: <CAKfTPtAA=uYfHDGc9PUNWUZ_wVoFA+t56vFG-esdn90EiNOO9Q@mail.gmail.com>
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

On Tue, 15 Dec 2026 at 12:32, Peter Zijlstra <peterz@infradead.org> wrote:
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
>
> > +     /*
> > +      * ->active_balance synchronizes accesses to
> > +      * ->active_balance_work.  Once set, it's cleared
> > +      * only after active load balance is finished.
> > +      */
> > +     if (!rq->active_balance) {
> > +             rq->active_balance = 1;
> > +             rq->push_cpu = new_cpu;
> > +     } else {
> > +             return false;
> > +     }
> > +
> > +     preempt_disable();
> > +     rq_unpin_lock(rq, rf);
> > +     raw_spin_rq_unlock(rq);
> > +     stop_one_cpu_nowait(cpu,
> > +                         active_load_balance_cpu_stop, rq,
> > +                         &rq->active_balance_work);
> > +     preempt_enable();
> > +     raw_spin_rq_lock(rq);
> > +     rq_repin_lock(rq, rf);
> > +
> > +     return true;
> > +}
>
> This; you're doing active balance. But we already have active balance.
> Why do it again?

We don't wan to wait for periodic load balance
