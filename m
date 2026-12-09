Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821995;
	b=NvBsJRTeAT8MpTx+WeewC3S45U1nItOSWMnPcgAfBeoTg02366yNyiAHkRZKVav2Y3e+
	 h++Xc/Yash1AadywBLFyEy7/6tAfgZgnL/o3uYG6LJZtOEd9ZaVLMyXcB7gCx7Y5eFX/T
	 x/isDR7IMVKOJTRpT4EtJXZC++vj0ylHFuv2IP60RkyVAJeTLsErkCBPCJoho6HiRGXGm
	 opeY6J0NSBitUQf1THdc8VsmCzx/yapxseDPIEzIRGcUdhVDtOfHuDhAH70Z67coATSsk
	 5Pwkd3vlG6Wx/g2QPUGa0QEYpl4uhu6wUzlkCgGT6Pi4t6ouuKFy56wrIU4FZmgWV7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821995;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZTNmzEvE02iEGW5im9MHFiK1UJUXN5Faj581CIhnMyM=;
	b=WeDcbaVfFi+YXHRJNBc/F/ZzSaE6dXZiLcexW+ZZ/7+z+BF9etG3XfqqAUgXb7Ow08gF
	 3w+wuQa79ps5Sdv+8GLu6CZX9a0CgmUCeM6Y+G+pgS+CbSWvziK11vbmEnra8i6i8S1+n
	 pyZsg47+5jg66kjuWFkfd5K/yJpBN0Dkm6UjvenggV9bN6F/gmX7C7BqZkYXFItHAR492
	 PTaZFS7hJuKokQd5Fp/IpWHwT5cF5PanMuswl1+urxVS6eNIYXcAAdxKRu9CzuS2jcjJ3
	 ueL1ypcln5GSV+q3KCSnSEsTJOBtmCAel5Iud3mYtWflPHwnHqmhNjvXne0cw3QwUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=WAF0+Xox;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF79606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF79606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=WAF0+Xox
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ZTNmzEvE02iEGW5im9MHFiK1UJUXN5Faj581CIhnMyM=; b=WAF0+Xox4JOBc2RmeUg7fFPQac
	TexUxkOMZ21BMLBVbQOVmbcV/9S6D3Cj+oAzcUhwdQZOXt+emEZ/E8JqZOT2a1PvtbU5Cq1bigaDD
	CsGSjp8fEai+m7ioe9yemJ7x138MwYHKPHrus3LyPtCa6/JtD9wlkqqtc835rLeWAhrcUqfgiGFeL
	2wcZlrS8FOJWOCZ1Ru+Xcs3ZGqvLjTBRBX873XOeW2pSNjt00Y4FtgxqY9eaKyLzJK6lc5EdegYlq
	XQETgpks/hOu5egG9GPI1LEB+Evf5xkKTwibzW80uICxswXHncAuDv0oYzFN3SQMZ67GfEbC/6dKP
	e9ODda1w==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHTb-00000006oJA-1Ipp;
	Wed, 09 Dec 2026 13:12:55 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E01F1300607; Wed, 09 Dec 2026 14:12:53 +0100 (CET)
Date: Wed, 9 Dec 2026 14:12:53 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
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
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>,
	Hui Su <sh_def@163.com>,
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	kernel-team@android.com
Subject: Re: [PATCH v34 05/14] sched/proxy: Clear blocked_donor when the
 donor stops donating
Message-ID: <20261209131253.GA2668804@noisy.programming.kicks-ass.net>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-6-jstultz@google.com>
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
In-Reply-To: <20261202035248.1210026-6-jstultz@google.com>

On Wed, Dec 02, 2026 at 03:52:33AM +0000, John Stultz wrote:
> From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> 
> find_proxy_task() sets owner->blocked_donor to the task that donates to
> the owner. __mutex_unlock_slowpath() reads current->blocked_donor to
> hand the mutex to that task. The comment of the field says that it is
> set in schedule() and only stable under preempt_disable(). So the
> pointer is valid until the owner schedules again.
> 
> But the donor can stop donating while the owner keeps running. It is
> woken, 

I are is confused; owner->blocked_donor is per necessity a blocked task.

Per patch #3, any such task waking will cause a reschedule. And thus we
re-evaluate the whole thing.

> or a change of its scheduling class

This one is fun. But I'm not immediately seeing how its a problem. That
is, we should reschedule if the priority of a blocked task changes,
simply to re-evaluate the proxy chain, but without a wakeup, the task
cannot go away.

> or of its affinity takes it off the runqueue. 

Changing the affinity of a blocked task like this should not affect
anything as long as it is on the blocked chain. Such changes should only
take effect once it wakes up again.

> The owner keeps its blocked_donor until it schedules.
> Meanwhile the donor can run on another CPU and exit.
> 
> This would be a use after free: __mutex_unlock_slowpath() would take
> the blocked_lock of a freed task. It was found by reading the code,
> and has not been reproduced. The owner must stay in the kernel without
> scheduling for as long as the donor needs to exit and be freed.

I'm not entirely sure I see this working; per #3 any wakeup, which is
required to exit, will cause a reschedule.


What am I missing?
