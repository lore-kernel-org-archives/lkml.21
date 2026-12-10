Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796929177;
	b=N/HMBhKGVIvWRP+xASjiK0EMMrWH017ZKpIZFULFKtuaVzDA8E29BA8i1Br96R26Zeb9
	 ikZpxCixgjKgi9ncK0nJvIdQwQ/uwcNVnbxbAwGAlKhWdGcNnrl9sNeEX+cGYqXCZYvkU
	 /7qfISA7g4XjVSIWogTPR/sF2ubJnWNwD7nseccpePscdZO522Iok8FztXv3G8/QGiSV3
	 Xu2mGvHG13uMDuNaMRr5h7kBaz++ol2ZI8dZdMNA7JfnbuvkSdPNcZkE5HL5gA50qrbuq
	 Yth9aXEBDV3cCSsok9OgpAQcIYG9HZHiEZ7GttKQn5HDJtePMRDRQaF0ugiKxDODjoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S0jgyHk2N7EKgO1HYdhnL33Yv4NoM/1J3FRq1VbaRDw=;
	b=SW0f3v0lrlzH+ZV0ba7u8mLk4i9xLVQDJZQ+2hv8qEMMnQ0vRYP5nfO7z1Ro53ekmqyo
	 mbOuNGsFEiOjNqXZjo5q9QG098iQnYqaxGDpE/ZwU8hM7eOK0a/ym8HiRgcLaZ5qEi0eZ
	 Kx9cReF+h4/FjrC5tGfU9n1q+TazHK3B9vyssSykWPxbE3ZSH/uYX95mDkyxoM/GqP38D
	 CmtkbuOnjRiAdiHby4RwtiMQ6ejBqVWon1jYajdr+bRh4IwrkQfaKBukt1Vx2oALc+k2F
	 8cBCIzfRIQKJia3y9HbV57zFBLzM928qXVkeP19XI23vfeicHrHXpx0hABlBleLCJ7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hl+K5Uv5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F83606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hl+K5Uv5
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so893345e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:59:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796929176; cv=none;
        d=google.com; s=arc-20260327;
        b=aqE7D0S2BPYYCYqwsMJihr4f48bdZ6gbiLuLZqJyEkfzEDOPPJB8l37VU+4b4LuMYx
         w/RiZFkN/zjG1K7BtTutfJqbDn8bj2dL/au+lsxV0CrIQOeCV6WTxG+aYE2mmEyxTkwn
         ajGTXNOW5JoSkluqFYb7pXhrUt5UBAamLlJLfT3B0k9NUny3Cxb8yV7CTIWJNZQ94Z9P
         6oUueOXvNQhkkw/P5fphNIXI5ZMdOnPDItr5nD7aRIpptmfa5D3tvkwjmPHh7bDJQgzL
         8kM7DZL9ch2iEmI2fdfq9S7Jb9yT16JLFg9MRju39goLyNvju9lUiavYIIJ9KLZxbiCs
         bMqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S0jgyHk2N7EKgO1HYdhnL33Yv4NoM/1J3FRq1VbaRDw=;
        fh=4fujxoO+5a69eBYnpRuUqZktxeazY0SQJ8EnRBrVemc=;
        b=QbXxop+5UwqZ7AQMtyGAmAunKdeQh9RBr8E1IfGb55lybAPFNkF7HBQNGp/ipa1yiq
         ssbxoC6Sv2eQUvZzL2OBjeZjHXuWoCV/AhJMWtqUXSHKuUnPI+li5PTX8Cudf5RQl6Cj
         1HITp1qLN3iGztTeDQa5qWNw5wCHKjHhhVnbmhjSnG1pSDYDv5lGrpLWzmL7nVXBpnpE
         7FPH6PfbRALWN+tOGm/iMZ6ATFOJC419uag8nw6T1HsC3+cipJ+DJk3fvfFCD/strr5d
         pw0SH2MAoBN+RnNdpY01LCwdVqe7XjI2SMCdy5kuTcL3k9/CmyJIgK0yhIxlDN9wbr29
         iR7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796929176; x=1797533976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S0jgyHk2N7EKgO1HYdhnL33Yv4NoM/1J3FRq1VbaRDw=;
        b=Hl+K5Uv514jyY66zojHSU3uL1A+bs7jf0G78bBHK8jvqZTYn1BMbr4yNFwGE6IVQSR
         bMTVaFhLCp8ID9BBjAHhE6feH2RzJSBchk0ZRQbluhM42Q6tCJSUiQkCUiubJhcXhPJQ
         4V6C01cSfTCEIQj/Halm71o3Sjuo22IEy3dq5WWoIn2UaQZ03px7wNXkXvy6briBcViN
         Fkgx+A7K02Kw84NRsK7wUf7c8CJfa/YZU4mZ50tYDv6KbbTKv5gDIyVh4RoftIqK/Vt4
         UXyfH7FUWBE1roOqntaTci27JvIsKkCWoFr+qyvre/2FKJio34e8Xh7KiFJttFwYwewG
         pvYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929176; x=1797533976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0jgyHk2N7EKgO1HYdhnL33Yv4NoM/1J3FRq1VbaRDw=;
        b=BGlsdoRqz5PwBdFwDqhE89kyof+ySXUhxVLm05Md2TyKg6lVZVdwHcSn50W3aUlmQN
         tuBEjoN252sOif33THl0D20yX1ZD4/ZFrkZMrSZGSbVoPSFXlnPaZRxcGLoa0oHizQGV
         4E7Wnbg8sQz6JIQt4rVW1oqrMXp6nKG2tE6/S7ziUVeLqW25NgUBiHUgdk+sr8P9zehx
         lED546eNHJZ9DqqPXeDKoCaYPMYim/HX0CrXFb0cmcq+xbuRcNVorJ1g4TwK3KmNsFoS
         34Cx//BIJ5vX+BiL7W5Q7t53+ja8/15brNkfVphGvOOuJYfXe/09dGplng7m2nrU4HTi
         RIGg==
