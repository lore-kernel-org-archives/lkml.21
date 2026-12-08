Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733968;
	b=Kqt9HeKfzLaEwbUjpzfauRGv1xGPkrw1XhEk6hS+AMEyY2hBjdks52LzSYOs7Jwcxv5b
	 ZmRq9y7FFIBapz+TwvUdRKQTxRbXO5NiuLNqNqaI8bf/X9CGBRsVGslGgVI6OUY6KFrVX
	 SmZ+kEFokDuP9nKnMzyR8j/t3mggWm2Ukn/lwZmPlEyorMOnXmAyDTOp/WxJouvBiqepr
	 AuLxUi1OeEd3ewyZuqHtZgVnsZ2nZQl5BvddXzL/Kevr8Kon4QxpVKvz4mWXrn0Hve/wc
	 QGuRwHRgCZhQbRDAhLKk17egnP9X7eqxe0lqlDgk9vRGEhNzuAzzqU7k/5kjgBuN+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733968;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=k9ERHtPwhhHFOlGxW2nTDfNs0T3GUpzL/yA68Mk+tBc=;
	b=mgXOoqfdiXSTC+JEEWX8R57z4EtUSsGNrFvX5ixKGOAkY3rM+Nhbmm+LHiHVFD3yX5Dr
	 QQxmNeopPqGMZPpza3A+4cLWSLsZH8rsg630qShGjgzmmpY3nGS3F11ZnDWIRxK3b0mVV
	 w3yZRVb9L3sc1hPsEyWb+N87Kjs7Xto3v77/z4+6+kbYJl95MfozvUxWLVwQW+9F2MrKB
	 EssvWjYnqE6rCDH/KmFeY78s1JyvpUcQvtJmmWSBHxRlwO7vLw1Ew0Gc5tXjH/nf7Tskm
	 kZtapHgUTJG9W2pmRN9Je/GxuIeoTeFZoD5wGnmZsX/nX0BrO6JLSmA7LjwOniZCdKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=eb0U2ABg;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575E4606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=eb0U2ABg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=k9ERHtPwhhHFOlGxW2nTDfNs0T3GUpzL/yA68Mk+tBc=; b=eb0U2ABgNp4u5OLjkFD8Y9ZEX2
	Nlh3hbgUxo7z/W7q25b9mjB001kj8jlfZFIguBz241zAMy9MzEl1q/jHPHauQZ8X/eKwJqihiKLfE
	divAnRSriNmEIvjr85q99lAcxND3JzzjLbJWHSqLbwQc3FcRFqhGABElgtmrerHVRyOlMqvg2QQTx
	i6S4XsoYdULQMXmj71ERi1Oy0JKeSaPj9lp7tL32GT58jLTGoGwKHDHhjlwfU4Gv/yYhRDD1cc57g
	jIbY7d8YQtXCVRzSaSNTjej/0Dm7W4CqulGsHRu270uD359gwzpGqYFamFBaqKHX08/UGQU0zTIpS
	H+HSloag==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauZq-0000000HNVI-2AJ8;
	Tue, 08 Dec 2026 12:45:50 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id BB2C1300324; Tue, 08 Dec 2026 13:45:48 +0100 (CET)
Date: Tue, 8 Dec 2026 13:45:48 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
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
Subject: Re: [PATCH v34 04/14] sched/proxy: Wake blocked RT and deadline
 tasks through the full path
Message-ID: <20261208124548.GZ2668804@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-5-jstultz@google.com>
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
In-Reply-To: <20261202035248.1210026-5-jstultz@google.com>

On Wed, Dec 02, 2026 at 03:52:32AM +0000, John Stultz wrote:
> From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> 
> With proxy execution, a task blocked on a mutex stays on its runqueue.
> The RT and deadline classes do not put such a task on their pushable
> lists. enqueue_task_rt() and put_prev_task_rt() skip a blocked task.
> enqueue_task_dl() and put_prev_task_dl() do the same. find_proxy_task()
> migrates it instead.
> 
> Commit 7918cf369361 ("sched/proxy: Only return migrate when needed")
> wakes a blocked task in place when it is still on its original CPU.
> That wake-up does no enqueue. It also skips select_task_rq() and the
> task_woken() method of the class. So the woken task is runnable, but it
> is not pushable, and no other CPU can pull it.
> 
> A SCHED_FIFO task woken this way waits behind a higher priority task
> while another CPU is idle. In a test on two CPUs, it ran 500ms after
> the mutex was released, when the higher priority task stopped. Without
> proxy execution it ran at once on the idle CPU. The test uses
> SCHED_FIFO. The deadline class has the same code path.
> 
> Fix this in proxy_needs_return(). An RT or deadline task takes the full
> wake-up path, as a task that was proxy-migrated does. The other classes
> keep the in-place wake-up.
> 
> Fixes: 7918cf369361 ("sched/proxy: Only return migrate when needed")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> [jstultz: Simplified the conditional check a touch]
> Signed-off-by: John Stultz <jstultz@google.com>
> ---
>  kernel/sched/core.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 9ba25925c928a..eb2ab495f1df0 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -3875,8 +3875,13 @@ static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
>  	 * only set p->wake_cpu when !p->on_rq, and since here p->on_rq, this
>  	 * will not apply. But if it did, this check is the safe way around
>  	 * and would migrate.
> +	 *
> +	 * The RT and deadline classes place a task at wake-up:
> +	 * select_task_rq(), the pushable list, a push to another CPU. An
> +	 * in-place wake-up skips all of that. So their tasks take the full
> +	 * wake-up path too.
>  	 */
> -	if (task_cpu(p) == p->wake_cpu)
> +	if (task_cpu(p) == p->wake_cpu && !rt_or_dl_task(p))
>  		return false;
>  
>  	scoped_guard(raw_spinlock, &p->blocked_lock) {

I suppose the proposed ENQUEUE_BLOCKED thing:

  https://patch.msgid.link/20260916091908.GG4121339%40noisy.programming.kicks-ass.net

might also help here. But sure, lets do this for now.


