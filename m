Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007046;
	b=F9RIxus2zrdkGQW0ao/O4R5foRpA6l0PPV5AJQ22QmMmFcZP9qq0hkRwdUAh6i2PJLBc
	 Raf1p5bUBrCxRHGuiEs/M06lv7+WxgEZ/77SdvSUFuNuZTb3VNhZUdQZfrLVXYDNFZwPz
	 32AY+WUUgOfu/MSXHW1WvndelSR7dgBYueL2rySTsHD4IiQXygD6s8uISFuYmKlT7GA5m
	 aZOadMwAN/hJCgKbATvDGQgXooQ03mRn3vAv8ZWQRqxo6+u1dd2ztiMiuULb8CrhnsWnK
	 C5InGVTIZmB3N6vpavFVbEWEAf+uoycSwhM1QMHL7BHcioxQcD3Mi1uGc/ze5v/NfyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007046;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ldrxc846qHWr7eUUdzf+E49d4l3A1XCG1+ftmlhTzZs=;
	b=aqDv3lB43ijUU7YAjdCr5p+7C48hKF1GbqWtrqjfCJ+/hy0p2HmwcETFzlfhbpGIK/Rc
	 86xGnC1OgUjCqn6is3cKAvIyx4LYdr9fvfoOQju+UVmmm8faOjF4Y2sdIVjMVyk4pj95a
	 itYqZmOvFQQnJPxvz4RK3hwOzh0/axboSW5axxYsA7n1Gqzz/SQWjhH3jg2lj82mDjeB+
	 P+h9tkgHc0FGz2OI/SCwpNCP9ajlYnEL0/qzNdwoXQ9lDF8x4pX/8vp3uNVYjAtDDDt8y
	 g8nD3subRDREOb1LDzdIz5k4rY64alyMDn+o2u1zSLvxpzFdJ4kYAgdcQJctux8J0kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=RZ3w51da;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBF7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=RZ3w51da
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Ldrxc846qHWr7eUUdzf+E49d4l3A1XCG1+ftmlhTzZs=; b=RZ3w51daYPS7jOV2eJ5YEbi4rH
	+gvoycnY6i2AGIT/+nR41Yc64zYKY3Yf1SmvnIJjRMxpCczX3jU1DStYT4U7J+mTEUnBQK5wrU4ml
	DvUNQOCT/It8sO57KkmfUYddAyWckWDF/RqDWFRNWgJwfNohoCwktjO1OSUlvXnhpIBJsxLMg/bgZ
	mWdqpCvGI7bVQLqg6dPKVEsrS4OfYKUFFTBrl3hpisCZV193YSiQs/5edaYgNRTpoDPssEGS7JcZ+
	4YZia7gR3BYPeylSiEpD+mAwRlR3Uja3eRisyqF2pK/OsccOL20naVEEybIK1PXGBPV6eKKBKhIP0
	QIbR9Zdw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3cQ-00000002qLg-1nTI;
	Fri, 11 Dec 2026 16:37:14 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E20E0300454; Fri, 11 Dec 2026 17:37:12 +0100 (CET)
Date: Fri, 11 Dec 2026 17:37:12 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
Cc: jstultz@google.com, mingo@redhat.com, kprateek.nayak@amd.com,
	tglx@linutronix.de, juri.lelli@redhat.com,
	vincent.guittot@linaro.org, vschneid@redhat.com,
	suleiman@google.com, arighi@nvidia.com, hannes@cmpxchg.org,
	Metin.Kaya@arm.com, dietmar.eggemann@arm.com, rostedt@goodmis.org,
	zezeozue@google.com, longman@redhat.com, boqun.feng@gmail.com,
	paulmck@kernel.org, joelagnelf@nvidia.com, qyousef@layalina.io,
	xuewen.yan94@gmail.com, kuyo.chang@mediatek.com, hupu.gm@gmail.com,
	soolaugust@gmail.com, sh_def@163.com, sh@gentwo.org,
	kernel-team@android.com, linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: Re: [PATCH v34 14/14] sched/proxy: Add deactivated (sleeping) owner
 handling to find_proxy_task()
Message-ID: <20261211163712.GG2668804@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-15-jstultz@google.com>
 <20261202083057.2073247-1-zhanxusheng1024@gmail.com>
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
In-Reply-To: <20261202083057.2073247-1-zhanxusheng1024@gmail.com>

On Wed, Dec 02, 2026 at 04:30:57PM +0800, Zhan Xusheng wrote:
> Hi John,
> 
> On Wed, Dec 02, 2026 at 03:52:42AM +0000, John Stultz wrote:
> >  		ttwu_queue(p, cpu, wake_flags);
> >  	}
> >  out:
> > +	if (woken)
> > +		activate_blocked_waiters(cpu_rq(task_cpu(p)), p, wake_flags);
> 
> When the owner goes through the wakelist, this can run before the
> owner is activated, and a donor can then be queued on the owner after
> the list was taken:
> 
>   CPU0: ttwu(owner)             CPU1: find_proxy_task(donor)
>     ttwu_queue_wakelist(owner)
>     activate_blocked_waiters()
>       blocked_head is empty
>                                   !owner->on_rq
>                                   lock owner->blocked_lock
>                                   !owner->on_rq
>                                   proxy_enqueue_on_owner()
>   CPU2: sched_ttwu_pending()
>     activate_task(owner)

Yes, I found the same.

I have tried very hard to ensure:

 - we first enqueue the 'real' task (owner in the above)
 - we enqueue all waiters in the same rq->lock section.

Not sure how well I succeeded, but it boots.
