Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340627;
	b=ap8bAUZKaI2PUP3Nr2zXcgYqHtgVeHl0sF/GnkwDQPmNFQXvF70Q/IGCF2XdOfsM4oRg
	 rH6nDt+HHfRM/kRFQrLyTciEfb4QJ6dCUoXVorIYzhBap7EPkEXiNRPj7rTSLpUDzbjzz
	 4jS2nGBXbjdLenK005T8nhApetZ1ecf9nXA4OUtoatQpo7QJQfkHY7Y/QRkuHr4rLZN8Z
	 Qz6+2Y3mz51XJnp0rcN5L9nUdQDGE2OAV6sBQP1W/p0Q3a5jmYC72/kMyiwguVvoqBKfb
	 xhW4lLpm7VPg89p99Zu9abW3RsSXNQNXm1DQKYc2Dcm/DnfA7Gb62dh9cscHY8VYqig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
	b=1QbLIunk79Cq1TrUe913K4NCQzoK+AmU/QpxLaQK5b7F8HNS9QpIkPS2TEmEGttRENJi
	 wT5kyPkVX0zuJDTiKUv+JlVl0IapyngbKR3LR/8DutkUGsp62yuJEaOxfyN+MSJDxfgks
	 5zQnJKpp4Nt0IWvwVJxoVD3SFr9EdYiVeeRzBcVwMf611+MR8vYJo+go8Eea1SFQKA2gn
	 utMz/XY//IyC45FKvn39SyPbvWiUWs+cAQi0HeOeHpe+pZxwtCQgcGJhuc2v2jRUxXRu6
	 BOQWH1rt/8WIhCGeEUWdN4dCAZVK68HLzcFNLTqRuqDnjm6rTse/l1/a4wp3fMC8nPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="CaGl/gyZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BDD606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BDD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CaGl/gyZ
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso790611a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340625; cv=none;
        d=google.com; s=arc-20260327;
        b=l2uqEEyiMBbpQPcNd6WQ76RlMvlM40eH3q4kQXy95R7q/c4iXtbbWfAZX/xz4gMxE9
         ZOyGHeZLJS4SODov4oBMTnsQxpn0ks7PYvZ/KbtND+yszaQzbhtBhbJQ7NaeWNL5ZtHV
         jfcJIx8WHe4uNHBFBz9hhxUmR9IJmlQy8VIy4Zt+PgCYGwyjRAgIsVh8rSCA3m4iHhVF
         eEBPhUgiEYCH3T6Mtx88nNbf5u9ussEJXsvFd+L44gk/UisOTqLmm0IiURQSnEUyq9Ui
         Fiqxz4PJ0H1gzDPDiBXyhRYIHjReRnv0XSOhQzA5lswDFRgd2WrHHFbDQcuLvNFolcVY
         UywA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
        fh=fGlEkJHs+tpJjowN2Azubg9RltyTvMKf4ndVkom01hs=;
        b=qKRlvvY+4W6ytL7Gb1Bj9AIHKl834gSbfAjSwljNm640hTCsGaNDACKvIqC7lErt37
         09jhWQ4DrFPxzCd6VgH6b+uct+D+ybJabvj9e8CoD33+DFyyshBkbbrmazQirEnuFDC8
         vHysFNMCIF36JKDhY4ccEyjHJqrNZU002tL8+IdOosrflSm+h+mzdhgiY5NvhQNcCag4
         qXf80cOj2BuJj4q/NCTF+gXCcQEysbZ2Naz2rkbf5CP1UuG/JO9PNsXhmlB+olX2mYbH
         OcSJ7dFmNG/Xj3JLosv3JEs9k8+yWkL/hz3C7vBkAmj08l2UdkxaSGGVRK8WEHap1KqJ
         C2NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340625; x=1797945425; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
        b=CaGl/gyZxTfZwp50PYNyxf5n6925KOnVrlu3djRrwBs5gDG4zfpsOa4kO/anvWPu0z
         fXsEr04gGDS6a9f5yce24REc55xNB3z36WfcRznZrVRj8AHCQpK3Ytfa6m0cdaQXI11o
         A5ggKO9jIZqWzgO1AA95hv5+amkXoqX9qmRvAnYFFKoOY2pSmTaLdmkkZ6h9L1neyBnZ
         9T9dgg/ohwFOG1wFJouuBgZIu+dQu5I8+az4qlHmDfnLgzxJBxqeztm2VY6bkYBtYQ54
         IvAd96QlqBT88MUpBwPtgPqU7rys2d3Yjz2h5E/AJlSKLbMiJnb+fIq8SL38wPnyiWsp
         4XbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340625; x=1797945425;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
        b=CX9EaDDqoJuOailbXZq8rG2kdIrq6V2vlutemmyqESkvWCNRvspfJPJIIQLUoULvK5
         GrNgxgBKyh5tehu3D/fV017VgooCMSPscq0Q+Z/mokMA6ZyU9GiyrU+ainDK8qQ3p5dH
         cNasjCEEntCS9ADNCzKtFnZJIKR3Q1Oj7DzfvMvEyLkg8ovvF2/w7t29loeTvEMJiOfK
         I4jpkz9ijpQm9r3vu6Mb5peOHxJ3XriGM9kUcG19dtL393Kup8wbGP1jlxnQJGbdfK5j
         ZGSFMD3O6zGAU7zLerT5vE0OpHd78wPKQjnVr+/gaFL2+NTJZKoCr3VZTLE/q1EX1y0q
         NNGw==
