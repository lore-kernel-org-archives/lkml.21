Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429345;
	b=GUR8Aj00nDKg7OUZ9yAmiFo3fY/HaD3GKQDbuBx+zsHa5JSN3sdp1oWs/eixhlOjiNTY
	 Nt44arKMu2oHSRH4T934O0OwJyZSYTVCtqPJ9fZmLlkL+DSM+SjfV0oeQiRhXQCWkR/EG
	 sDgMUfhIcGR9ayZ+Ex7EMn89AqQMOTKUpdvsjqpwBE5ZB54z+ZHH1/vWVqYhE/3lN//vu
	 ryjgIqQii14I9J5847KvkJw96d2L+2FoQzHUZwXEb+vh2dg4Ofw3Gjw4iiQag9rraahdF
	 IwzyUVVnXJxhdDI5XOqkIGBqyTSicO3shLzXvnGIDiJM16Iwt1J11Rl4k6ZFHTLQb/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=E5GuOuam+VcPU/YKaHp5HPaW6wX6E/myIeen/zcALQg=;
	b=leICejWiV3Zlqoi1Qp9edGSBcYDHR7BOkpsw//bkFvY+Oo92ZKH3Qzs8CjAnaUdbua9c
	 1qwSACdWdLvQQymXayecErMT5g3Thxy6SSz9QIrfiCBz53+t9knRqL19LSIfDjOeVlY/M
	 0LphrjMnvPzvINQyjXZJbAENEiH+iS/QMo0OKXWI+9zqavRr4xzpyM2ye1wfMkEbSEWlk
	 QaBcyIpr5Um0Crjb03PxYoBeRAn6CHdUD+NPsW4ox/vyKDkHvyQjE5kLM6hb2EiXyRtVd
	 8K0YvQTCFEHOFSZR5DZ57dSgKYMKgFGupNOvqZVzUKIO+vRwl3VyOguCsJwHH8edpBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgXkAFhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907CF606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgXkAFhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A40861F00936;
	Wed, 16 Dec 2026 13:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429345;
	bh=E5GuOuam+VcPU/YKaHp5HPaW6wX6E/myIeen/zcALQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZgXkAFhemuoJR4f4xI0GE1hiFyn2+4pBzDjNcQ9RMoAWe5R6GvzlkXBJPHBWNEVrT
	 cYlPcYwF6HSr7v5W/keQkuAVklIHKk8l9bAhUZneLlh1vO6Szbx18y+kJDbkVVOL7x
	 /SlTQxBCpToTNITl9q1+JdDx0GVS+IH8YVKNxJH7PmKL6jlIJ9uzMomN/gMJ2/WcCy
	 paaUaF5GtZzXxbzOaMejZ8vYEBRJB7TAP8Vdzq5+NDSY4UvjXGR03L10F6dpGZBeyU
	 /KktXE5BAkIApXUq+WbHCkHj7FVGuvesKHMTTlDNpwHVbCDXW14gxyxpA58ZtlU/pJ
	 FiMMnx1yFze2g==
Date: Wed, 16 Dec 2026 14:55:42 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Juri Lelli <juri.lelli@redhat.com>
Cc: Michal Blaszczyk <michalblk@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Kuba Piecuch <jpiecuch@google.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] sched/deadline: Update the tick dependency when a
 dl_server is (de)queued
Message-ID: <ayKYXigrL58GtAGT@localhost.localdomain>
References: <20261215153044.1181809-1-michalblk@google.com>
 <ayFw4o0fSD4_ZzGW@jlelli-thinkpadt14gen4.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayFw4o0fSD4_ZzGW@jlelli-thinkpadt14gen4.remote.csb>

