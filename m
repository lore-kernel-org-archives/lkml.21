Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513866;
	b=3EH4UO077od/wQ0DA4bDaco0+yuoNxHkShLo2zRop5SIXXBzRBBDL+ZixmK+XB5QDnIg
	 B1ndqMLABAi7Akt5fpz9dvYsAXcgmojsw+a8rJzHoyU4q1tBDbp/4ddb/q3M8/8VKmcO2
	 k/SF5pfRHVMoRU+NVYJJddlgi6LKgzyIXQcNbQ4RZHQ3sGffwa/AX0zzp96pGg0uo+MLn
	 4e/m6nmmke0zOQ0NasE58ha6FnFJkhDaGWDgfqJKMvwYOldYXeDEY/YWDVJtggODCMFmx
	 gXauZFG4lO1I9SG+J4MYO2jRAfuWcfAsMXMiMkI4XwBsw3PTSqo2+GyAXH/A5bODXtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
	b=Y2qNMv35yTV++H8byhgIbDnaTloYHf7/+JL5NAr7ub7ZoI03Ed9hG43uiZgaL4STW1Nr
	 qCwyY6SHKE8dkFZuZqWcnMqd+ZGvb0TfVwzijhtKx0UtiwWFU8u2CIgVbj6IgSAdKcrWg
	 qaoRMVhgI2xz1/8FjWJss051ijnIatd5QTNEjsagaGFM/PYVICo4m/T+HgIm4NT81tqab
	 W5MFGqQy+R64c8b8VR2b7X+hPASbM8cXY1QVXMUUsdiMvDcFE1yqa1MYZxhtUkJq4zijs
	 MOopKpMmSkWdnf+C+477LJC7A+4Uu9dOrnUDAETPZnLWSnz9sCqvTH+vfFdMLS3XwhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cbHswNRx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AACB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AACB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cbHswNRx
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so824175a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:24:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513864; cv=none;
        d=google.com; s=arc-20260327;
        b=FIe7wXFvBb2eyEeB2DOu1Tis8SSN+iC4Cqbd6g4dApP5mJ6KGK0YTC70VGEXqDgqZ2
         n0LeK7XE9NiwC07g2Nf7fYuoSupk1F2wrGsWtsAyVtUWfWDYttPK8meXppB1kep9isKa
         cExQBnYNQq0V6TZtd/Wio7iWJRe0aIICqrAmho+yIdbIAVFRc1R6CUmKxm8j55quozEP
         +p3wyxV293ASHLVgjoPHJaD3M4XhwFvPXdmGWqEXctHyP0UHkFoINRawj1T6bBdwzK67
         wnkTW3CQ1iRTMe9yUKgUIVW306vbBaoGd026XmwW2ud7n5CrChaYbHJ94WlhMjhOjWFZ
         vpdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
        fh=IriHNbsyWzCZfxIoMUaUBlHFNZADdQy86sxC/uRB9pE=;
        b=fwrNl86AXRkBvGgGL52Cu/735k/T1BHrflD4Mzbi7pALi/FnlXxsOt8faT9UYiMnaO
         Pm/8r+0Evii2ooK0pxH1Pp/DwbdJFWzoUT7kfEeB1fPFbXrqy2OOBEEN0vgvA0+eQZrr
         VvXVqSCxXV3cGQLTlH1ntewmVOLDaVDhKK0ZaMj5tTLfD6XVYPUa/beLCva5UDRTe+vi
         ZbTaXq8Ree7ad2fHpmuFizp+vWqZ8nL6z6qLhQz1s9Hu704ONLxJxb/uLt5SEKyVMT6U
         wfTHHnuu40SaYiYUVxsgLfs/SeKSfZIdk2gJ9lDiVzvLkq8XlvpWLkYYKA1Bc1mJfQNO
         QZPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797513864; x=1798118664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
        b=cbHswNRxLE7O6+3F8+EeyeGf3frl6zKSzmvQXGT3WnzT/8j4JhwiyeATbn0gyrO1gQ
         bb0d0s4bRXzCC8oc6ublZ82yJoyPlrmHkiaPCmJURHqf0IBLi68PJ/LW/DuaPM5mSGNy
         /29ED7wE1XgVBgfoIvjoDnI2nc6YiXBCeexz3Mr4lVvkJYxZHV8kFpW0zjYIQ6Lc8+YG
         TSXKPZ8CJmgpxv/CdgC7O/1Qp5peeA6jV1RjXVEj7hx/BAJ+A+gwN7thZT+ZJWJodvxX
         7IiFLXyC3wuPva9EwvyYR3GkGsLuq3R5NcWSokbdXskQ4j7NEA74HRwhATGsyAQtCwup
         d+Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513864; x=1798118664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
        b=g7hUoJ9Bcd8sL1CrchP1FhbjASE8Ik8zudiTKNyfe8BpuXvlat5TTxDmyELWf7iO1P
         LB7O5aMmhBN+ihsRV5QMdLvLfDJRtE5jrn7KVzmo1Ky4j8NeveP20gEguSwOtF8UNiE2
         3TNm5d508xUoM3fbTXqHzYQgjof3EY1LRcg1UQFqrtjKCaNmTYkTWllZGEWsjfxgR9fh
         zLHPaXZahvstxuJhK5v8XFqAGD+UdXAyANCB/EHDBBvK/QqapqX/VAh0rW7fgNeOeKqB
         5hmjGPtbOGKUMyJbcx8YGqWTyTPY7+jz1H24PQwX8HB43KQgsmo7wsuK/g042CApffk1
         4BCA==
