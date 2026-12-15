Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340561;
	b=2IFpx2coYfR4iZ6PLqwP+oe9tfXZZbkIv+h+7qDQqtL6N1o083nN+InGurTkYp7LjXZ9
	 VNohdD4qGV1oAKFcbTrVMyaQckKLTh0EszQMeCW6/MgLzQmTKejvEC/YfqeKmsZCYavn2
	 VSCE7GwlFUcfBFwiFQeKjNGSscgZrKf1bbSycW051BvL6ZxzR0x6Wq/RCYndrZz0lgrP+
	 qverqID44r/4YH8+KkVy718Qi00M4aZeOMY7xcQRftgPJAp9rBOdIh+TeT9O9cX/0spQC
	 qlcTFQ+XEV0o5JlOfTXjh2bEX73sPNIuaNfwfeUPUmxEJr0M+LRowyagTKk5rZpZYEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
	b=maIsT1AxjEtniR5ffckRBeonNXQ1hqZf7gDDMxxXzl9Ov953J7JUKGt6Q6ZUD9cLLQAa
	 U+vxyBrpFQpnlTmvJBuUVbD+TLe1Y1O44B2igMqRHVobcs+blRtoPAooG0sq6Enj8L1pa
	 sHHfT/KdrpHapMaO5F016yhMUNBMToy4DB3rBe5oo9ENA0uFPvw2fTfFs9n6iZtArg9bK
	 U83gMwRGprXGSGPI/pVOdIBY79Hu64E4nT7kq1wL4aS9uwfbL7TeOY8ZHfxeOAaks1rHr
	 8gntUPLz+T1FUcRkY6D9D4pGYq/Ubieip3i5mr+ojTcSlohvVN881pBN+23L0VOaHRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TSsscwz5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A534C606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A534C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TSsscwz5
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so994342a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:16:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340559; cv=none;
        d=google.com; s=arc-20260327;
        b=jvT8R3S4CFz3vOpInZqGYwELL+fKKCfq7UMzcdTEtmRFot/wNASI9Ptyu9+4pMC5Oe
         I5nTBS0mAXLDEEvDMrjC7/p9pFlSSg0Z0hxoe4d0vXStQivLXbKbCqqQxqohPhFxhKZF
         6AM3nwID+hf64gbG9LPSggkORNIVG4K72kJuPVU7MI62uM7Ali03zk5khjQI8WXnNTqq
         cLGbFlz6RzZREBXSx73ERFcfHAQ/FyhJhdvrTXmko2MktkSJ36PxNMBUKDzwxuhGcz19
         Ol3w0iI2018lx2wKOIhMClg1T87h83i2pn+b5oagZuyspGSAmWEotx0u7ZqzkCVqKRAK
         TQcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
        fh=93Xo5YZI9yhFP4vpbOU7xucWjRiWfdgiu+xI0JfAJjA=;
        b=r7orEo96vCAuLSqQ4X1AzoSLAs8v+EZlydHbjCVMozyoM8gRy6djvDqtR25LsXHh3I
         u+Y53NkH9VIkB5f0uUwbTPDTTzmWUjMqVpTIC1uNFN1asj8gVBliQUVIgPvHlWgE8IWK
         PjYdndtcoMb3/xLJv6cdRk/mXh02Mh3pnDr/TOS6RCFp6y+fdzFvN/G54VVqWdPMWAEN
         591iOCBsCRSzsOlI1R/y1vNjnvvQJJ61zGqHt5DZOOEZfmjcmfMJCPcxjN0mGmb6aGLT
         30ViPLN01XWA3WvscG709qpuo/wBa3ZfhaRmpRV3sx5oZlBpyZrf1E2LUrfuuIt/I4EK
         ddsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340559; x=1797945359; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
        b=TSsscwz5vRD8m7mc1tHyF6sgZoOjqYd9xExMKkrh7M2cdfd+Gg6dDUqNNWOjcnd37R
         9kwqbf60J6f7xxlqSDTbH6XHY891i1KCOHa6O4RriM6mBrMacPtkWSj7MlCzEhfjKrZT
         piUYd5Vmb+Pw0raFVp0YK6uOtAIJsHcHwWiBNNMWr4AtuhOFQGk6VoXeBaVIzJ9nQ/6/
         G1hovXOw+l062JsByORimBLqSsUKckbkEM07wkNo+sj2ZUWmLHLks44Zf6ugogRpWH6b
         b4pm0f6wIv+HXT+4Shu6rNd2qeMXAVwUwQ2ziuQYGMQc//Yo5iDyV0pnHBQM0L9kGnYm
         qAeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340559; x=1797945359;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
        b=bJ4VombKQfX7PEFMVTAb8nHzyA0aBC8sMOTwlSxMDa0IrpCTNh9xTacllduNQp/28v
         VQ/F93GnosPi3QubOcs1lGEf426rK3bonEiLVzUSMjnGIVCsmTitCPI/VM9rnETusAAt
         wX17sYQszJy0UwdIFQkODUY6DFe403sDOv72+ilgKHV0IhW29jhf9alzovvBlbUOfCG1
         KJLBWUXTqEE+Awq0btwjpFW6ORhrtze/oKHnN2LtzLrBZJSIBYjXyMS9tD9G/EC2AkaM
         JvmCDZyeisxAIVLrc+YfMTQ33NIk63uK/yTCXvVV9MBgInhyLV2wuKkwijZC/cOM4Uop
         dSaw==