X-Forwarded-Encrypted: i=1; AL+hErFCO8ax1kVUm6UbECjfNCjLIJ5BUAItOUoUeqwCl5KIkCZx1MypWV61KIiOgCIaVuJ1DS64AEgfyBDRPCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IjUAjt1hulX0xvStSpf7XVQiXqaKhU1VU91fZypjrChw4qXas
	QyKS29VZ7G3uILEYXbD+QlI7vilppAz6VBLfWsn1vmeHPDdvIbqH33I43bd7pgOdC5Hzsae3O7C
	qZOUv8x/Yztutj/u6WzMjd0yQ2txuZjLOGS3sVFU=
X-Gm-Gg: AZFdTZfh+sbWWkrb9VMmo4uN8RNWHRVmRrmR4TMgLTgvffjURqoFancgeAiXS8SUX2h
	KuRurVB6ITafys6YPfwyfC14YbQLX8oBVY3Ag5gNchR79rMmEMvpcs6jI5XvbRWtKn+0KTFqeBd
	GtDnosi0BlVvgrNjAwkFPvRIL5OtrHCJKepFNAeDsBH8Kg/bkB8G/twikauCHtJQnJ9ME8Hm8Cg
	gG6bdY+ZaHzW7qJoa27IAeLGzEdTL9fGpVlMf+SPskAdX8CkF3PgQ4ApA5G06NbSAkL665lb/Qq
	9Syqq5Yr7gM2tBGeMjZ51tzxnOT2smSbguECIbxOcuF0QognAVRdLxcK6aPjOnTxF4cnRNCre8D
	s7z+O7k7/8jDxlcqCUhRWIRI5u8Ne3lP3rWZmrGpaGvC8U3jzQT1UrgBn9JQu+EXmbOLVByPKWX
	nGpK/Rmexednqywm4CztYMn+Uw27UBm3Z/HNrCMBQ99tQhpwmf3WQs6CoiUyhmvxMBscFkYAH+9
	PXIoioE2DnrMiozssUQH2R9GuyN8i6kzQodl0Ne5GhIV/hLIZJpB2yICWwuKmRcCPs3O18HrDQ=
X-Received: by 2002:a05:600c:37c4:b0:4bc:26be:ea23 with SMTP id
 5b1f17b1804b1-4bc27bcfd20mr4906815e9.24.1796929175203; Thu, 10 Dec 2026
 10:59:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com> <20261202035248.1210026-8-jstultz@google.com>
 <5034ed73-911d-4212-b78f-39b1b845a1aa@amd.com> <CANDhNCr2FZ-c5TcWD0W_fjJRNj0kW_4-RVndBbhV8H8KgTDFpQ@mail.gmail.com>
 <20261209133319.GB2668804@noisy.programming.kicks-ass.net>
