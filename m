Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341466;
	b=Qy4ANfy7NaIyPiYoWkWQr00CxIggy9gQ+LcjmyY27Ec71rahnbxJpPL7f5zSj5Wt7GCq
	 YBdf8MYtrGQYbifaaHZeDjC9w60pedkIe+1aoJr2ToPcobp3MTjedVCNofh5s9XOpQjoK
	 l8xG8otN/8NP9bh1UFvSULTP5YwW1rlnyOVmWE1sm3AvDa8CNFgeGmD5X9Caj01UrroRX
	 kvhx7TE26ngXQ5MF3ElST7eqWYks500SDdTN3kf49BlR6FP44R8mbuHe4QubOrEB8p8Lz
	 scWUrrkM91szo8bSEChdBx/pJksSbCvqWWGBiF4iK1oZsQg6b3iXKbYhUsw5WtQ+n0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
	b=ZqyHXVzRSs8VI6ogS0h/HZzLB82r7HgwJlhtbboSbDq5szAGE1ZMk9+V9KHypwitHxZI
	 8MgXYzkV0hEFHENV6b0kMf27/cUyKN6FMY6zwM5EWOqdlmvzYSYz6aOPnj8PY8UwOxhp1
	 FMrQLzj1Jxk6j487PF1/eghJMMusvtYe+u5W4PE76rqMPVhaeX06/JFwTmQx40pCMzeJy
	 TLvR2js9Qbw2B74neQ3lj1R2pZkTSmvgzMPprLTR4mt6Vs2CcOdXBjz7MUifeaHQIRbrn
	 f4+fqstIlPDi4NfXXFEJ5QKeJDsR0hoJf0Ge885twvkGN+mCUm3/hP9OJg68lkYQNeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CIkMbOGK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7EB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CIkMbOGK
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so847018a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341465; cv=none;
        d=google.com; s=arc-20260327;
        b=WmfN7IXKAfnHXOIm041QPza0FDalZTfWTnPExT4Uh5e9kT68qzBlk9I+2LXoZ5qipY
         pWOCPjDKUhIe0c0Qb9hKWLVHELzJJbAmtFvxmjW+QFYDCQy8lUVMXQQqJ9w5u4ft6Itw
         NnKdb5CnwLVQLztYeCLiQek/fZQ/qfnS2axP6o5i8b1cpV01l8eHNUO2xwFLXwXM/uGC
         OmDztNj1LqD2ghdHSGZtf3CZBOJ1XwUSXV/AKr6cwY27OyapHRxpy6HDeqlGd3TL+bVh
         8r9b2Nze874E1jqJWN5IITKZgNvVzr6Ekh73FbgY0f43vqqKbgI/+KN8c1J5y1Tns8ic
         +MZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
        fh=1Wn3j3c9P4h9dYoTh2vm/snMBjwYarIa3mEK64MSCr8=;
        b=TVVllKBAIXTGdVkKijKcoflF/Bi+XlAwM9jGJdoJOF3CwlHShKA9rDg0iV06CwfMTn
         +bjCtGHjrKOQe4Ykuf8dpu+1JuC9PrsfPJz/IYfxAiaeQ1U4hN8U1jI9T80cZtB1/MKE
         24p44Su5Mq+rBoFTM75H09SzQNpatVtjlHWMyJnVhmQNO95p+uY2zKUfMpSigVsi1FBM
         gR/xIlCo4zwLlzsVBuhEQcPNmF5uIFfqBfzever9HLjc8B2+EumSy10UTbUqxVxQooer
         7Ely93EDsPvzE6tFgs8yiKg8YWTVD9ePJ+RNEpKJwaBbP5hahkzsZ3cRNRHSwKIOOS9L
         JXtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341465; x=1797946265; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
        b=CIkMbOGKbZhOA77pkg54Sd9EkX7wnEoBpYS0YsAljQQ9bAEn8lf6HhX63FYkzMszop
         zxTLbp8XFyB9/mQpKbCpjKqOifVNmZmybqx1RjBvzN7iRshOcmkcAglPeFdE9acW7nGj
         FSx/U31czDvFHy1WLmm3EQNNLJlsniHpfpm7uJY8Rs+IJdfD/RkhqCRU7ryk+zOtJizK
         v5MvK4Dpp4f5BUOJGkYV8Ivu/VLwTiL2IF8YNEs+9hQpnBml3hAHWpfB9yW4SKFkOWMT
         zrwELg0GQcq+o6InIh5uZbeIjXKr8ZIsqPZd6q2TjKWk2LnmX2XGT1XXQcHHUrILrK+8
         qpng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341465; x=1797946265;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
        b=LzWvhr/439pzmZgBFkNdt+Lw3eI0BTJz+mX33eNlmc58fZOo87opoVqLKfdkfPda3R
         efrj+7dwFxx7u0pw/CFvJV0Q4HjzeWtU47eArxRdFnsMcoQYUYlI+DHVi7PqTzdHBJzo
         UmPwKpQEnBQbS9dq4FUA9QPtE1tGflEqcqIe52aJOMEP76AZfiy5JId0wc9ILXHv4JWI
         smire5MqCZSZTl+BER1+IHRxtIPHDubF/NQfKXvViJtAzSrSxC1ejA2nh9tlCmdOj/5E
         CgFno5THzw1738KJS6Wo6q6JckopHUTmUe3FzEkjQUseHHkqqhJJzsmMlhKcLuTyt8yx
         wpxA==
