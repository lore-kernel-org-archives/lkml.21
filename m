Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340260;
	b=O1TeW3zPW99f8aPtocWZ/+gEGUjRIsosjMeHx4FyncGhVdPt/PWtigXI/nmaPazQb5H/
	 hGeXkFJyLxgQ3K4/iluhcEGldvHBHit918q7nIro2dnm73dIP3ujBdqAYy/Jw2XHYV4PX
	 8dAU6bOZA+D+TGqwaw4jIyHgIvGx8PZUAmeAFTN0OE4AY2bHV6+VHLbJrC3LzK+gCpI7B
	 o+dqdvDjxtLt5/HyuekHUmWOzcJAja9FuXzaMK8PWRXE33w302PmrE7+xcTBd4IWSiiRv
	 oK3reNcsYaay96oJ7MwjlXLBratSmdloXxIcK2nYAI4vXtm69Upthp3JtMALDjPNaVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
	b=cwGQAO2nQXHsh+A7S+b5ozXuT4y8JE4JOEuLQ7TBbvUjul1yAcDTE2qr0J2stFaLnpEd
	 Z+ADP9mOScqkRDyeeO/M9SnvLGiel5vKJTeu9Yc1+L7svPGpa5z9lYbbFX5uYZE+UOd/h
	 5nAB1LASjYDArSj2aE0FOzIDP1vzhzWayT7A8knitpmAmK4e+cIG29sl+4TMb6s/KueBq
	 BrJ0F8+xZCrdMGNzV4vxEF65k5zIQvshSPK96fThrc0eMdWj463+3GOn6irNgc0iQx64a
	 Xa8KrdO+lAponr224SSkOj9lhAvtU8gAVYVYSnmzXhmLlbF63kF84OVuOsjoMi0Cehw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hn2JceD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6A7606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hn2JceD7
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso710670a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340258; cv=none;
        d=google.com; s=arc-20260327;
        b=BavW+T+YoJhWcBpLgD2A2XeTBZxrOFi3cRR06RmDXqGzrbd1VWhbpNZY8dB8TxPJkl
         y35Jf4jadV22QNfG/NvJAg16AFosGS2ZsNdqR8s8gTSsjo9BZkLMHHI6H9qZkI3zBDIg
         EyOkUK3pSk9PrYjF/ZpHeuUYaeOQ6MkGL/1dcrWn0Vhn7M2By8DSD6Du5m0NBO3xwK33
         XfmnxdT0Wgcz2zlMZWbi3FEWPwGLKp+P2CRtprPutAY5wfzEqIRHkoVgC+Umw+4yoBti
         UCjDRnzDocTvymfSJj4VlmN0lfd0bH8Ixsr/ZEBE8tmnGq424cyNkm95xt7zTksL3cs+
         breg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
        fh=yk3EnhSN4h6YLTzBpQVnZu9NguDouhTdcLW/YIzYbIo=;
        b=BmgQ8BHZR39StSH7BnABTwbiWZ8C+pMdqCIFxmMrRBYINthznDxLIfryUdYKgfWrht
         eUemxuXvLWsHY6VIM7Muf1TkG+X0xoeZjs0qw7t82I8S217pqKAXgIW6vnbKFgZQ7Pc5
         SrddLlP4y8tvLaOGI36u7cX9UOwC8rVH3q/Mg7GV4Ng6eKd6zho1UNZZGWivLi1VHlBK
         nDPrsMxzpadpHcgM+HMp9VAd8HuXQ5EkGjVUWjIcQoCV4y9m04mxvmB7Zify5HU+TTkz
         bcKGVGAl//KnU2/TRsT56DZKlOaLb8Ti8ItpxIbOjVgM3AHNclQWguFbvoQslFo77Zoi
         zaNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340258; x=1797945058; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
        b=hn2JceD7nCAomNBM2sJAGJElwJKty+GihyqFTWunjZCI2z4PTCsFeYhQbdTPx2gzoO
         1l3aN9Fm7SuQEhGKYlHB2zY64BoFzP1ni3+R/NO/qFhWjlbte+lNVN1qngU6z8tbHXuM
         6XVMjLfih6ch1d7PpVVLRn+izg0hBS4A8CEaUNYqdc5Klk7Th4xEK2lpSm/vA92aCVAq
         YaCHCAplQjscdcUDDZbZsBDPJQLuwMmXa3mX2EYYRj0uc+mQ0vCuwdeBkdMlEGdU13Iq
         yF/278cdbH2bNTX7alA96fSNKoBFjmYCDjQ2LM3zHTyAYmMWhMzTa9YB2yNj7UmZGAJH
         FGQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340258; x=1797945058;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
        b=m5vdBr0mpbDkIeCudsecVDncbnw3ywM+w+e5NwE0FNgByUkzBXvZ6GWcTQ0Xij24gl
         tTwjpaZSpAZvHtMZmX2K08FVU6juPE2yzf4AKHm+NARt9dfbiOQz557BWglgtB/tz96W
         YwDz/4jmzDRbRM3JNcx4LOsqYZZ5p8zb5WbsAEkWyDOEDjLQF4N+hK0BKweOrszJp7yc
         lRJ31tvHEMal6bpHRIdzfFn9TJKQD4EOFOJ38D0x9vHYkhGnipNa7S+cQzaTWnqq2rcP
         kB/+GFmVj2k/3eShf3+8CMVNf8L9+YuvHtq8Bu1rrRmvdVhZ3GqntYelDKyFvfI+EKBq
         yXdQ==