X-Forwarded-Encrypted: i=1; AL+hErE5ac28kzrdAYTTQ6uzw82mClBl+Fu4ZrmJV7bVK7euaRWfZ7n4pJ17shABj/0cn8xz2lQOlFohVL7f2Uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uErtIU6PgR5XQW0VSK72WIns+9sx8vdlfTPk0NzLh68hC5dz1nT
	TT7glkrNKKM5FKS+Qke8K1kUPW2gQdEWLkHhsqoWFmcLsD/m9jNtq9jNFLlzHlADwkAFhxQt4tF
	hCTiC3lHu7gLQC8HECuQ5kWjQnFOryTX+CM3RyEM26g==
X-Gm-Gg: AZFdTZfVZzfVchZ6vDqG1hNRA/Rf+x+TtfqV9E2KFpD4h1O5DLF/ZtWn2YUI0KjPDxr
	e71n9Rji8bnpk4hCMA+wgEkIZffgaqgWTyGu62qJ7iUuwKX1/oaJSFH5jXv11qXHMRLyMGqmr9k
	i4sGnbSbM4uDvCX5eImXV2Iwy290cKTlYIHG28VAMWrh2TN5YFFPWGPLa0k+wYtcEgV3kLzkpec
	zGWBi5A86Bx3dniW3hZs2hX3yLVP/YAgX4CbspC2X9YstyH15yknh7wog1nCA4bFMq9Sfo18ZEq
	fG5Aj4YKt6kUEo6AbmPmynvXrck2g6/3DP5uXCYOZt1Wfou2h9SLHmdxjhWxM+dz+SnznltzC36
	fCxsAnV/7cfhrIWXO+xLcBWLjeCmHt4gXsoHLm/X1/KPKJsxIRjp4CwPm+G47kfoGxVQLIx5J43
	y+
X-Received: by 2002:a05:6402:cd94:20b0:6ba:5993:cec5 with SMTP id
 4fb4d7f45d1cf-6c7fa5c4967mr1002900a12.35.1797340558175; Tue, 15 Dec 2026
 05:15:58 -0800 (PST)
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
 <20261211141119.1442608-12-vincent.guittot@linaro.org> <20261215112231.GD1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112231.GD1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:15:46 +0100
X-Gm-Features: Aa3M54rVMzMTCbxJRVZQr2lhpY6mqNbbFBWmciRs8-2irB-adZsUr6eOjE3G6L0
Message-ID: <CAKfTPtDc-OG8whvyGx75e-DNO9k7uwaLQrWpVSoLV2SWPSr=Bw@mail.gmail.com>
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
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

On Tue, 15 Dec 2026 at 12:22, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:09PM +0100, Vincent Guittot wrote:
>
> > +/*
> > + * See if the non running fair tasks on this rq can be sent on other CPUs
> > + * that fits better with their profile.
> > + */
> > +static void fair_push_task(struct rq *rq, struct task_struct *next_task)
> > +     __must_hold(__rq_lockp(rq))
> > +{
> > +     int prev_cpu, new_cpu;
> > +     struct rq_flags rf;
> > +     struct rq *cur_rq;
> > +
> > +     /* We might release rq lock */
> > +     get_task_struct(next_task);
> > +
> > +     prev_cpu = rq->cpu;
> > +
> > +     /*
> > +      * We need to release rq lock and take both task and rq w/o
> > +      * triggering a deadlock.
> > +      */
> > +     raw_spin_rq_unlock(rq);
>
> Why exactly is this? Is this because of select_task_rq() doing
> lockdep_assert_held(&p->pi_lock) ?

Yes

>
> That is more an encoding of sufficient (for the usage sites of the time)
> rather than the full requirement. As the comment alludes to, what we
> want is ->cpus_ptr to be stable. And that is when 'p->pi_lock ||
> rq->lock'. Lockdep just sucks at expressing that.

Ok, I will update

>
>         lockdep_assert(lockdep_is_held(&p->pi_lock) ||
>                        lockdep_is_held(__rq_lockp(rq)));
>
> As we have in set_task_cpu(). We could make a nice helper of that I
> suppose.
>
> > +
> > +     cur_rq = task_rq_lock(next_task, &rf);
> > +
> > +     /* Task already migrated */
> > +     if (cur_rq->cpu != prev_cpu)
> > +             goto skip_push;
> > +
> > +     new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
> > +
> > +     /* Task doesn't need to migrate */
> > +     if (new_cpu == prev_cpu)
> > +             goto skip_push;
> > +
> > +     update_rq_clock(cur_rq);
> > +     cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
> > +
> > +skip_push:
> > +     task_rq_unlock(cur_rq, next_task, &rf);
> > +
> > +     /* Restore rq state */
> > +     raw_spin_rq_lock(rq);
> > +     put_task_struct(next_task);
> > +}
