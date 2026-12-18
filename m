Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612879;
	b=gVXh/cm4WVurGCIYDloqA9NJND483O3gbsvxTVzSxlDtZ/Z7Y96wBfAZ/dOCgMwLe4V8
	 vOzi8s0hKvcGTdF4RH/Y36i8Q50j9+R3XUgCxVDVnSqBgdh470T3kj6Hs9QYCkNMWuJ/4
	 6RuatdLMY/czFO1NJaUOyHA6Q9dFTPF1IjG/N1n60+JYKBRbYNuojfapyg1dH5prpyfxc
	 JaKzr1NRbiNJz2r/mxGa7APGFkx3ltBvFbQQUjL8cwnjwYW6HfQd7Kxx2jWwqi5Hg4rgA
	 ov3sTqpRIG2XauJRqdWIQH1g/SlpJNqjheU6SI/v5VWADYLpN31Ccf609lC5DejphsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612879;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bdP/spKTSQh4Jgj2Xs9C7K5BqehTyImq4pfhZGjEg+8=;
	b=h40IJS2ZIdfptQx4fV1XXbfa0UO48se4Sh273SYNrwC/H1L3qsSGqxOzlRjim5DlGSuD
	 urIIX/ViVmIOBBHmJbwzQ5yK7TA//CwvPHX9quPyGve3sn4XitANzFFLIPhbIo5L8bIsT
	 8nYQfveUt4ZggJE1LcotTGg1NKowHd/Ew29+sCETzM5VaF5grY00ho3iidFhyelRykcGO
	 JwVGjONzttscKcWOVbHZI8wkn+/dFERYHsiOrEmRZ/DpvB2qvcdz1ciAFx3UMbUmartCo
	 sDOckV2rDUwelcXLsUVENWyWJNvheX/owrLotcAayqrbeKfdBx+QsiuDTs5wggfqGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Wh60gepv;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4108D606A32F;
	Fri, 18 Dec 2026 16:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4108D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Wh60gepv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=bdP/spKTSQh4Jgj2Xs9C7K5BqehTyImq4pfhZGjEg+8=; b=Wh60gepv0H91Th+2MxTVSbY87r
	JxvaalZaa/5AXqGKWRnRK107JTj68uGDfMlxIjp+ENdcDLwv0YFTf8Bvo9LH+i20aPwm0sO8HgNY8
	NwvX4MYI5/vyC0RcJ0o0f4ZrnVkWUdtsEfdPaCOvO5MnH+y1qUJzWlsPPSKV5bigSpckQrKfr9Mze
	qA4wT9P/VRcC8f9mWlg+DKcJiP4RgDWpmwjbCMN/Xp3ZIxmm4EvC9fY9DgwV/yjmXpp6b96dQEtMX
	D03uVlypDCpNQKZ42VzIyecsH4YMx3VP4F+ou7ag7p/iceFoTkXp6zv+nBC3o80yjPNsGjvUP8WbM
	HQnr42AQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebDv-00000008p8T-15ZJ;
	Fri, 18 Dec 2026 16:54:27 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id CEDD7300312; Fri, 18 Dec 2026 17:54:25 +0100 (CET)
Date: Fri, 18 Dec 2026 17:54:25 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Rick Keilty <rkeilty@meta.com>
Cc: Krister Johansen <kjlx@templeofstupid.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Cruz Zhao <CruzZhao@linux.alibaba.com>,
	Peng Wang <peng_wang@linux.alibaba.com>, mingo@kernel.org,
	tip-bot2@linutronix.de, x86@kernel.org,
	linux-kernel@vger.kernel.org, linux-tip-commits@vger.kernel.org
Subject: Re: [tip:sched/urgent] sched/fair: Clear ->h_load_next when
 unregistering a cgroup
Message-ID: <20261218165425.GB2013804@noisy.programming.kicks-ass.net>
References: <20261218160448.GA2013804@noisy.programming.kicks-ass.net>
 <20261218163126.2504064-1-rkeilty@meta.com>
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
In-Reply-To: <20261218163126.2504064-1-rkeilty@meta.com>

On Fri, Dec 18, 2026 at 08:31:26AM -0800, Rick Keilty wrote:
> On Fri, Dec 18, 2026 at 05:04:48PM +0100, Peter Zijlstra wrote:
> > On Fri, Dec 18, 2026 at 07:53:07AM -0800, Rick Keilty wrote:
> > > f85fd15b0da7 never reached Linus, and it no longer applies after
> > > 85570f10a4c6 ("sched/eevdf: Move to a single runqueue"), which removed
> > > the sched_delayed block around it. Was it dropped because of the
> > > questions below?
> >
> > 9e3fa63360bc ("sched/fair: Rework/fix task_h_load()")
> >
> > Should have cured this upstream, no?
> 
> Yes, it should. Sorry, I missed your series when I was hunting around
> for this. I'd only checked Linus's tree, and it's still in sched/core.

Right -- the patches are/were a bit intrusive since they re-architect
the whole thing. But my now I think its had enough runtime -- esp if you
give it a go on the fleet -- to have proven itself.

If you feel it is useful (7.3 was LTS?) you can backport them to 7.3, it
shouldn't be too hard I think.