In-Reply-To: <20261209133319.GB2668804@noisy.programming.kicks-ass.net>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 10:59:23 -0800
X-Gm-Features: Aa3M54qWkyRDbh1lr78mucHCR3FWgmTVZ37EVKnA6mnU-YDT0BoSbmBPKYcXhgo
Message-ID: <CANDhNCrG63RLthvj=CMQw52gosTTxxotf-67XA0UfquHxY5Lyw@mail.gmail.com>
Subject: Re: [PATCH v34 07/14] sched/proxy: Avoid transient blocked_donor cycles
To: Peter Zijlstra <peterz@infradead.org>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>, LKML <linux-kernel@vger.kernel.org>, 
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

On Wed, Dec 9, 2026 at 5:33=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Tue, Dec 01, 2026 at 10:59:15PM -0800, John Stultz wrote:
> > On Tue, Dec 1, 2026 at 10:29=E2=80=AFPM K Prateek Nayak <kprateek.nayak=
@amd.com> wrote:
> > > On 12/2/2026 9:22 AM, John Stultz wrote:
> > > > diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> > > > index 17871c8a5ab30..6a9fec7a26f67 100644
> > > > --- a/kernel/sched/core.c
> > > > +++ b/kernel/sched/core.c
> > > > @@ -7050,7 +7050,11 @@ static void proxy_migrate_task(struct rq *rq=
, struct rq_flags *rf,
> > > >        * before we release the lock.
> > > >        */
> > > >       proxy_resched_idle(rq);
> > > > -     for (; p; p =3D READ_ONCE(p->blocked_donor)) {
> > > > +     while (p && task_on_rq_queued(p)) {
> > > > +             struct task_struct *next =3D READ_ONCE(p->blocked_don=
or);
> > > > +
> > > > +             /* clear blocked_donor so we can't end up in cycles *=
/
> > > > +             WRITE_ONCE(p->blocked_donor, NULL);
> > >
> > > Ooo! Interesting. I suppose this is still needed with Patch 10 and 11
> > > because a ww_mutex unlock can suddenly clear a cycle before the
> > > Brent checkpoint can converge but the backwards link are already
> > > cyclic?
> >
> > So less likely to be mutex related, this came up as a issue with the
> > proxy-enabled futexes Suleiman is working on, as if userspace controls
> > the locks, they can create lots of odd looking cycles (including stuff
> > like locking a lock they already own, or maliciously locking it with
> > another task's tid who then tries to lock the lock). So while we have
> > to be careful in the main find_proxy_task(), we also have to be
> > careful elsewhere where we walk chains to guard against infinitely
> > looping (the later chain migration patches in the series also had a
> > few spots like this to address).
>
> As I wrote earlier, the futex crud must first do a full deadlock
> analysis before allowing the block and avoid any such issues per
> construction.

Hey Peter!

Thanks for taking a look.

I didn't mean to seem to be ignoring you, but I held off on that
suggestion as I'm worried about the cost, as it seems redundant to
have to walk the chain on a futex_lock(), validate no cycle, and then
set current is_blocked only to have __schedule() pick current again,
walk the chain and then proxy. Particularly as we have to do the
hand-over-hand wait_lock/blocked_on lock dance, all with the rq lock
held.

(Additionally, it's not yet clear to me we can traverse the full chain
safely on entrance, as it may be part of the cycle is on one rq and
the other on a different rq, so its not until we proxy migrate the
waiters to the same runqueue that we'll see the cycle)

My plan was to leave the cycle detection in the main find_proxy_task
chain walk, but change the deactivation to instead set a deadlocked
flag and wake the blocked waiter, so we can return EDEADLK.

But I do hear you, and I get you'd rather not have to deal with
potential cycles everywhere we traverse these blocked task lists. And
I can understand the attractiveness of just ruling that out in the
futex_lock logic.

So for now I'll drop these changes and we can discuss further when the
futex patches resent for another feedback iteration. I suspect there's
a different approach to your suggestion that I must be missing.

thanks
-john
