Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823210;
	b=xiGucfiR2DkRDuED8skMZJpp+koqqKZadxesadRJ0RxXYIsAiQ+6ckifTye4iXRm+oLQ
	 QNb5YDFRhUpx55HZV5shn06YJn9qZKw+NuD8NaWXGoaQZy8omqeAEE+UZyOKBxzKd6N0/
	 xNlL0XXluOLcQVSWZuLE5d1Q7ffa76F54oyVzxlQFxWKCA/7B57ZnQwYMwYyCfylpoSzH
	 VlU7lVKuOywJZMopXXBN70o2IUKROxvyC7qNM2NdK7Rjh2KcVB1yYL4RjCWGPjgaaA/Si
	 RI1RgnIU/RhMINr1RuU7GCTwH3kiiJiyRRxfYwGWd6ta014inErlz7OnGRjZwLDhcbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823210;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=8IR3XGIfgi21bhQjOFQ6xxBWFQyjMg27PrX6acpXOuE=;
	b=Tz+EA/wJ8lGwIkgQ6poJpP9adxKJAhv8DHHvmKYhYs4gsiGTNsfbwTY89qa6nTdynp0y
	 T1QQyARgt0ZTL42L+wQQEJoIG3vRFlPzV9+cU+uHgMASTFc2teZDOFHvHGkmVPLQifDrT
	 IYqeb6/t0QFHfFxOUluzRnzGH6L2IOc7cymJByPjL2q+7KMsRc2cGhx/US1Gwya1yfCP3
	 yaHihXgJOsda4fJipb6UdIeq7NBhIfF6ICaux7TDkptMm/dVgQ54R7kD97M7Yg/I4mPS5
	 RK9FPybZdM2HgvwlwHTmAolcs7YQXPxPGDpHeTkFkgKdrWd7DNNlAgSuZHqEVO87TuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=h43kwI8m;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F786606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F786606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=h43kwI8m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=8IR3XGIfgi21bhQjOFQ6xxBWFQyjMg27PrX6acpXOuE=; b=h43kwI8mMm0KPF77LhzlQbOMD9
	ykFsRkoujtUNpJBjhWiz1OTPqm9IwhRGeZAiwGWKAqDhBH3TlzQn4HERlbjI02jArr1ZnGQes4zFg
	ZLnmOO5pccgRgjAKVLufD92IkxkCGkdzc1qDffRzHii/Y1hl071qtZ1Co/wJYkvYxRo/oo/uptEqx
	fP4Wl6D/aAg872Q1VP/VVxtb4cBwFtA1iJn+rIgxdSmMJEftbUkQJWtlfTkpvkjyGLFUG+1EBky+6
	XbWR+yYWFCfuqG6rWzBtOrZSg/cfyo2eFci7VGDx8kZa4U7wRNo2sNmKnVmwD1gvsI9MgF0HFeaZC
	e/EfyYcg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHnL-00000006uEQ-3zwX;
	Wed, 09 Dec 2026 13:33:20 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 7514F3004CD; Wed, 09 Dec 2026 14:33:19 +0100 (CET)
Date: Wed, 9 Dec 2026 14:33:19 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>,
	LKML <linux-kernel@vger.kernel.org>, Ingo Molnar <mingo@redhat.com>,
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
Subject: Re: [PATCH v34 07/14] sched/proxy: Avoid transient blocked_donor
 cycles
Message-ID: <20261209133319.GB2668804@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-8-jstultz@google.com>
 <5034ed73-911d-4212-b78f-39b1b845a1aa@amd.com>
 <CANDhNCr2FZ-c5TcWD0W_fjJRNj0kW_4-RVndBbhV8H8KgTDFpQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANDhNCr2FZ-c5TcWD0W_fjJRNj0kW_4-RVndBbhV8H8KgTDFpQ@mail.gmail.com>

On Tue, Dec 01, 2026 at 10:59:15PM -0800, John Stultz wrote:
> On Tue, Dec 1, 2026 at 10:29 PM K Prateek Nayak <kprateek.nayak@amd.com> wrote:
> > On 12/2/2026 9:22 AM, John Stultz wrote:
> > > diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> > > index 17871c8a5ab30..6a9fec7a26f67 100644
> > > --- a/kernel/sched/core.c
> > > +++ b/kernel/sched/core.c
> > > @@ -7050,7 +7050,11 @@ static void proxy_migrate_task(struct rq *rq, struct rq_flags *rf,
> > >        * before we release the lock.
> > >        */
> > >       proxy_resched_idle(rq);
> > > -     for (; p; p = READ_ONCE(p->blocked_donor)) {
> > > +     while (p && task_on_rq_queued(p)) {
> > > +             struct task_struct *next = READ_ONCE(p->blocked_donor);
> > > +
> > > +             /* clear blocked_donor so we can't end up in cycles */
> > > +             WRITE_ONCE(p->blocked_donor, NULL);
> >
> > Ooo! Interesting. I suppose this is still needed with Patch 10 and 11
> > because a ww_mutex unlock can suddenly clear a cycle before the
> > Brent checkpoint can converge but the backwards link are already
> > cyclic?
> 
> So less likely to be mutex related, this came up as a issue with the
> proxy-enabled futexes Suleiman is working on, as if userspace controls
> the locks, they can create lots of odd looking cycles (including stuff
> like locking a lock they already own, or maliciously locking it with
> another task's tid who then tries to lock the lock). So while we have
> to be careful in the main find_proxy_task(), we also have to be
> careful elsewhere where we walk chains to guard against infinitely
> looping (the later chain migration patches in the series also had a
> few spots like this to address).

As I wrote earlier, the futex crud must first do a full deadlock
analysis before allowing the block and avoid any such issues per
construction.