X-Forwarded-Encrypted: i=1; AL+hErE9vMYUf9Go8hAsh1kDXVC1Brv38XuNvrz45xqUxS7h/Tk1nPkxaumkUU9eOmHMEj0cF+41qn52Ts4l1Pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSZQTBAi2rRXw8ebjPksD3HX7oavqYxTGHSXU2vKbfy8uAzj+p
	WLTvF+BJSGDJWshcGXXEMlxr0hNCdKYXo8XYhIOdDLZfkmNNHAP/5S4opbYT9r2YIbR+jr+xufS
	Z6XWmNuQ+TsC6i7L/LCj4ErIMtWg7YTvvN4W4sb+eBA==
X-Gm-Gg: AZFdTZfurIZ9qa4CWL9QBOJT8GiXC5TGlJ0pensZnvlxt9PK1gZKrXmQ4h48j9tVtXU
	okHJxSfLQUlJNkkC/TnBkULSdoai4UBWmpSKAKwg8a6VLAaeZ9MdzlQcdqsJN2E4PA3pCjfW0sA
	j/s07Xqt6yQlqMHLsxC442HBS/jba/V3AetB+JqgpZReavewMnu+l+j0gq5In4gmoaFTxTYwBN7
	f7gjTyT1lOblCzssb4qH5XqaDw8g+O3yt5XgZsNk0nF5rBwjUhPJ38R4dLcuPDk2jTq6NUlWW69
	QDi+BJoGoGRw/a2rUxVe9+mhtdSgs53xhumVuDca1CInT8bSZdkwPX6cA6+yzj4JfQ2AhgnM0uv
	3W9NIbBT1NJde6uZW9efnh2SV3ThT8h0vKxTdHMd3uavsSdUWjz0loaiIaIiGIHw7i71B9LjBI+
	TxnSItXZUwO4xT3w==
X-Received: by 2002:a05:6402:13c7:b0:6c7:6604:5673 with SMTP id
 4fb4d7f45d1cf-6cb34d8fd1amr1157206a12.7.1797513863573; Thu, 17 Dec 2026
 05:24:23 -0800 (PST)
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
 <20261211141119.1442608-8-vincent.guittot@linaro.org> <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
 <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com> <7bba667d-6323-4488-ab18-966b35a0f2a9@open-hieco.net>
