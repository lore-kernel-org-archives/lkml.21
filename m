Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308446;
	b=pLcXz1fcj8wmE1lM9LqNZhrp4efXEsvRyxrygG+c5PJjaJI/YaWGQe7QTKr6gwS/kiLo
	 FeT+gfOLlIU2LRXrHpQeDthkg57OPCYe1gS9XAXaDkm2oKyIHP06ecUknUiCrQ77sMINW
	 /3cv3sHuXrJvoLGPwo2qDvbVSiaIYw0hpx4Bf4eozI1F9f67Akqeo0wSbY0+Bg+DjEXEK
	 fNUf2rUs+lBoXGEXZfINfybWDkZhDq/CIRpBf/QS19K5QgDnRnUnAAjgls3ZwfvOEcbMR
	 dyHGXY6N/GKJS6V3weX2AulZuY2hdd9xFA6dD39JKXO8FXa7oC6SvmzNbSINYvZG5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308446;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=sH58j+WYTDcVwxNkUNxnlejPpNWZ75kKxrGDLAR3Xb0=;
	b=EyiXLGIJwF5L+PZXN9lnCmcYoUmBnTJjllQkKoWC1tmnX8jRVUTYpjXQL+giPoPe1alG
	 kin/nM0ZOfHrP/CI2ix2vogP0uJuKtG3pNFMClIUPTIuBmMZWD0JpLiW5FBp+4hj6KZ+u
	 6Vn3XfkMBscB+DdknbCn8jgo6mC4pmgYDl7HdUAheZeGD0wyrelcLQT6dOebuY25vNzLz
	 AbTBYW7Jkg7OCfXghy4Y4+1ANRJXC5xFUdflN1dypR8C6eJLPbQoLg/9OVvLdMQNKDNo9
	 xwLOm8o21ImOgNJdPSaPFg+OiYmvii8HWZYOpk3qXDRQ3ESpWbDB+CC5aOW8lUOvNDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=CiUafRWA;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA38606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA38606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=CiUafRWA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=sH58j+WYTDcVwxNkUNxnlejPpNWZ75kKxrGDLAR3Xb0=; b=CiUafRWAdZ/KACORDyzjRV9Anj
	g5t0hw3NZ47/bZ22frN5XdKtncp0CwPiMrWSvFt+k2fwLUlzszTrMBB6+oyjJjOsLgUXe2UnlaT+1
	3I72swNzG/ilUKOaZl4MmGSbBKYcptykT40/aEYL3b8tyOv6+xArpiFVe8gZJ7DkUnkdPAgL4+KCu
	BEAtD3s0dXPGUjLZ3rW8QN7vNmySYDWVGdMA41ZZdsyMyy0vk2bj02bPfSlS9oTM/C9dWlG6vVXZ6
	+GIbDqSDrhqljtOItDaMszIMaqHYC5M8HzMhfUFXHbrjE3S708BouZhPcJnANT9GuHfGs/atjSg6v
	A1a2uXjA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7si-00000006kJA-36yl;
	Thu, 03 Dec 2026 14:33:57 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 7B5DB30045A; Thu, 03 Dec 2026 15:33:55 +0100 (CET)
Date: Thu, 3 Dec 2026 15:33:55 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Karl Mehltretter <kmehltretter@gmail.com>, linux-kernel@vger.kernel.org,
	syzbot <syzbot+6835d5c11145e4f77057@syzkaller.appspotmail.com>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Subject: Re: [PATCH v3] sched: Reset cpumask if __migrate_task() failed for
 migration_cpu_stop()
Message-ID: <20261203143355.GD677025@noisy.programming.kicks-ass.net>
References: <20261120171658.Cf9qIU-Y@linutronix.de>
 <20261125172018.GD2668564@noisy.programming.kicks-ass.net>
 <20261125193735.qrxCdHTx@linutronix.de>
 <20261126104049.GC49833@noisy.programming.kicks-ass.net>
 <20261128172430.69629-1-kmehltretter@gmail.com>
 <20261202144240.GG2668564@noisy.programming.kicks-ass.net>
 <axDIghJxSZK_eoV2@gmail.com>
 <20261203130519.GC677025@noisy.programming.kicks-ass.net>
 <20261203141949.JSxiFc7A@linutronix.de>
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
In-Reply-To: <20261203141949.JSxiFc7A@linutronix.de>

On Thu, Dec 03, 2026 at 03:19:49PM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-03 14:05:19 [+0100], Peter Zijlstra wrote:
> > The below patch boots without burning the machine down.
> 
> It seems to work, I don't see any fallout.

\o/

OK, let me go split this into a few patches and commit somewhere.

> …
> > @@ -11326,7 +11314,7 @@ static int sched_non_preferred_cpu_push_
> >  		update_rq_clock(rq);
> >  
> >  		if (task_rq(p) == rq && task_on_rq_queued(p)) {
> There is now a 
> 	!is_migration_disabled(p))
> 
> here in tree as of rc5

Indeed there is.