Le Tue, Dec 15, 2026 at 05:54:58PM +0100, Juri Lelli a écrit :
> Hello,
> 
> On 15/12/26 15:30, Michal Blaszczyk wrote:
> > Commit 52d15521eb75 ("sched/deadline: Don't count nr_running for dl_server
> > proxy tasks") fixed a CPU hotplug stall by no longer counting dl_servers in
> > rq->nr_running: inc_dl_tasks() and dec_dl_tasks() skip add_nr_running()
> > and sub_nr_running() for them. Those helpers also update the tick
> > dependency, so since then nothing re-evaluates it when a server is queued
> > or dequeued, although a queued server still counts in
> > rq->dl.dl_nr_running, which sched_can_stop_tick() checks first.
> > 
> > If the dependency is evaluated while a server is queued, e.g. when a task
> > is enqueued or dequeued, TICK_DEP_BIT_SCHED gets set and stays set after
> > the server is dequeued, until something else updates the dependency. On a
> > nohz_full CPU running a single task that could run tickless, nothing may
> > do that for a long time and the tick keeps running at HZ.
> > 
> > This is easy to hit with sched_ext: a task with SCX_SLICE_INF on a
> > nohz_full CPU runs tickless until a per-CPU kworker runs there. The kworker
> > starts the fair server; once the server's zero-laxity timer fires while the
> > CPU is busy with the EXT task, the server is queued, and the kworker's next
> > wakeup sets the dependency. After the server is dequeued, the tick keeps
> > running. In a 4-vCPU QEMU guest with nohz_full=1-3 and HZ=1000, one
> > CPU-bound EXT task with SCX_SLICE_INF pinned to CPU 2 (scx_simple) takes
> > 333-1009 local timer interrupts/s, varying from run to run, after
> > "echo 1 > /proc/sys/vm/stat_refresh" (which queues work on every CPU),
> > and even before it, as kworkers run on the CPU periodically. With this
> > patch it takes 0-1/s. A single CPU-bound CFS task wasn't affected in this
> > test.
> > 
> > Restore the tick dependency update for servers in inc_dl_tasks() and
> > dec_dl_tasks(). Servers are still not counted in rq->nr_running, which is
> > what fixed the hotplug stall, so the stall doesn't come back. As
> > before the nr_running change, a queued server keeps the tick running on
> > a nohz_full CPU, consistent with how sched_can_stop_tick() treats
> > dl_nr_running.
> > 
> > Skip the update on an offline rq. sched_cpu_dying() stops the fair and
> > ext servers after CPUHP_AP_SMPCFD_DYING has flushed the CPU's irq_work
> > and CPUHP_AP_TICK_DYING has cleared its tick dependency mask. With both
> > servers queued, stopping the first one would see the other in
> > dl_nr_running, set the dependency and queue the local nohz_full kick
> > irq_work, which then doesn't run: it stays pending, so after the CPU
> > comes back online its nohz_full kicks are lost until some other irq_work
> > runs there. rq->online is already cleared by then
> > (sched_cpu_deactivate()), and the tick dependency of an offline CPU
> > doesn't matter.
> > 
> > Fixes: 52d15521eb75 ("sched/deadline: Don't count nr_running for dl_server proxy tasks")
> > Signed-off-by: Michal Blaszczyk <michalblk@google.com>
> > ---
> > 
> > Notes:
> >     v2:
> >     - Skip the tick dependency update for servers on an offline rq:
> >       sched_cpu_dying() stops them after CPUHP_AP_SMPCFD_DYING and
> >       CPUHP_AP_TICK_DYING, so a kick queued there would stay pending
> >       (Sashiko, Juri).
> >     - Drop the Change-Id.
> >     - Rebase onto tip/sched/core.
> >     
> >     v1: https://lore.kernel.org/all/20261209111510.346562-1-michalblk@google.com/
> >     
> >     An alternative to the rq->online check would be for
> >     tick_nohz_dep_set_cpu() not to kick an offline CPU (cpu_online() is
> >     already false when sched_cpu_dying() runs), which would cover any caller.
> >     I kept the change local to the dl_server path since that is the only
> >     caller known to get there; happy to move it if that's preferred.
> 
> Local is fine with me for the fix; hardening the tick side can come
> separately if Frederic wants it.

Checking rq->online looks good.

Setting a scheduler dependency to an offline CPU which, by definition, doesn't
have any task queued, doesn't make sense anyway. But yes, we could add a warning
if that happens.

Thanks.

-- 
Frederic Weisbecker
SUSE Labs
