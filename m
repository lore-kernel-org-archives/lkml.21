Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826808;
	b=sR6Xp/J3ISggJpfLrSJaRsMW+azoU6O+IbzbHd+F5NqcRTdV5c28WJ38OVfgr+9xflxw
	 CCHV6pdsFk+lhIalT8d4OgUK9VKY0F3loc1xWMjFWYTB93IYMxP3KvEH6oPRiQrW2bbfI
	 beueZS/Uzw3zshswNsAepsnOcmzLpXDqwoSckNJxRpeecfOMh3msRb/fDtqm+TYIkAyrO
	 +duODpdmLER1IexGE8F/0DskQOwjD8aIVGoQ/WmM/m5tXbNX027p3Fgf7flW1FX/9e5LW
	 LSA0XaErxUyukWHzICzkNA2p1TVnouRRfwngKYfQCLegzAKKCJbuAQ8glwwFKiOi+HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826808;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8LBaG4kmLx7zUa/Q+Gn1wlgvJF8htgHrailBv01j32I=;
	b=AtF9l55iu3ZDHhP3QOhxWW8xhtAfW8uA+pR/g1OufG32iGVUoE3REjx2Vd70hfljdozL
	 sPA1TwQmEZUxWF92EEuxJvHjjTWZgxt1BjTGwbXHZdaxS9tnIw+Pl8NJDW98jWX6uz9CF
	 YjP3Xd5wP97/9xilyhHZLS2ga/Ia2S0+uc/LGrLj0roY5aVkywOipPKwKOtkPjJOxBm1N
	 zdMwoqKR/n4LBOgldigFg2mRbqbbvWI61KezpZhT3nRf/1kYD0mWH9UY/Rrj1cTwN0ai1
	 A1AIfUEfJFZ/BWGybY2AUIogcRoKo09tdtub3hI6G8E0Ac+xnvVnGvxAlLNBiJlAMrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=JACxnGTL;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C87606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=JACxnGTL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=8LBaG4kmLx7zUa/Q+Gn1wlgvJF8htgHrailBv01j32I=; b=JACxnGTL5cneC3LBGB0ymTAltD
	lMD41jph76/bmq1sRn7dslyI3W/cJtlW9wtrUXf4QMrFX56q7glLCwtQINx3wzwo8dYf2hDiPbzn7
	WKRDIAaKQmtyUZLg8101iOAqcezA1bUjkSYfA43RvNScq+tvgiOR8xRb0ZKUc509u7IgxA1NcRODP
	AzyHZuACicaTHiTwvCb/kITUtAHx3dWjoSAigrpymCZPZqZk4EYbN2/fRvLNlFeoXyEE8MP9/GFae
	6BXcNQN1q9drkX4HX4hLGDMyk/jqTzJStQdoljN1AZ8kfoOoIExLk4jj1zo0gFiArdszM/TZb52Kj
	UE8jAM0A==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIjI-00000007K2W-2vBG;
	Wed, 09 Dec 2026 14:33:12 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id A21A5300607; Wed, 09 Dec 2026 15:33:11 +0100 (CET)
Date: Wed, 9 Dec 2026 15:33:11 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: John Stultz <jstultz@google.com>, LKML <linux-kernel@vger.kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Suleiman Souhlal <suleiman@google.com>,
	Andrea Righi <arighi@nvidia.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Metin Kaya <Metin.Kaya@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Zimuzo Ezeozue <zezeozue@google.com>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Qais Yousef <qyousef@layalina.io>,
	Xuewen Yan <xuewen.yan94@gmail.com>,
	kuyo chang <kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>,
	Hui Su <sh_def@163.com>,
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	kernel-team@android.com
Subject: Re: [PATCH v34 05/14] sched/proxy: Clear blocked_donor when the
 donor stops donating
Message-ID: <20261209143311.GU2883950@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-6-jstultz@google.com>
 <20261209131253.GA2668804@noisy.programming.kicks-ass.net>
 <c738f803-ba97-413c-8e2c-3a80bb8c6ca8@efficios.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c738f803-ba97-413c-8e2c-3a80bb8c6ca8@efficios.com>

On Wed, Dec 09, 2026 at 09:16:16AM -0500, Mathieu Desnoyers wrote:
> On 2026-12-09 08:12, Peter Zijlstra wrote:
> > On Wed, Dec 02, 2026 at 03:52:33AM +0000, John Stultz wrote:
> >> But the donor can stop donating while the owner keeps running. It is
> >> woken,
> >
> > I are is confused; owner->blocked_donor is per necessity a blocked task.
> >
> > Per patch #3, any such task waking will cause a reschedule. And thus we
> > re-evaluate the whole thing.
> 
> You are right for a wake-up on the owner's runqueue, on a preemptible
> kernel. Patch 3 requests a reschedule there, and __schedule() then sets
> blocked_donor again. The owner schedules at its next preempt_enable()
> at the latest. Until then its CPU reports no RCU quiescent state, so
> the donor cannot be freed. The changelog should not list the wake-up.
> 
> >> or a change of its scheduling class
> >
> > This one is fun. But I'm not immediately seeing how its a problem. That
> > is, we should reschedule if the priority of a blocked task changes,
> > simply to re-evaluate the proxy chain, but without a wakeup, the task
> > cannot go away.
> 
> The case is a switch to SCHED_EXT. scx_prepare_setscheduler() takes
> the blocked task off the runqueue with sched_proxy_block_task(). That
> function reschedules only when the task is rq->donor. In a chain of
> three tasks, owner->blocked_donor is the middle task, not rq->donor.

scx_prepare_setschedule() is broken and will be removed shortly:

  https://patch.msgid.link/20261126111649.208476-2-arighi%40nvidia.com

But this then wants a change around there, not somewhere random.

> >> or of its affinity takes it off the runqueue.
> >
> > Changing the affinity of a blocked task like this should not affect
> > anything as long as it is on the blocked chain. Such changes should only
> > take effect once it wakes up again.
> 
> Agreed that it should not. Today it does. affine_move_task() skips
> rq->donor, but it moves any other queued task that is not running. The
> middle task of a chain is such a task.
> 
> > I'm not entirely sure I see this working; per #3 any wakeup, which is
> > required to exit, will cause a reschedule.
> >
> >
> > What am I missing?
> 
> In both cases, the blocked task leaves the owner's runqueue before
> its wake-up, so patch 3 does not reschedule the owner. After the
> switch to SCHED_EXT, ttwu_runnable() is not called. After the
> affinity change, it runs on the new runqueue.

I'll dig through the affinity code. Mostly you appear to fight symptoms
not address root cause.