X-Forwarded-Encrypted: i=1; AL+hErGqbnWfmmk3dXY2UMtPHj/OA/vf1Z2mtoRP5JNi549jsHJE6lb8ATDP528GQJLu2slRawACfnwLkQ6OpR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhPQN1R9nv29+ttgCTylkHxAM0rxaX5XIoDXGK8KlnKX16n0uM
	1tmMnP0cU3INlY8zECfHo/2OQ+UUhPr6ZfeRWiShjf1Amc7unU4qtJ/SZMGLhJGmAAEhw/wSp8E
	OYYLmYsWD61lCsIc1ACahfL09UbA9uTuqvn9j+REzEg==
X-Gm-Gg: AZFdTZcInd/lFjs8JkaN8/si7qq16S2qg3svZNMnP/aP1QeMut8LWPYF6jF4CTtSdv/
	qMTADpzEQbTMrqJ7F5iJsOF7Htw+DmU02cU2HIA4SCrGsGmaUn6306qc0qfS96HiXniFfDNS7G9
	bF0R3KuEI/s++wzi5lRq1uKdwMsDke4kG1MPnqi09JkM43OqfAEpmBh5cloXdBb11yIecVIT5mv
	+q+f0Vr1MGYDzx3PmQf3VxmWzZEMl4MU/CmBvlT/VCaD/7f6ZAoCRIgEzj8xKhkPo5TTgEgwOp5
	nJXW6nAGeIMpFZSieCsheZsPUv6DTmpiJPL2pU7qZf8HlFM26fHJvEiAhTvhprXhnz5J35kjEht
	OZODDO0uuiEbYDJ3LitKYzvF0hB5ZgcsGZ1BDbu+OmB/UIB3SudRDO+EPB8WHuZzM8f5tcw3y0B
	9t30ecofZByQYrOA==
X-Received: by 2002:a05:6402:84c:b0:6c5:dff7:4f2b with SMTP id
 4fb4d7f45d1cf-6c5dff75361mr4000084a12.11.1797340625266; Tue, 15 Dec 2026
 05:17:05 -0800 (PST)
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
 <20261211141119.1442608-14-vincent.guittot@linaro.org> <20261215112644.GF1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112644.GF1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:16:53 +0100
X-Gm-Features: Aa3M54qicmsWtY9j3fdeU4zqGf7vsIonkrWfDRKPfGOxgOmFjZcOLo5ChtSQHpY
Message-ID: <CAKfTPtAZSt7LE3H_Es-0pVM6LhnUuKv3+shPBrv8LAm9n=VC3w@mail.gmail.com>
Subject: Re: [PATCH 13/20 v4] sched/eevdf: Try to push short slice task on a
 better CPU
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

On Tue, 15 Dec 2026 at 12:26, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:11PM +0100, Vincent Guittot wrote:
> > When a task is put back in the runnable list, we check if we should try to
> > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > the task is preempted by another fair task.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 20 ++++++++++++++++++++
> >  1 file changed, 20 insertions(+)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index cd29f0dc9be1..94f43faefee6 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10163,8 +10163,28 @@ static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct
> >       return true;
> >  }
> >
> > +static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *p)
> > +{
> > +     struct sched_entity *pse = &p->se;
> > +     struct cfs_rq *cfs_rq = &rq->cfs;
> > +
> > +     if (cfs_rq->h_nr_runnable <= 1)
> > +             return false;
> > +
> > +     if (!entity_eligible(cfs_rq, pse))
> > +             return false;
> > +
> > +     if (pse->slice < cfs_rq_max_slice(cfs_rq))
> > +             return true;
> > +
> > +     return false;
> > +}
>
> nit:
>
>         return pse->slice < cfs_rq_max_slice(cfs_rq);

Yes

>
>
