Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893505;
	b=5g0uvFNHVH+2g59mpk3kFoDph0iIwRUYEEZLZYVte9+SVU6JleKrcjC7pUWHjBCk99rT
	 NpZzXLrrno2a980T+qBDW6aNJtl24XGYB4Rb93xXJZg9ECCAGWVjNqdBxiDS0Q/MZhHVJ
	 PFi1HqRQW4qa/9pxL7Dbf1agHZlS7EIbYyTqOioYxgAgbYuybwZ8TAgNJWyN0IYtv1/4h
	 US66+JPqSvd+wZh2aJMd8StGZtfRyNhGOS2RSsD/pPeyVJ80crskKs0eONwuk5bwTyB+Q
	 5Vq2mKVYTwQY1RpJCCZJxOuV5KwODrw9hI4vHKq09GZ0SozWhuAh1qtIBSiNBs4CCvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893505;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=P9lQWM7SUoq9+Bn8+ZvFwX9oPDuz3jkQjw3eId8hzOU=;
	b=aAaAjrWoHayFf8hCfuFFiz6Zh4IFvcdWnq3msV2wNzpfVRUkQMubVc9gmyTnBqXZU6+2
	 D/D9uH5aDOHx0NjTLRqQC6jMTtrlbd9BBuoCGlzQTfMHX9CQoDdUhB9qxp93AQ61p4yn9
	 6iR3BXXVII7JvzsSnwwvByzHv8UUIvLYpA8/iUd3HwPNL3cw5eu4noi1Z55giXdslekeV
	 meeohbK4U+SNZB70nfsLYYF5iErtoOoW3pk0zONkNn7MVhs7PK1RNtJsT2guqF9WEjA9R
	 EGLKIXlJcS2nUpStDbsKAyFTYmNua1kLADgqcTUg/j8XfE1guTEdiwKHFtjcDjljljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=QNQvbYKf;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30949606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30949606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=QNQvbYKf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=P9lQWM7SUoq9+Bn8+ZvFwX9oPDuz3jkQjw3eId8hzOU=; b=QNQvbYKfPnGRe83rCtFbje4rB1
	aPGMiJlSkkUcqO1FcR3qJxAva/GXDjeWzwOsn1tRB5mn9mbqMkd0N+ci8OPw5w/pQ5VR9lmm8Vki0
	/rOymUWFdpOwgK2YpRPlML8HtT2I0hkD0RfW9RNiHuuBxHr/x8iBtKCMNZJwe7YQjs/ARRHLfAQkS
	kWyBPMaWWWzS1Mfl9jVZ0N9iEE9ECp8rRuwhMPf05TUVtZT6Y+ExzntYMe1CYbQMyJxo9Y6XIpIU4
	T5JfQY/htLg1EAye+F/6mr8Ne2ZJxL6uuoxWxxYfuwg8o7cl7TH4ZK2Mto091jeb9GIMfAnQa0mnj
	+WjCt7OQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xba55-00000001nYo-3uok;
	Thu, 10 Dec 2026 09:04:51 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 0C9313003F4; Thu, 10 Dec 2026 10:04:51 +0100 (CET)
Date: Thu, 10 Dec 2026 10:04:50 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>,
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
	Zhan Xusheng <zhanxusheng@xiaomi.com>, Hui Su <sh_def@163.com>,
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	kernel-team@android.com
Subject: Re: [PATCH v34 10/14] sched/proxy: Break cyclic proxy chains by
 deactivating blocked tasks
Message-ID: <20261210090450.GH2668564@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-11-jstultz@google.com>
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
In-Reply-To: <20261202035248.1210026-11-jstultz@google.com>

On Wed, Dec 02, 2026 at 03:52:38AM +0000, John Stultz wrote:
> From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
> 
> find_proxy_task() follows the blocked_on/owner chain for a
> blocked donor. If the chain forms a cycle, __schedule() can keep
> walking the same chain while holding rq->lock.
> 
> Kernel locks are not allowed to have cycles (except ww_mutexes,
> which we handle properly), so this logic isn't likely to trip
> unless a bad driver has incorrect locking (which lockdep should
> detect). However, eventually we want to have proxy-enabled
> futexes, where we can't control userland's locking, and will
> need to avoid wasting cpu time iterating around a cycle.

Yeah, lets not do this. Futex gets to ensure it never introduces a
cycle; then we don't have to deal with them.
