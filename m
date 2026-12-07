Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665163;
	b=XIp3gJfesf9J1B+VIRvNoHPxR8RbynlaOXOBHa9JShXCv0HkTxhTidMC0OACxNtnrz0e
	 B4MJ/nThNDB/yDyvz/YKHq67Ti9QOGZKv53meQobgLN1IBaaXLeuyXABVE6GgX9MkUoIQ
	 Q53e7jiAqHyGoW6Tuu3hwG3+65cUf3faQp1n2POXC8OGV1mpDwM1b4pULTulVNAeRDvm1
	 yhZwmYki2L1QDAjin5hZYcVuZOv58XhQApitv7YGQqrrlhYmYa4+NsamwZ+aBt+6NWiT6
	 RB1hKCkqQtSP+LE/Nf5XiLAt8Rv5DyLoWUU38SUK8uPqeLgIEnHBiT7q9HNw2+tgbmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665163;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=JCyAmhq6Bd293ImAdilsBemm0hAGIhhu4xbEESAbUKw=;
	b=V886mke35NM69mQI+ZYYZJJtkDArPXQYSfn5x/MoBnVG1wf6BGBkycH3At+gyMMKJd5G
	 pV9222dbpQQS0cDI37l29WNjBv6NqkcT1HnNt/Lwo5yimiNW6ZkOgfGWuU+nwlgdEjLMb
	 hFr9gWL1Cgobn5K8TkTlpzAeUCEWrRlB2aHZWu3h4tLgcBfG150zbc/N2ZJikc6eXRSnz
	 mUlhy43L9fz3zgQiy5wGaw7HUQ1kMe94jDIsQZTD7DkNLm+VNSKPlvfKYvZMXi38umouX
	 1HVWrqBkG4jm7fbw26O+hDj8IYdSHg/ZkwlvRZeboJFon8K7wfPAERkx2JVjWzbL12g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjQhhaIL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE2E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjQhhaIL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C8E1F00936;
	Mon,  7 Dec 2026 17:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665162;
	bh=JCyAmhq6Bd293ImAdilsBemm0hAGIhhu4xbEESAbUKw=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=BjQhhaILRrfqwXY+oqv9lt5QP/7UBGZ+MS90ci3eMzT3jw2/M1pDUZR6L+AdX4iaC
	 D8W8XQU55iTAKUIibZ1sDoY7c6PAgp952jxx+Mp4i5TknClnoAV/CoCyO/UHKDYkfa
	 MkvGXhoUnRDmn+JG4KRr8lIpcTHXYn9REOpl6j2Pj9z2Kr4Kv6VsKInceRiUE94zXZ
	 EF5ZniBZ4/qdaFujV3/3P8r9Kq+161gIPjfO9c8I1lVZ/t7pMuFK/0A4lQ0saBOSOJ
	 1SgVCalJSE9oBzyzFiisN2v0C/VjmgiXDfym3cIH9Pe/xIXn4lvVIRi6vGph2E/vZz
	 OoF6uvSqklEHA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 3C2AFCE08D3; Mon,  7 Dec 2026 09:39:22 -0800 (PST)
Date: Mon, 7 Dec 2026 09:39:22 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <10523299-bfe9-4bee-aad2-d693a6045a83@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
 <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
 <axJ4opmpMaWVsIdc@tiehlicka>
 <0f8b0f83-6b5e-443b-9246-75064f09adc9@paulmck-laptop>
 <f5304122-a6a3-419d-b0bb-6ee183a39c19@paulmck-laptop>
 <axbGvNLbNQb8Wr5-@tiehlicka>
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
In-Reply-To: <axbGvNLbNQb8Wr5-@tiehlicka>

On Mon, Dec 07, 2026 at 03:46:20PM +0100, Michal Hocko wrote:
> On Sat 05-12-26 12:50:32, Paul E. McKenney wrote:
> > On Fri, Dec 04, 2026 at 08:37:13AM -0800, Paul E. McKenney wrote:
> > > On Fri, Dec 04, 2026 at 09:24:02AM +0100, Michal Hocko wrote:
> > 
> > [ . . . ]
> > 
> > > > Or pre-allocate so that it doesn't block from inside of the grace
> > > > period.
> > > 
> > > I used to do just that, until we encountered systems whose firmware
> > > claimed many more CPUs than actually existed, which caused people to
> > > complain about the resulting useless RCU kthreads.  :-(
> > > 
> > > As a result, now many allocations happen when given CPU first comes
> > > online.
> > > 
> > > > Anyway, thanks for the insight. I will drop the barrier from the
> > > > oom_reaper and also the global memory reclaim 
> > > > https://lore.kernel.org/all/20261202095450.296675-9-mhocko@kernel.org/T/#u
> > > 
> > > Would another approach be to prevent CPU hotplug during reclaim?
> > > Or at least across the rcu_barrier() call?  No, that just gets us more
> > > opportunities for deadlock between reclaim and CPU hotplug.  :-(
> > 
> > One thing that can be done with RCU as it exists today is to invoke
> > start_poll_synchronize_rcu_expedited(), which starts an expedited RCU
> > grace period.  Given Puranjay Mohan's recent contribution, this will
> > make RCU callbacks ready to invoke, or at least those that have already
> > been assigned a grace period.  This function uses queue_work(), but on
> > a WQ_MEM_RECLAIM workqueue.
> > 
> > If this is useful, it would not be hard to create a function that
> > assigned all currently queued RCU callbacks to a grace period, and
> > then invoked start_poll_synchronize_rcu_expedited().  This would
> > have the effect of an asynchronous counterpart to rcu_barrier().
> > 
> > Would that help?
> 
> I am not sure TBH. For the OOM synhronization part we will need
> something to wait for but have a forward guarantee (i.e. no potential
> dependency on the allocation path). Let's just keep things simple(r) for
> now. These rcu_barrier are mostly there to help out to prevent more oom
> killing if possible. I am not convinced/aware those are real problems hitting
> production systems. So if it is obviously (tm) safe to wait for rcu then
> we can do that but otherwise I wouldn't bend backwards to make it work.
> 
> Thanks for your help anyway.

OK, I will hold off until you guys tell me otherwise.  ;-)

							Thanx, Paul
