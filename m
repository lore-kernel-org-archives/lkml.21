Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517847;
	b=kJJuWg2VyMsx4RtNm2yEMyFr1LFmyMEpJIceEdDCYfQ9Mt0IGeUn0TmWA5pdFGwCB29z
	 ylDvlsXVhf+ew/fUyZO/ZuBsroozNnK8vPKwMnNbnZvISfs/H3vievBSo1aHC7Xi+zsAe
	 EdCC/08Q/z/W5WielvLEOSHyuyes7jzTx5Iz4si6yRWBadPG2o5PGVcjV4tWZcuQAO/wN
	 L9o1O2tydsnzwJKN2BDZHMX8fGnTWl7vE7pZq8EmIuagdBwd2YDqlSYS8TaJ9RBR8Dxxc
	 f/Ty6y+FyEOMAVVnMKEMh8/qKvH7lku3nMtUcos7NIFVHW/lOIvi91lRz2zynvC1jNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517847;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wNvSqOMCGWGXRY/6MkALbisyzBAzLSE8BFzRnmQ5Sgg=;
	b=eFI0DSzySyd77juSLfQwP1q1pDV6Utrg1Jy/yufe3ibFze8GmeK+U2iwGjS2vcuiryAe
	 aXmy4mahhE5MvmWxrQ7KFJFqk0Qrj0iuNeKEM7Gll+RUrl1rmZP7XATI5iQ5A8XDsxLSs
	 QllVK8tjXoxCnQziQQESYG6hqRuLP46Uq83hGS6ked3G1T9BDqY0bjCzLqD6SYO1Oou4b
	 cEEE6ExLJu9MCSO7q4hkYOsjB8pKNrytGuTHYaV50jSktxwx/0GiMqSk7wvkESwEQEkIp
	 3jU6zP2rvf4gE4BgWVMd4dJQJCsOuoMVEMPnQbaTfx6ZhBEtyaQXY5x1MuvwXfqQTeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jTYJnQZr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="oC43/GJ2";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36AA606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36AA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jTYJnQZr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oC43/GJ2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797517845;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wNvSqOMCGWGXRY/6MkALbisyzBAzLSE8BFzRnmQ5Sgg=;
	b=jTYJnQZrMzvU9TCiicAOnXaUSfdI8DDNXbtLDGhOIgr2+m8sAbye4Lz1fkPdVJArPMoor6
	mSqKO692PqcRW7/sHo1s1c2KpBg2Twx/amOfBRXGaS7rA6qgb+V35ikhpjJ6IzJCqCIMRy
	xoJaDwTBCcEfm4iejhsr24q7ToUBmJ0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-226-m3P4Ix-hN9mgBy_Douo8_Q-1; Thu, 17 Dec 2026 14:30:44 +0000
X-MC-Unique: m3P4Ix-hN9mgBy_Douo8_Q-1
X-Mimecast-MFC-AGG-ID: m3P4Ix-hN9mgBy_Douo8_Q_1797517843
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e99ee03b6eso518331f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797517843; x=1798122643; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wNvSqOMCGWGXRY/6MkALbisyzBAzLSE8BFzRnmQ5Sgg=;
        b=oC43/GJ2zePT3tjaa7v7wOhXsGvribYcTqgT781Miyj5NW40r3rG9LSab0ohTF+riv
         zTwazpq7P9etxNcXd4C+rmIy/vHLgfN6xWKv1H6hF08mMEspV+juvVL1yPX96K7SiVqA
         Zojo0LgM69178n19paLgl7iQgxcOEGKDk4ilzmRvUpbQwnD/ryCSKU3EWRseh7T/ynoZ
         1RWpgIMqzg2vLp5bdVYX9NxNdd+6N11cGPCYjwVtpPiCvaevjNb0hvwCFlP4BIlC7hHG
         KfB2iqQ/1mrXaoLPSI2Iwl2DIA7grE4/6Ah+CF6Jl93ptMpRWifdFh3Yyv7OKKUmL7Az
         cu/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517843; x=1798122643;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNvSqOMCGWGXRY/6MkALbisyzBAzLSE8BFzRnmQ5Sgg=;
        b=dhruUQFD8DewUdnLgOohumzorL9BshHLhjrweT+VSvB+w9EPbUPj+1LLm9spSlXTn0
         i2IvdWuVcY3o5elHD3bIkIm+I1BkgOy7SK016iKOOEZyoID0EiP+hIrnaYrlbNbSl8hJ
         7ICNH/lZ2W6aH3BovGW5fRarXvXDw7JRAHEyhMmJDB+W7ADMrktouPTAW4QfIYKr8DKH
         LymJOMV4mYRJX5ksvPM9pW1RTHDtS9iuW2r3SNYqMXNfF+2e0birDDWJLJ2uDqt6kF4q
         4xF+xaKhgEJ3ZJsX4po2GVW2bEOf9XAvEnHgtEhWMg+eC7PdeQQZ8N+B732em0t0H/nz
         qVeA==