In-Reply-To: <7bba667d-6323-4488-ab18-966b35a0f2a9@open-hieco.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 14:24:11 +0100
X-Gm-Features: Aa3M54pYkpDHTlhqnd36pCTAASLa82EwsvmvIKagkuBecaby22qreTVVJFaKvl4
Message-ID: <CAKfTPtCg05XiyHrmRWq5RYJcmrO9Q3hYjBTYfYvmm7rJUH46BQ@mail.gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
To: Li kunyu <likunyu@open-hieco.net>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 11:27, Li kunyu <likunyu@open-hieco.net> wrote:
>
>
>
> On 12/17/2026 5:56 PM, Vincent Guittot wrote:
> > On Thu, 17 Dec 2026 at 09:22, Li kunyu <likunyu@open-hieco.net> wrote:
> >>
> >> Hi Vincent,
> >>
> >> On 12/11/2026 10:11 PM, Vincent Guittot wrote:
> >>> @@ -9096,14 +9119,14 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >>>
> >>>       for_each_cpu_wrap(cpu, cpus, target + 1) {
> >>>               if (has_idle_core) {
> >>> -                     i = select_idle_core(p, cpu, cpus, &idle_cpu);
> >>> +                     i = select_idle_core(p, cpu, cpus, &idle_cpu, &slice_cpu);
> >>>                       if ((unsigned int)i < nr_cpumask_bits)
> >>>                               return i;
> >>>
> >>>               } else {
> >>>                       if (--nr <= 0)
> >>> -                             return -1;
> >>> -                     idle_cpu = __select_idle_cpu(cpu, p);
> >>> +                             goto abort_idle_cpu;
> >>> +                     idle_cpu = __select_idle_cpu(cpu, p, &slice_cpu);
> >>>                       if ((unsigned int)idle_cpu < nr_cpumask_bits)
> >>>                               break;
> >>>               }
> >>> @@ -9112,6 +9135,10 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >>>       if (has_idle_core)
> >>>               set_idle_cores(target, false);
> >>>
> >>> +abort_idle_cpu:
> >>
> >> I'd like to share my view. When we cannot select an idle CPU, we could try using
> >> idle CPUs in the nohz mask of the LLC scheduling domain. The code is as follows:
> >
> > Accessing nohz.idle_cpus_mask is cureently costly (in particular on
> > large/numa system) that's why we don't update it at each and every
> > exit idle and why we don't use it here. Some proposals have tried to
> > split it per Numa node/LLC to reduce the overhead of accessing it. If
> > it were cheap, we would use it instead of looping through all CPUs in
> > the domain.
>
> Thank you for your reply. Next, I will check whether any patches have been
> proposed to split nohz.idle_cpus_mask by LLC scheduling domain. If feasible, I
> will implement this part in a follow-up patch.

This would be a starting point:
https://lore.kernel.org/all/20261001192849.74788-1-kprateek.nayak@amd.com/

>
> > Your proposal below add one more for_each loop which we don't want
> >
> >>
> >> +#ifdef CONFIG_NO_HZ_COMMON
> >> +       if (idle_cpu == -1) {
> >> +               int nohz_idle_cpu = 0;
> >> +               struct sched_domain *sd = highest_flag_domain(target, SD_SHARE_LLC);
> >> +               struct cpumask *nohz_cpumask;
> >> +               if (sd)
> >> +                       nohz_cpumask = sched_domain_span(sd);
> >> +               else
> >> +                       nohz_cpumask = nohz.idle_cpus_mask;
> >> +
> >> +               /* Look for idle CPUs within the LLC sched domain. */
> >> +               for_each_cpu_and(nohz_idle_cpu, nohz.idle_cpus_mask, nohz_cpumask) {
> >> +                       if (!available_idle_cpu(nohz_idle_cpu))
> >> +                               continue;
> >> +
> >> +                       if (!cpumask_test_cpu(nohz_idle_cpu, p->cpus_ptr))
> >> +                               continue;
> >> +
> >> +                       idle_cpu = nohz_idle_cpu;
> >> +                       break;
> >> +               }
> >> +       }
> >> +#endif /* CONFIG_NO_HZ_COMMON */
> >>
> >> As mentioned above, if the code performs one final idle CPU lookup in
> >> select_idle_cpu when NOHZ is supported, do you think this final attempt is
> >> necessary?
> >>
> >>> +     if (idle_cpu == -1 && !choose_sched_slice_rq(cpu_rq(target), p) && slice_cpu != -1)
> >>> +             *best = slice_cpu;
> >>> +
> >>>       return idle_cpu;
> >>>  }
> >>>
> >>
> >> --
> >> thanks,
> >> kunyu
> >>
>
> --
> thanks,
> kunyu
>
