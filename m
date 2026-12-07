Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654313;
	b=IdKhxmc/2Kkxk8r1lvUBpjvSqwCgJ9ZxtkK53thuloLVoMTCs/J0gVyOi4gkB5B7mPDv
	 vNDbSedsRnEB9QhSU6GF5kdl8f6mD/CdHDxSkE6AK+gk9SGHUR5FKi4dO/Nc2G6He/ZgW
	 3vuwmjiYCpI433jsLyd2ubmwlzFVEivTno17WQd9OE4hTwimkLEebPqtiyFNtJwiMSmYr
	 zv1/xXOiM+M2/LOr23ZJ3a5qn+TmgyLy6LVx/6UF6Fw2oujaTNr5sIWULwfoMpQqttrGY
	 n8A+w+zmFyVrPIbTiT3PYH29VQSWpKbO+6fFNkyHT4e9hUNiChlJh6/zcMeZbqS68eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654313;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5xOVS9Mz9V5qEKJyVMIjTG8SXy9Mqj13sMznikmchMY=;
	b=3Li4vb1VKNIqcRyV56aTWy7gscB/hG3TVlHmg7244MsChTz/r2Z91DUiwrsy5o8uZ8v5
	 LA2xuRcFg72OIIZBkojg65qy6/GXpHxI2EcMajFj4aDFjqhwri2KeDLbcn0iZc5b2FmLj
	 M63gDIksQL0qx0w4iSkpINbEcpYSlLA1LOmlyt5X1H3XcUWYPRz1grkix9EvZEzuqAops
	 XbKdyd3wHKTOiqAEOoqpjYTQD/VhHub6ME/nkj+2/GYkytpkDipr5Yy4SjDfUbJZPjAD0
	 5pXebJx5Vq7mtSD7ygtLwTQAjG7YQfo84ILnkHCicxbn2AJaY8Y8oN0nYDtQJRhKm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=osT5YygL;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56F5606A32D;
	Mon,  7 Dec 2026 14:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=osT5YygL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=5xOVS9Mz9V5qEKJyVMIjTG8SXy9Mqj13sMznikmchMY=; b=osT5YygLnodUeBFcYTMJnVx4bc
	YZp8dn297QDPj9AX6AaqZPyzqE9s30xVHpVaOIIyIs8UEqwEHxmhKRzNgXGeqhb3Qb4YBXJzpD3GN
	otZExrN2rEN8jx400eyiCI/V/imFlX/IsvwkTddbQmXfDFoHq3AfiplDDYhR15DgyyWPKQnR8mBAu
	V0e1ezXeEzb4Nm1nG1YpCThRTS28lOkUqyk7mZj8WOYcYsU/gJYXiN2iQXizA9gPgyp+0T1agCbiF
	JC9uOug6pr+rndIVYw/7JtQuhpSbvUG/rU+nqUKalc2ENN8BmGpBgsiIvVwk2FWH24fuGiiDW0mkh
	NzJnX/DQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZrE-0000000F2Ii-2uWm;
	Mon, 07 Dec 2026 14:38:24 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 8BDBC3002F8; Mon, 07 Dec 2026 15:38:23 +0100 (CET)
Date: Mon, 7 Dec 2026 15:38:23 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Ahmed Abdelraoof <araoof@amazon.de>
Cc: Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Ahmed Abdelraoof <araoof@amazon.com>
Subject: Re: [PATCH 0/4] sched/core: Core scheduling beyond SMT siblings
Message-ID: <20261207143823.GR2669272@noisy.programming.kicks-ass.net>
References: <20261203221307.86078-1-araoof@amazon.de>
 <20261205000348.GR2883950@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261205000348.GR2883950@noisy.programming.kicks-ass.net>

On Sat, Dec 05, 2026 at 01:03:48AM +0100, Peter Zijlstra wrote:
> On Thu, Dec 03, 2026 at 10:13:03PM +0000, Ahmed Abdelraoof wrote:
> > From: Ahmed Abdelraoof <araoof@amazon.com>
> > 
> > Core scheduling isolates tasks that distrust each other by never
> > running them simultaneously on CPUs that share microarchitectural
> > state. Today the isolation unit is hard-wired to the SMT sibling set.
> > 
> > New processors can share an L2 cache between pair of cores while
> > providing no SMT at all.

I'm not sure what you're on about here; but Intel Atom has been doing
this since Silvermont or something like that, more than a decade ago.
I'd hardly call that new. And I'm fairly sure you can find hardware that
had this long before that.

Ah, the Intel Core 2 Quad (Kentsfield, 2006) did this. It had 2x2
sharing L2. I used to have one of those chips for a good number of
years.

Gemini seems to think Power4 was one of the first multi-core chips with
shared L2, ca. 2001.

> There, the SMT sibling set reduces to a
> > single CPU, so core scheduling has nothing to isolate, while the
> > shared L2 exposes the same class of side channel one level up.
> > 
> > This series generalizes core scheduling to a configurable isolation
> > unit and adds support for cluster unit, which on x86 is the set of CPUs
> > sharing an L2. Two side-channel classes motivate this:
> > 
> > - Cache-based channels (Prime+Probe and friends): if an attacker and
> >   a victim can co-run on cores sharing an L2 between a small number of
> >   cores, a reliable cross-core channel exists. Restricting each cluster
> >   to same-cookie co-residency removes that concurrent precondition.
> >   Attacks that span a context switch remain out of scope, as they are
> >   for SMT core scheduling.
> > 
> > - Frequency-domain channels: one core's activity modulates the clock
> >   the whole cluster observes, leaking information without any cache
> >   traffic. This series does not attempt to mitigate that class; it is
> >   future work.
> 
> And next you want L3? :-(
> 
> Why are we worried about this L2 thing?

This; can you please provide details about what actual hardware you care
about and what exact side-channels and why we suddenly care?

I mean, the whole side-channel thing isn't new; people have known about
cache side channels for donkey years. And sure, with all the speculation
crap they've gotten more attention, but nothing should be quite as bad
as the whole L1TF thing.

So what side-channel bandwidth are you talking about vs what observed
overheads on what hardware.

Please, sell me this thing with numbers, because as you might well know,
I don't particularly like core sched very much and would rather see it
go rather than grow.


