Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382274;
	b=mnzIlunP2dADGiQilgkKGgg03evgVTlydjm2cjGf7b2cRpxG9+0xx03EBKhEldRcNk7j
	 8eieKWxUoYJ0XbPp7v2fPbHIya1vsl8ni510jmxIZMLxdYnvcfBNUm0wsy0qCF/L4aVrP
	 gMwSMMn48KbY4WbV/NgHcXRRBg4eEVbZw9q32ioxTqgmm64c5tNlAr/VxAKsQ06iqUGNJ
	 4zNFaTWhjDESDADMBeSEkbFEust9M1eI3BMNdcLYe69CXhkn3lJGYLpKQTWCVQFnZlw+u
	 mHE4oRbWcwx6yBRaNdsymKV58OenydYdHfJRJms3ApqUpqeAkTI0Jn19z4Ab98A4M2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382274;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=e/xt7kuCjUMeaARusJLRoE+b6gZeZnfPItviWLJVpew=;
	b=3WajexQvRg2M5F0yzJmmrq4mKVuQ4yM0CbWENdTlSnAckEubeVBcycJaNBhRGD72oxpC
	 4GMieBScDGSmYS1V/f569eIVNCu5spJxSzMoPAZpxN05I+HGFZrNvAcJ2UvfdTXzDaQJb
	 aZL+ob0aNdz4z251Bqy9Qm0GAC9Sc5U2jwm/Jk32P8DaMBb73guF8aRVuJNwao683ipxE
	 mA4CrJsWXuUMSMckgeyfbu7vCdvlm7PiyGxyGN69LVmxkFX91Opao/eM+fAVyDPg5hdDj
	 DEgrEIMOdqre2qbWo/bSRHSzPiIvAE/KWgkogjfQWIANt8B0VG1Buiq36CxdP2UMg+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=APWLSltV;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFF1606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFF1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=APWLSltV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=e/xt7kuCjUMeaARusJLRoE+b6gZeZnfPItviWLJVpew=; b=APWLSltVBDvDwUg2CiukSGyFSf
	Q2d7j2OQSdqSnMIOu0e29Ohu8I0bAfMOQE4L0Kycpl+gHgi+FeJsQ+dQhFQo/z1oK5g71GK1os6px
	x36LgUW33/imEv/xIEK0kefWNeFlXrKyPqpaWjoMtZZXzAiKkdG3dYnNz8+agnhDC6K6gdYOc/AIH
	C2VcNe2UBTZ0dr/WIspRll0KL3su7ujjCOemNbWng2ZhOUMlPclZgY+ZtyvEURYaY0c1Lw+WcO58N
	EQg0Cfz50DdDdwVKC4BQuYOzZxpzzUQsicptwJd6l6vk+rM6OCEM9U1gEz2rAjgw3JnBSFA2GSdku
	/DNTT9Nw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZR5P-0000000EIa7-0RqX;
	Fri, 04 Dec 2026 11:04:19 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 95E883006DD; Fri, 04 Dec 2026 12:04:17 +0100 (CET)
Date: Fri, 4 Dec 2026 12:04:17 +0100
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
Message-ID: <20261204110417.GS2668804@noisy.programming.kicks-ass.net>
References: <20261125193735.qrxCdHTx@linutronix.de>
 <20261126104049.GC49833@noisy.programming.kicks-ass.net>
 <20261128172430.69629-1-kmehltretter@gmail.com>
 <20261202144240.GG2668564@noisy.programming.kicks-ass.net>
 <axDIghJxSZK_eoV2@gmail.com>
 <20261203130519.GC677025@noisy.programming.kicks-ass.net>
 <20261203141949.JSxiFc7A@linutronix.de>
 <20261203143355.GD677025@noisy.programming.kicks-ass.net>
 <20261203153738.GF83911@noisy.programming.kicks-ass.net>
 <20261203174246.q5_fUNj8@linutronix.de>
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
In-Reply-To: <20261203174246.q5_fUNj8@linutronix.de>

On Thu, Dec 03, 2026 at 06:42:46PM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-03 16:37:38 [+0100], Peter Zijlstra wrote:
> > > \o/
> > > 
> > > OK, let me go split this into a few patches and commit somewhere.
> > 
> > git://git.kernel.org/pub/scm/linux/kernel/git/peterz/queue.git sched/urgent
> 
> Still works. Mind to fold the snippet at the bottom?

Done, thanks!