X-Forwarded-Encrypted: i=1; AL+hErHJn+a3VPJF9sQZGqA70hMWju+2IcepSd5qyNOzq6buYwPQlxV15BeQVhuaH7d/cgKFMYZvkfau6qzYWdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTIrqTL41DoaQXKng+I7/VKmdV/k8/VpuVh2ZnbNkqDPs/1qew
	MA3hQR5eCyE+5r6ievJYh4RB1sJ2yKhgW63xphuzLmGqW3xm0lQEXk1ByIae53zUvd+kwZUi5OF
	ASSxTSwwc/0qjCdr94d3Lrk3WjOZyecn8jH+Bx7jqxQ==
X-Gm-Gg: AZFdTZeyuf5KM732UEqmkNNDHRcTuWpDX6d9qJT8hmM5+WnQTVn4XFFPdb6vZebADwX
	/QKidHFW94L5Mg2Fje2AActjK0GFoPTT8ndOHf2g8YcfWLu2Thk6oMY7fmI/wVkRhjlxsSqsVs9
	+VHiJE4a2/J0Z5QZ7tH8MBpIn/ozXDQytJ1D9ijKUiqXy1sBY4u4gfUZHzJk+jbBkE016++YKhO
	cPyekNvYfMqk7zh4ykUAiWx1STTG+bSFfjiK0LIVOmgDvTdeGvKAgiLUiquF4ps5Mzl2F3/iHfy
	iUeo/MnVtFV2tY/tn3zrbTeBvH4qNkOyR9aLZh8Y4Y6UK65of5bErfc3+a+C3OSEPhrRAc/ir7y
	xV1KUJzyladsvuCk7SidzmVFxeMizJHbRoOIPlP1Iecap/rmpp+bLYsSmVU0em8z1ldZO21HUkG
	uDPz8Bvk6xMgjmGg==
X-Received: by 2002:a05:6402:4594:b0:6b6:eefc:ae7a with SMTP id
 4fb4d7f45d1cf-6c3c214d658mr5066617a12.4.1797340258371; Tue, 15 Dec 2026
 05:10:58 -0800 (PST)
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
 <20261211141119.1442608-12-vincent.guittot@linaro.org> <20261215111355.GC1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215111355.GC1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:10:44 +0100
X-Gm-Features: Aa3M54r8mZkk75HniZjC0FXpIXDLAo1oXXejp17UdZGaPQEp1UTlXrLCZsqOeFg
Message-ID: <CAKfTPtDba_LTWPBSuE0LkvS=-BYqw=kgVnZtsT5J7impbbaqWA@mail.gmail.com>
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

On Tue, 15 Dec 2026 at 12:13, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:09PM +0100, Vincent Guittot wrote:
>
> > +static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct *p)
> > +{
> > +     if (!task_is_runnable(p))
> > +             return false;
> > +
> > +     if (p->nr_cpus_allowed <= 1)
> > +             return false;
> > +
> > +     if (is_migration_disabled(p))
> > +             return false;
> > +
> > +     if (task_is_blocked(p))
> > +             return false;
> > +
> > +     if (task_is_throttled(p))
> > +             return false;
> > +
> > +     if (task_current_donor(rq, p))
> > +             return false;
> > +
> > +     if (task_current(rq, p))
> > +             return false;
> > +
> > +     return true;
> > +}
>
> Still think something like so on top makes sense.

Yes, will add it

>
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -4675,7 +4675,8 @@ account_task_enqueue(struct rq *rq, stru
>
>         account_numa_enqueue(rq, p);
>         account_llc_enqueue(rq, p);
> -       list_add(&se->group_node, &rq->cfs_tasks);
> +       if (p->nr_cpus_allowed > 1)
> +               list_add(&se->group_node, &rq->cfs_tasks);
>  }
>
>  static void
> @@ -15568,7 +15569,7 @@ static void set_next_task_fair(struct rq
>                         set_protect_slice(cfs_rq, se);
>         }
>
> -       if (task_on_rq_queued(p)) {
> +       if (task_on_rq_queued(p) && !list_empty(&se->group_node)) {
>                 /*
>                  * Move the next running task to the front of the list, so our
>                  * cfs_tasks list becomes MRU one.