X-Forwarded-Encrypted: i=1; AL+hErHdncnGCbt+ntLETFzdfjeP4WAQ4YhD+VUyWbFkLxyhBD5G3A1Rl+g3ueuDwpLL5wlzs0tN89qjvLaniQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMd35qQrtWQIhqUeMHCJ1dDa9Lh/363r46bn3flBZBdmTSq2IF
	oycGTmhK7rkvxW/XAKHrB6EKm8X/3DY80//NzD0LPw7xTlWiEIaH3WsjuTbb6VgNt5k8/NSoEN+
	s/X77vKP+7S4Zv7ZMlfw8juB8eS4QQbIA21BJ4KAGvhofIHOTpnYmWAKbrX2KIBmcnQ==
X-Gm-Gg: AZFdTZeE+jkO+CSnWLcjXU+TbmmaIUN12pyAS6OzCgmEjwet70DorU7H4k1tAUUqj5a
	r01BIna2IlTvLjVLcHUy9SA2HEnGfcdEUR38NUMMWToUn3XyDF0ZhWF9KuehQtZPS9tj7hoC0GO
	Pek2befpU4+V4OdOWyKNyh/KxOJrtOooWtpWznPwU3SXr+WSl+B0VdJUi4NaKzqr+brz5YgQjx0
	qcUfubV7wtb40qfmXIxw3GJMR4nmr4EVdM7YB0q1rljFUaGzenW0BgN0dytEZXg2f/Kerz+/Kgy
	qPJDHBJY6j/NiDV1lT5rs2c2Lp7Y07g8f/Mz6JZwitOYGXB9nNG0sR0AEgG7R0HdOdO3qhg8dgi
	xXWfp/kh6u1FIswBCWmWyXdDpTUq+oTo6PLd0sD1YEvZ6KE0D3EitjzFgnZPl71tO+7W8P/isOm
	P5TRSkQg/25vhdmw==
X-Received: by 2002:a05:6000:1a86:b0:4eb:65e7:b4c1 with SMTP id ffacd0b85a97d-4ec1a883b3bmr3727023f8f.6.1797517842842;
        Thu, 17 Dec 2026 06:30:42 -0800 (PST)
X-Received: by 2002:a05:6000:1a86:b0:4eb:65e7:b4c1 with SMTP id ffacd0b85a97d-4ec1a883b3bmr3726974f8f.6.1797517842303;
        Thu, 17 Dec 2026 06:30:42 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm13112376f8f.24.2026.12.17.06.30.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:30:41 -0800 (PST)
Date: Thu, 17 Dec 2026 15:30:39 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/deadline: Do not register offline runqueues in
 cpupri/cpudl
Message-ID: <ayPyD7TDID1MRmCA@jlelli-thinkpadt14gen4.remote.csb>
References: <20261207144641.295484-1-keisuke.nishimura@inria.fr>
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
In-Reply-To: <20261207144641.295484-1-keisuke.nishimura@inria.fr>

Hello,

On 07/12/26 15:46, Keisuke Nishimura wrote:
> When a DL task is enqueued, cpupri of the CPU in the root domain is
> set to CPUPRI_HIGHER. When it is dequeued, cpupri is set to the highest
> priority among the remaining tasks.
> 
> When a CPU goes offline, set_rq_offline() sets its cpupri to
> CPUPRI_INVALID. However, DL tasks (e.g., the fair server) can still
> be enqueued and dequeued on the rq afterwards; inc_dl_deadline()
> and dec_dl_deadline() may overwrite CPUPRI_INVALID without checking
> rq->online.

