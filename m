Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653849;
	b=DSI7lB8NyFW8m5eGn2+gCmrqzkyVr26QYHoeAU9p6hZeD0bjXaY6V57XYrxzSaRTvyuS
	 F9GLKMm0IdrEEA1MfXI+CAKaRfkVdwcwNhMPNDw1cqkJfQyFETkYWic5dD4brh8rJezK8
	 u9uznO0ANiBfbhsSt/E9JYPf8Ysod449XD5fD6Tl/+S6pIeCJRm7HxeoYYzdQE0o5WO8o
	 xAC7T8LYv/TmC5LNddm6Mbe1iLD1HByNNbu4eL/0N0E5uSNBlautjeDPUJ8j7tK5f5eQp
	 KpMZos6g8I4/uV41FAUyEDY9ecJyBSGY3DapVFsIavC8HGh8D93dkO1zQ9nrO0XvjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VSgshY7a75zmrTkztC0iR0GqJxZSOMWiW4hz8VXOppk=;
	b=c3LiLfVZ/5+sJPjrvcycLJBlgn3frpiZYrDX8xD4fZ13LxBhIxgwpp92Qh64T9i5GIJw
	 tiBE5CnHUmWLU5tqS223irG1PrIptElPvPPpL6yoM0BJhN0Gug7b8U13cYwWw14UxyjHE
	 iJHaOWhXzfWO8pAXq/YkW+rQBMOHU4MiNrhifpj/kg3FrVJFS8qv+PJovyDEvnMX+4uhd
	 1WBYph79+JO6vVD2FIQVr8tAIofOhTfMCrExlIJZrXu0Vy8pMDO78LEIj6jTdTDCN+x3m
	 xXBchntm4YJZA16pKpIQUBfERbUooCUbkCXhM1qPPT8Dm/c6Ij93HkiX4BAoWLDoalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEDS8uOc;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D452606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D452606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEDS8uOc
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so1193695a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653849; x=1799258649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSgshY7a75zmrTkztC0iR0GqJxZSOMWiW4hz8VXOppk=;
        b=vEDS8uOcwPnrcIq2g83yWmTvwDryOLDeouv5tOh43Qohk3t0t/SvenO4bS+iC4xMff
         DRywgwO49pT6IG7P2rDg33QbGEgXsRzTKFyzWOOmUq95+2ooIqjpYUNf4C5vTXekYWiA
         p4EAH0aK/GYmqypv7tm/8atu80LnyVPf58cqmJSoPeFjwwR1EckBpwcpb3ZHFAYfnnKF
         zzanXNxxZ+Ejyc48BoORO53Gq3iQLPGpGFXdkzB5Lz9TpJYtszo3elxzUbhup+jqAlGa
         ZgwSKERdN/T4dIyFxcJg7AzXEUD6Vele/pLR4NakaIjKs2+CdU9JKUjdxn6G4lhQvpCU
         JnQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653849; x=1799258649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSgshY7a75zmrTkztC0iR0GqJxZSOMWiW4hz8VXOppk=;
        b=lsFvL5L3x54VMG7p7tXVakQymxIi47AVhD1FP4NTCFJuljRFiJi7w+jchhTR+DA6RF
         rgBHN5nDHpp2KbRA2dbpoNlUmPJn/BzMzF/qB2b36Kd7OJVTKhj691frrTSgQS8jPRmo
         nN+365aL1I0LInkIrVOsM3+UfddSawF8Ku/pb75UxtYLz6Xd5thbqXHh4w61sPHl9tze
         zHsc7sWcMhJEtUwWj3O/oSw0vCYIfb8vYDdBIMvlH35oWJ/WhhmtFKHOlbb6kHoFhH3x
         M3cJsZb80fjyVTVTWAFqOrcfsZ5tx3bMpLXudMKfyv3WMJgeFq+mvx+I/Y9bWfsNcttE
         iX3w==
X-Forwarded-Encrypted: i=1; AL+hErH9E2dpnJf5gZgfpBO/Bn2ZowJF+fdi8mSThw0Fn32B5SunFka0o7n1nkzGCFHC3dGOqsUbsoZeMdWxilY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm8LU8sDYhM2ULp9FpPcwMI3aSo/3+oq+qLObP2ed6iH61rap1
	b7HOHxsEWllnsMNkC7yAB84xZPZrhchSEHFG4rM3c4c7SC4WTBNIzbip
X-Gm-Gg: AZFdTZeOY7Wo/ujfgttCm3EcDIYRPDkKNV6BrVDw6fzUFHJHJze+sc0jTqTqTL86B4K
	tCIyWMtaqLs7t2SP7Gvtj03XpdixrLrAwqNk9ub+6rRnEVGy2Z6Tg2Cy07Qs0tDheAR6oL4yHjr
	miGQnLM9+K5VaksPluoEfaFyx5A5ni9JsfGROzJ6+mkYK7INJAPmuncMc9DPdDG57+aOpMqechA
	KfQk0TemGwZUrYhldzELtHn4gypMZqGtPXm/VBkwrW+hXjEBsF1RD4hVgpaihnhzBCJztQRbrW4
	Ui7/WC8ook85H/V9S/SBVbuFZ4UZedgktAIkSWnlp/arADgi/k9fwfYP0Ga7dEbJlviqMH9ALlT
	opIpeMN+R5g2SQaQaVP63b8J9lQR3ayBpwU75y+RdV5lvyCrU5PTqNJAl4/SlSBv6yQ+IEfzCgH
	RCnvbrxmREFGAQzPW6D0W5mFk9ZCR6Ob8tRNbHld1XDmFLGTyNzBOEeZf15E8z1M2wXGEkbF2Sx
	Tu5kBBkCSrSsrQDvPawgvNwpLAMu5ZGeY5kNkgcqcEl5XDza19oxOjcGyKIYYyFvHY2DnkJrA/G
	7oZ+xewkKRGjL8IHTD70TIWYHx1ULvh0BoN4qKksNKgkfdine4v3uppV0cWe6VVAfwdVgE0d1yK
	afxr4xI2man8Mu6wbO5KFNR5j9hxh5uViz/4gY1UbV0/c/7hoy+u0rWtV2xYAv4s8yw0lyANqD0
	/peh5EfziZXsjBzrfCU/A=
