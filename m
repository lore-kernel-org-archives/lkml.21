Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609898;
	b=27gf43LHxmHFdTTcBXDAmRRvUrFefGqM6f/b343g+aT8pu7XHqeQ2FohikZ3icvzQHrn
	 e7kVwxmA6bsnqKd/IBh+w5GPxY1GjJQCaX4geIaHqo50VlgyP4Rsenzn4jLAoHKrq/bmZ
	 l9qmMFrQzPqdhv1KJerPuwE9+85dkO/EL7yExWTSOI/ikTF+U91riN8aCL4rd2pyk6xGX
	 u598eMJdd6POZHMgd7qoLvw1suLqJSv95E2hM3ZQOM0fthWYyUxJMO37MUbY1VpPgLDG/
	 SQGBH/SPPt99qxvX6D1P400KpFCqpNc35doZ6NuiWOGUNvMrNsQCvcBvh7D0cbHUsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609898;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PNUze79cF9q55y9UpEUK4pi+0X6pKwpKFokDBsvMyWI=;
	b=AyoBWrRjA+Q9LLsi0h0Hbwt2dRcBAwlt0bPhfI2vTE8Zkk2KY/V9A0XMoKpNjXFwi8uc
	 by0J5AEpKEMXRxUWbiCsItPI9cDpL39/wlrHHwRs+pMU7PAstYtzK2rrGsOZNHhdCAvll
	 t/FO5CwlQzIzBDwH3bGb4zauIbJWdHOni6E4ZmwVv+GAuigHUd24cot4p8wufUcatEhoY
	 N0KsImFTrSArapOPho7oRvRHA26EAUZfRw21QHEol8pkG/rBVGEA+MejEP8d7Eh6IE4kc
	 4zaEK8ALl0nFF93yMMvKpkYD7RcvpJYomGi/rU6GVsdvE1hRHMcMjkIP4UZEw3gxIbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=sxFBVPjS;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61696606A684;
	Fri, 18 Dec 2026 16:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61696606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=sxFBVPjS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=PNUze79cF9q55y9UpEUK4pi+0X6pKwpKFokDBsvMyWI=; b=sxFBVPjSPwYIKgO+SeTOBg3BWT
	SSQAw6K6PiBuT8360voo7gt79bjwPUH1NGmvRSm/bJHVGfbiCXrZv+mghCqDB2xtnCbFXruLapSkV
	tYubykaCJUXVjHWE2KVoL61r4wJ2MzWuUf8XrTjqnYKEteKg/NJXLoDMPl+Gd/DYjvHNvR/QGLaMP
	US8+Av4JakhBghfKVfc0WzfZ3jllFVYh36jNmxfdr1Uw9t//9uV5K4HDZrhHLy8ipUcvgHAx34YLZ
	F44Bj4//xsi7lW3K7/4oJ03o6rbPN8pVfDQ3ec5tiXZSAM+4YD1TMCV/sPpbBBVhIIucRWsJZzS0l
	xB2tjwyw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaRu-00000001qG7-1fWt;
	Fri, 18 Dec 2026 16:04:50 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 0619F300621; Fri, 18 Dec 2026 17:04:49 +0100 (CET)
Date: Fri, 18 Dec 2026 17:04:48 +0100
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
Message-ID: <20261218160448.GA2013804@noisy.programming.kicks-ass.net>
References: <aWilDYZ8S-yoZA9u@templeofstupid.com>
 <20261218155307.2243751-1-rkeilty@meta.com>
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
In-Reply-To: <20261218155307.2243751-1-rkeilty@meta.com>

On Fri, Dec 18, 2026 at 07:53:07AM -0800, Rick Keilty wrote:
> Hi all,
> 
> We're hitting this in production at Meta on arm64 KVM hosts (Neoverse
> V2), on 6.18 and more often on 7.3. It's the same signature Peng
> reported: a NULL dereference in update_cfs_rq_h_load() from the wakeup
> path, with p->pi_lock held and no NUMA balancing involved.
> 
> f85fd15b0da7 never reached Linus, and it no longer applies after
> 85570f10a4c6 ("sched/eevdf: Move to a single runqueue"), which removed
> the sched_delayed block around it. Was it dropped because of the
> questions below?
> 

9e3fa63360bc ("sched/fair: Rework/fix task_h_load()")

Should have cured this upstream, no?