X-Forwarded-Encrypted: i=1; AL+hErGej6PXcED2OAkH5ICPnRHuU9IxX9bh1xJT7kNi22c62mRBZxttU/nveAs4r/FAbvXpHL49HBHDIr+TayM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz20MtQ04XF02MEW2JG8T3gxM8dSmYfTo8N/Y5wzL1Fhb5H87a
	JN74wf/aW8Lx89TSox9h5m+xkf9Bf7DFXKBOETUhzilvFmv4PsguqBbf25IBGfPmQ0vVmgS1uQ2
	y9+GBBlf/Xq1ais/+G+8N1KUKUdQmL0IwPNpY14zNlg==
X-Gm-Gg: AZFdTZfRio8J3kpMwSm1m+Lp5Q1dgR4K5RKlRvocFaa5/RQdHhFhB7sSztM5AqUnmvi
	R7Z8EFECqvjiEc0GuBL2n0ZVr1m+SKa28TasKz3EGscRTxckNorqHmAvW05Nr7k5MHKFRZrPd9H
	k16PzPqv+Ng0l0oFZjgSG57j0l29yZ+pPm7SFeOmObjpF655hRJZzEmx5+Ubu65zN0sGI52dfcO
	Tfwb5ItrGKJLIIwCgjRW8ddH8rIMC6nz3gTOtzO21YqT7P5hFGXIZjXj/S8wMh7gx3C35aF0j5X
	w90zday+IH0oHX7ys87KL/4sLkYxsvn3se3fMQKlwTwH0QEcL6ThJw2nheJZCeMOx7NVKKSYl36
	kLXBVXvB2m8VDfd9d27jMlTH6hFnsKyg6RSVKnzakXecqoL31txKTct5cXgKt/BJcJa2LGalcKT
	GJnwjiC74RP9aIEEg=
X-Received: by 2002:a05:6402:42ca:b0:6bc:ab23:6fb0 with SMTP id
 4fb4d7f45d1cf-6c7f9ec1d1dmr1464505a12.11.1797341464285; Tue, 15 Dec 2026
 05:31:04 -0800 (PST)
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
 <20261211141119.1442608-17-vincent.guittot@linaro.org> <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:30:49 +0100
X-Gm-Features: Aa3M54qhuChX2yTUu49v6XWjctvpi5vpmgj5aMQ-aSsxqsC0Zv-cf78rCev-lO4
Message-ID: <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com>
Subject: Re: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a better CPU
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

On Tue, 15 Dec 2026 at 13:44, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
> > When a task is put back in the runnable list, we check if we should try to
> > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > the task is preempted by another fair task.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 17 +++++++++++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 9599645b8cb5..1272226c7c3e 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
> >       return false;
> >  }
> >
> > +static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
> > +{
> > +     int cpu = cpu_of(rq);
> > +
> > +     if (!sched_asym_cpucap_active())
> > +             return false;
> > +
> > +     if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
> > +         !task_fits_cpu(p, cpu))
> > +             return true;
> > +
> > +     return false;
> > +}
>
> Ah, this is misfit stuff. But doesn't this wholly duplicate the the
> existing misfit thing?

It's faster than the current misfit because it doesn't need to wait
for a periodic load balance and it prevents cpu from being set to
overutilized. We might even consider that the one in periodic load
balance would be not needed anymore but we are not yet there
