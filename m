Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903672;
	b=sbJmc9Yu8jEyKbs1c9YCnJFYLZHtqjf/ylwTupb7au/Gz5vMeI7OxXMgVVrjr+khDOuK
	 x1tWjS92Q9vd7CYV9NNalIcHvy3W2wO0Sjb+OTu0TzlYIxtV9Iwr0owGUxFBBja2sQpQI
	 PwwfXmmNShj+Sr7JUAFVapF1SCx93XIszm9KyqCVlBO1zY+cFHMcChV0lW0dU/dnfXpsN
	 pzCe29yvShWpyoTzAI0OR0I/65LgUvkNc5xiJApYoehh8BDs0DJfl632REwWOMEUQrfnk
	 MkXWXenwm/RxIj8eKWlLRYTqDKKRDUtSn16hjW87in6bp3sTu4H18pWOC5fkELDFvCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903672;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9/3OF/AUVZ7IGieiP6SVbJSPzw1faGNDVdg1cbPm8p8=;
	b=mfWEbbQkqMuCgAnbC8Qst6oPgeZHlBtLiM6Tj5cNUTQJFPn3GkxSVqDTbSH7+/I+rryb
	 bCGHpAn5o9f6WPneACjUYOD87Hl+EFQFSuYnoUpnvoy5P7sWFK4uz7hErtTxjQHPXsC5f
	 XdBLZ5MLCTzKTMcUNPcGLPAVPypVMnD/zHji9JF1zSOEufJMD3X7QZWacuZ0Tqoy80ghr
	 cdJkW+luMTnpsoqUx8iiV1IySHP0D0oaeRQrE2SZlm+SXbPVOuQMPs6YbAWJSFiW5XUlO
	 /UhB+iMAYJexBgK8nrJvyQP+3fWDVH+MzHlhAbsd83pRMqzn3RCSy8IbV/6UdVQ2VoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Gp5fi9SV;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5B2606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5B2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Gp5fi9SV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=9/3OF/AUVZ7IGieiP6SVbJSPzw1faGNDVdg1cbPm8p8=; b=Gp5fi9SVUW6QP+L0FxYqKZTv0J
	ZfljhmBeRTmN+I3UbOiweohvufz9jcNsIY79TL6zJNo0NkHWpGZ3/+xD2xbsnbisNZ30iq59gi0f5
	+E9obk5cLNzqPsj9F3M8evqsSgVVRCPZV6hr1IkJHeDvBAJdBGpirrgNyh235dlgjBk50hNcOXBoR
	J5erMsl9nwtSCHW+/O3gOzF6ISzr7kRQ8WYCxMQ/b6TLOazU501uYGduBTFzPPK71u5ja4wSOYFZB
	WYh83pNCIZvt7Cfbb0W9gm81L4j5nw+1KejZRkKcUXMaOfqS8E5KtuTn7bN5BruyraY9r1GSd2Fpi
	Tsd4Bvdg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcj4-000000058YV-2Dwz;
	Thu, 10 Dec 2026 11:54:18 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 617863004CD; Thu, 10 Dec 2026 12:54:16 +0100 (CET)
Date: Thu, 10 Dec 2026 12:54:16 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Ingo Molnar <mingo@redhat.com>,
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
Subject: Re: [PATCH v34 09/14] sched/core: Activate blocked donor when no
 owner is found
Message-ID: <20261210115416.GJ2668564@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-10-jstultz@google.com>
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
In-Reply-To: <20261202035248.1210026-10-jstultz@google.com>

On Wed, Dec 02, 2026 at 03:52:37AM +0000, John Stultz wrote:
> From: K Prateek Nayak <kprateek.nayak@amd.com>
> 
> mutex_unlock_slowpath() follows:
> 
>     if (owner & MUTEX_FLAG_HANDOFF)
>         break /* ... and do __mutex_handoff() */
> 
>     if (atomic_long_try_cmpxchg_release(&lock->owner, &owner, __owner_flags(owner))) {
>         if (owner & MUTEX_FLAG_WAITERS)
>             break; /* ... and wake up the first waiter. */
> 
> MUTEX_FLAG_HANDOFF is only set by first-waiter after it has been woken
> up and in absence of MUTEX_FLAG_HANDOFF, the owner clears itself from
> the lock_word and wakes up the first waiter to try a
> __mutex_trylock_or_handoff().
> 
> MUTEX_FLAG_HANDOFF exists to prevent new optimistic spinners from
> trying to hijack the lock from waiter all the time and potentially
> starving them but it is not necessary for MUTEX_FLAG_HANDOFF to be
> always set in presence of a waiter.
> 
> If a blocked donor is deactivated when no owner is observed, it may not
> be woken up until it becomes the first waiter and is naturally woken up
> which breaks proxy in the interim.
> 
> Wake up the blocked donor and allow it to grab the lock when no owner is
> observed. If the task manages to grab the lock, the block chain will
> follow at the next proxy migration. If the task fails to grab the lock,
> same situation is restored and everyone migrated to the CPU of new
> owner.
> 
> Similarly, do the same for the NULL blocked_on/mutex pointer for
> consistency.

For some reason I found it very hard to understand the Changelog, but
the TL;DR seems to be to wake instead of block when either blocked_on ==
NULL or __mutex_owner() == NULL, because otherwise the task will get
stuck waiting for a FIFO wakeup that doesn't respect priority bits.

> This also lets us get rid of the early returns that Andrea pointed out
> were problematic for core scheduling.

As is, this is unintelligible. Not enough context and all that.

> Fixes: f13beb010e4a ("sched: Have try_to_wake_up() handle return-migration for PROXY_WAKING case")
> Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
> [jstultz: Extended activation for other cases, dropped early returns]
> Signed-off-by: John Stultz <jstultz@google.com>

The patch seems fine.
