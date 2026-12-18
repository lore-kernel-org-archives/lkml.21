Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588051;
	b=hwnxV2WaLgB6x4g+zeMxHZJFYGiU3i5+XsHdeRQXBruK2a9sZypEoL7MKaY0RTclFppO
	 QaZLkfiDjzLKkE/honr89R0LQWr3dE8SkF3hGksE1YTPuI2Zu1qLYxZI44PGmsDJLKpbn
	 MqkjARlFlOXgJT9mlXELAYc7Cwar+jqU7QOyYGJfxvRRixjoEAPN/qh3WCdsbg9XZoFGw
	 ed5unksNSgmIJDoUsso3TmmEefGj4WzGPpemtvpCtqZ4S1R7QeJHhKryspSLuv7VyNyxv
	 Dbye8Ugz3a7uC69JAAodW6GxjEXUCuzOx02EgGKQkjtUe/ea7ihgPeORLLkeLYPqttg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588051;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=H73NiJHGNXfchfJHUhNkIO86TsOXgHTAsoNagycSKYk=;
	b=WQosuFP8Q8+nU4LfsRue1Mg9bYKANaZTBUgPm7yV1yHIJ/gQcOzhIzDaGfJTpHgx5Fsh
	 3Yw32MQuHf9yRhQH74BsFL0kQGL9JTnkEqp0oRFjdmYIVeIF6VaJDnlR6J4zWpy9fOQyN
	 DCevypb5LnsGdN14gnlRZZLT9wTytIHj0SBNhthDSNhVSefDbQDnN5uptsDInobQJdrVq
	 tPjaoFUbL0nQwokJQq8GtA8nh3Nt2t2Sv4956B8LLtdJhJnP+BFwvLG2WRe22NrYzE4Zh
	 Merr3w348i8+nnJ3pQ9EAuHPmckY9ObOF/LNZvJYMAXUPAOM/Vj0jdYV4NVivDy1+XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=RR3A3JRW;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC87606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=RR3A3JRW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=H73NiJHGNXfchfJHUhNkIO86TsOXgHTAsoNagycSKYk=; b=RR3A3JRWEdzUrUtbV0ubm3uMej
	zE4v3hEzSkx8AF1M8Spvzt1YxDkGqwox9EnSh99DxcVsD4UqQWR9IX+EmC+uVmuadPTmi0sVL+nxI
	dGBDRagm/DhYTrj5iycxPtF7c8pLEkVNa6d6F7lmrzthfJCZMdjOQqr/ztszaptI67v9P3PTHyyvf
	KOjddvqbQXJMNOUPDBag+fHfjdMqX6PcDH4J4ULneWS4egrHehu5ZLVGY1ZlltGQ786cM0YV4SMzG
	2OesuMsysMjvm3d8CTasjBGfOS67KqDSbZNV6S01Tzpm3C/KfzF6+zJg3lMMkcfBiOIg7w9FtluD/
	FvHupCiA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUlV-0000000A3co-3Im1;
	Fri, 18 Dec 2026 10:00:42 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 58012300C91; Fri, 18 Dec 2026 11:00:41 +0100 (CET)
Date: Fri, 18 Dec 2026 11:00:41 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	kernel-team@android.com
Subject: Re: [RFC][PATCH 0/4] A few proxy/deadline offline-migration fixes
Message-ID: <20261218100041.GB1480904@noisy.programming.kicks-ass.net>
References: <20261218065616.865477-1-jstultz@google.com>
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
In-Reply-To: <20261218065616.865477-1-jstultz@google.com>

On Fri, Dec 18, 2026 at 06:55:59AM +0000, John Stultz wrote:
> Hey all,
>   Recently I’ve been getting a fair number of AI review issues
> raised on my proxy-exec work, so I am hoping to put together a
> fixes-only proxy-exec release for that.
> 
> But as the patchlist has gotten long, and a fair number of the
> changes need more polish and proper changelogs, I figure I’d
> just share just a few of the dl offline migration edge cases
> along with a push_cpu_stop fix (based on tip/sched/core).
> 
> As always, let me know if you can see a better way to address
> these, as I do feel just in reading and detangling the AI review
> reports, they (always with such persuasive confidence!) sort of
> bias the reader towards a certain kind of narrow solution.
> 
> I’m almost out for the rest of the year, and I’m sure others are
> too, so while I wanted to send this along, I don’t expect anyone
> to actually look at them. I’ll resend in Jan, but any feedback
> before then is of course welcome.

Please double check against the patches from Maitheu; he's beeing
throwing Claude at all this for a while, and has a gazillion patches in
flight. Juri has been diligently working through them.