Good catch, and the fix matches what inc/dec_rt_prio_smp() already do.
Please say in the changelog how a DL entity gets there: rq->online is
cleared in sched_cpu_deactivate() (and only set in sched_cpu_activate()
on the way up), while cpu_online() is still true, so cpuhp/N, ksoftirqd
and per-CPU kworkers keep running and start the fair server, and
sched_cpu_dying() stops it with the rq already offline.
rq_online_dl() rebuilds cpudl from earliest_dl.curr, which you keep
updating, so nothing is lost when the CPU comes back.

...

> @@ -2220,11 +2220,14 @@ static void inc_dl_deadline(struct dl_rq *dl_rq, u64 deadline)
>  
>  	if (dl_rq->earliest_dl.curr == 0 ||
>  	    dl_time_before(deadline, dl_rq->earliest_dl.curr)) {
> -		if (dl_rq->earliest_dl.curr == 0)
> -			cpupri_set(&rcu_dereference_root_domain(rq->rd)->cpupri, rq->cpu,
> -				   CPUPRI_HIGHER);
> +		if (rq->online) {
> +			struct root_domain *rd = rcu_dereference_root_domain(rq->rd);
> +
> +			if (dl_rq->earliest_dl.curr == 0)
> +				cpupri_set(&rd->cpupri, rq->cpu, CPUPRI_HIGHER);
> +			cpudl_set(&rd->cpudl, rq->cpu, deadline);
> +		}
>  		dl_rq->earliest_dl.curr = deadline;
> -		cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, deadline);
>  	}
>  }

Sashiko noticed [1] that this moves the earliest_dl.curr update after
cpudl_set(). dl_task_is_earliest_deadline() reads earliest_dl.curr
without the rq lock after cpudl_find() picked the CPU, and with
dl_nr_running already 1 and curr still 0 it returns false, so
find_lock_later_rq() gives up the push. The window already exists today
(dl_nr_running is incremented first, and the CPU is in free_cpus until
cpudl_set()), and the result is only a missed push, but there is no
need to widen it. Keeping the original order is also a smaller diff:

	if (rq->online && dl_rq->earliest_dl.curr == 0)
		cpupri_set(...CPUPRI_HIGHER);
	dl_rq->earliest_dl.curr = deadline;
	if (rq->online)
		cpudl_set(...);

The cpudl part does cause a visible problem. The fair server is
deferred, so it is only queued in that window if fair tasks of the CPU
were starved before the offline. Then sched_cpu_dying() dequeues it and
the enqueue on the way up, before sched_cpu_activate(), leaves
CPUPRI_HIGHER in the def_root_domain cpupri (which RT placement skips)
and an entry in its cpudl. With isolcpus=domain,2 and CPU 7 cycled that
way, a DL task allowed on CPUs 2 and 7, woken on 2 while an earlier
deadline task runs there, is placed on CPU 7, in the other root domain,
by find_later_rq(). It happens on tip sched/core and not with your
patch. I wrote deadline_bw_test cases for it and for your rd->online
patch [2], on top of tip sched/core. If they look useful, we could carry
them with the fixes.

So please mention cpudl in the changelog too, and add a second Fixes:
tag for it, as the unconditional cpudl_set() is older than b13772f81356:
6bfd6d72f51c5 ("sched/deadline: speed up SCHED_DEADLINE pushes with a
push-heap").

With that, feel free to add

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Mathieu (Cc-ed), this one is small and does not depend on the root
domain rework: would you be up for carrying it, with the cpudl test
(the second commit in [2]), in the first part I proposed to split out
(1-10 plus 42 and 43)? It applies on top of it. The first commit tests
the rd->online fix, so it would go with that one, on top of your 16.
Keisuke, would that work for you, keeping your authorship? Both patches
need a v2 with the changes above first, of course.

Thanks,
Juri

1 - https://sashiko.dev/#/patchset/20261207144641.295484-1-keisuke.nishimura@inria.fr
2 - https://github.com/jlelli/linux/commits/tests/dl-offline