X-Received: by 2002:a17:90a:1c0f:b0:3bc:54f7:44c4 with SMTP id 98e67ed59e1d1-3bc54f746a6mr8288366a91.55.1798653848819;
        Wed, 30 Dec 2026 10:04:08 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-1f31-c5e5-d6ce-b82c-8aa5.dynamic-ip6.hinet.net. [2001:b011:2019:1f31:c5e5:d6ce:b82c:8aa5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm24280572a91.1.2026.12.30.10.04.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:04:08 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Chen Yu <yu.c.chen@intel.com>
Cc: James Buck <jbuck2005.linux@outlook.com>,
	Yiwei Lin <s921975628@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Andrea Righi <arighi@nvidia.com>,
	Christian Loehle <christian.loehle@arm.com>,
	Usama Arif <usama.arif@linux.dev>,
	Tim Chen <tim.c.chen@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC system
Date: Thu, 31 Dec 2026 02:04:01 +0800
Message-Id: <20261230180402.54711-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ayzuprqCYlZMH5XC@chenyu-dev>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 2026/12/24 18:06, Chen Yu wrote:

>
> Hi Yiwei,
>  
> > A data point from a small PREEMPT_RT system: on a Raspberry Pi 4
> > (4x Cortex-A72, one LLC, no SMT), this patch reduces "perf bench epoll
> > wait" throughput by about 13%.
> > 
> >   ops/sec, higher is better   runs  median  range
> >   v7.4-rc7                      22   37093  36566-40874
> >   v7.4-rc7 + revert             12   42789  41471-45187
> > 
> > On v7.4-rc3, which does not have this patch, NO_SIS_UTIL gives a similar
> > drop (43222 -> 37586), with about 19% more CPU migrations.
> > 
> > My guess is that the benchmark pins its waiters but not the writer.
> > On RT, ep->lock is a sleeping lock, so the writer can
> > block on it and go through wakeup CPU selection often. With the deeper
> > scan it is then migrated more, which costs more than it gains because it
> > only runs briefly between wakeups.
> > 
> > Li kunyu reported a hackbench regression with this patch as well [1].
> > Should this one be considered part of the same trade-off?
> >
>
> It seems to be so. According to your description, does it mean that, in your
> test scenario, the writer and wakee will get the best performance if they are
> alternatively running on the same CPU, which has the highest L1 or L2 cache locality?
>

No, it is the opposite here. The benchmark pins its 3 waiters to CPU0-2.
Pinning the writer to CPU0 gives ~22k ops/sec, while pinning it to CPU3,
which has no waiter, gives ~61k.

I also need to correct my earlier guess about ep->lock. The writer calls
nanosleep() after each round, and on RT it is woken by ktimers/N. Its
previous CPU is then running ktimers, so it is not considered idle, and
the writer is often moved to a waiter's CPU. The deeper scan makes this
worse, but does not seem to be the root cause.

select_idle_sibling() already lets a per-CPU kthread stack with the
wakee, but in_task() excludes ktimers since it runs in softirq context.
As an experiment, I relaxed that check on v7.4-rc7 RT:

        if (is_per_cpu_kthread(current) &&
-           in_task() &&
+           (in_task() || (IS_ENABLED(CONFIG_PREEMPT_RT) &&
+                          in_serving_softirq() && !in_hardirq() && !in_nmi())) &&
            prev == smp_processor_id() &&

                       ops/sec (median of 5)  writer migrations
  without the change                   38.5k  ~4300/s
  with the change                      61.4k  <40/s

As written it also matches ksoftirqd and other per-CPU kthreads serving
softirqs, so it should probably be limited to ktimers. Would that be a
reasonable direction?

James, this may also explain the difference from your results. On the
same board without PREEMPT_RT, the writer is woken from the idle task,
almost never migrates, and I see no regression between v7.4-rc3 and
v7.4-rc7.

Thanks,
Yiwei Lin

> This reminds me of Madadi's proposal to detect whether the waker and wakee
> are alternatively running, and if yes, try to put them as close as possible.
> In Madadi's case, it tries to wake wakee on the same SMT core as the waker.
> If we can detect this relationship and use it during the wakeup, then we don't
> need to hack SIS_UTIL back-and-forth and just put the wakee on top of waker
> if waker is sure to block(enhanced for WF_SYNC).
>
> thanks,
> Chenyu
>
>
> https://lore.kernel.org/lkml/aykAcFWyP+8Ofj13@chenyu-dev/
>  
> > [1] https://lore.kernel.org/lkml/9f423d1d-e55a-a516-754a-ce3d57766eb0@open-hieco.net/
> > 
> > Thanks,
> > Yiwei Lin
