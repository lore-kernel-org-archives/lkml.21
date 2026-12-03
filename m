Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312269;
	b=uqUR57AQ5YzmooanmhIm2/tDolANqtgJ0epI+jMKDil3ShyrwXax+DcL2Wl8rtIA2W//
	 WZz2KeMnmWtmEtzggNuby6zb9PHOvVlFEXqfBm7DPTCPOu1ZwNR39oxCqC3wcqjrjwxvm
	 t3RJh4BbUPBX3o+SEcJlzaoR4fIuX86A/2o8kNRKHDLPfiQgFqc3AZT0KtM3hVDUm0kY3
	 75FVwOMfl80p4poQcgalU+fescCTSuL3hZZikUwzAYYO59sRakN+vTJv7Wa7xnS0Llbnp
	 xe9A62pJcrYA/KDfsDr9HWA8kU/sw5sxEC1PSE5L/FL4UlbNG5a49nkVS5gpZeA5CrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312269;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6bYDyMOxt/ko6L/+ReVE15XJhW18g1z8aJYKoCjdNGM=;
	b=ikcO7gttY6va22664DjJBGok5vwc1NZQqb9x/NvDUxJwgsB/TG2CxAYqLnLcsOt4nuqf
	 8ui5HeFtl6yQ8XdXZCLPaqJFZd8Q40wpFkFieUw7pVP9q8TsHwlCFEj85eqiRgzxkKARi
	 PeiHxi5WOBHCB8f0QTtCZPzzVAoNoQs16z4+7Ni6XFl6IyThrYt/Oze/dfiJ0GrCxT6vV
	 1+3h8zUomZdron2Cz21Ef2ihSqN6Asjik9oFeTNfMduVVh1FueHXwoyEOOiHdo6t+8bD8
	 GtQJrafr1EuWMNuwhEcJvspnqdFwQgwkuCYk08TFUEySaN5K/Nj7OEqRbs4L3fTUkbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IvoGhoY3;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F78606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F78606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IvoGhoY3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=6bYDyMOxt/ko6L/+ReVE15XJhW18g1z8aJYKoCjdNGM=; b=IvoGhoY3hYD/C0NQsFf3J/O1CR
	zPf8KKLcJDfeMQx+XJOYY2q5zuTTDltRUpymS2SH/jndrt10U9G6+6mW46Sf9gKRObw+0DHxZ5yUv
	FS3AkOSnmXs4+iJ3MIfdOCsswK9muXO2s8/79cgeEcYj/JVT5KLIGrZhkIUE2EmcAMfzp/BoWeUZt
	qTOOpgEHmgCQqa+X5I7rIcvIyMqdHZOfok4SVK64WevhM0zESPCUlst+aFHK1SgsikaQUeTzcJCiv
	PAFVE7+Ur3YaJPec6saYid9gGRlcxyi5KBB7iGFf2Un3dSqesH/21aB6IL/DtTgnOCa2y9plVCG8n
	U72rC7kg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8sN-0000000DRCG-0igj;
	Thu, 03 Dec 2026 15:37:39 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 0DBDF300673; Thu, 03 Dec 2026 16:37:38 +0100 (CET)
Date: Thu, 3 Dec 2026 16:37:38 +0100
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
Message-ID: <20261203153738.GF83911@noisy.programming.kicks-ass.net>
References: <20261120171658.Cf9qIU-Y@linutronix.de>
 <20261125172018.GD2668564@noisy.programming.kicks-ass.net>
 <20261125193735.qrxCdHTx@linutronix.de>
 <20261126104049.GC49833@noisy.programming.kicks-ass.net>
 <20261128172430.69629-1-kmehltretter@gmail.com>
 <20261202144240.GG2668564@noisy.programming.kicks-ass.net>
 <axDIghJxSZK_eoV2@gmail.com>
 <20261203130519.GC677025@noisy.programming.kicks-ass.net>
 <20261203141949.JSxiFc7A@linutronix.de>
 <20261203143355.GD677025@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261203143355.GD677025@noisy.programming.kicks-ass.net>

On Thu, Dec 03, 2026 at 03:33:55PM +0100, Peter Zijlstra wrote:
> On Thu, Dec 03, 2026 at 03:19:49PM +0100, Sebastian Andrzej Siewior wrote:
> > On 2026-12-03 14:05:19 [+0100], Peter Zijlstra wrote:
> > > The below patch boots without burning the machine down.
> > 
> > It seems to work, I don't see any fallout.
> 
> \o/
> 
> OK, let me go split this into a few patches and commit somewhere.

git://git.kernel.org/pub/scm/linux/kernel/git/peterz/queue.git sched/urgent
