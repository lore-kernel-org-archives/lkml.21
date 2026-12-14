Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243247;
	b=C7fvFFlt2KVHVWJ7jE3QiNzI9LdXqIPkUl894VN+tT8K46Im59ZK1wjMLkt1B2b4F+b+
	 AcDZvbon4XvXxiEjtzJ2V7uLUrCZrYTqkoAUxTM7rSkTt6g/YOvpzPsbt9wqR/pNiVSE0
	 5jarF6cmxGpZyhlGmpNZnbJANWSjQtK9BNWy2dLFaGrFVrTSq1J7aGXZfjSj5S6afZ1K9
	 9FXgqeMLpeRrvPg+sKQMSXZ57O1tWYsKOdjiEtu7XJ7JMPiKFxQ67/5R10j1YVyWMANHO
	 W2ucygRaLYZnEek2gWj1lA8b3jWkZ5AlS7aIF5y/3i+V2O/Ub0hdNod/1WzKPDclljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243247;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=17c1CAz25/Ij6hxlqUD++NzuMZDCiHuNHEsqgWTUFhA=;
	b=kajRK5zCmGAXiL/zv98TOQ+jYa0CjtKyOfgGMQLHsHWCWyTjkZxArxLoymDr1TmsOjob
	 ag6q+OaaMaQ0pgXN1Bt1ZbP7P6J4PZYiiUtY824yvBKQT6dEmjCZwBg2QACBwQbSjUwki
	 MI/V/s96y88ic7J0a5mh+Z9j69FK6esYo1dSsHhv4cjQovw+ngPXYUExyeOpEcT3vatWn
	 25hqV0nDUfSt8fjrACQDzfIYtjP6kWaBDP+Cs0T9EZ1yk89O+XE1zCOg/pFQA1jqnthAN
	 j0PfQm9Kfq5L2cOtwBTfQNXGTYTxBaYWPPHSn9GnfJBFXvWIG5sQJrcqjM67M/3AT3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gc42ynBG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tW5DlpNg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63528606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63528606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gc42ynBG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tW5DlpNg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797243246;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=17c1CAz25/Ij6hxlqUD++NzuMZDCiHuNHEsqgWTUFhA=;
	b=Gc42ynBGVybC+QOUOWpdNNM0+49XMDbOPy6+vEAgiJxpXOk5iTG0bew9QICTVsKvY6mp8o
	7QNiO48JVtjwxfWO+yCUyw5WwsPyZb6cmI1cbS4f3apJ6ROliylm1SNQzPlBA3wI4UPxLt
	rVMSIMVMyfpmlVdXHtWFsQ0GLD4PFaU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-541-6Nu54kgCOC6mHznPm9LfRg-1; Mon, 14 Dec 2026 10:14:04 +0000
X-MC-Unique: 6Nu54kgCOC6mHznPm9LfRg-1
X-Mimecast-MFC-AGG-ID: 6Nu54kgCOC6mHznPm9LfRg_1797243238
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso21981655e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797243238; x=1797848038; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=17c1CAz25/Ij6hxlqUD++NzuMZDCiHuNHEsqgWTUFhA=;
        b=tW5DlpNgTxQF+CVkWKUh3G9SzUddLnDwl/YrvKc8Wh/Mu7FqalEAnSDTA2sTkaF9jw
         r0Pn7o1sWOX23ZG0SuZ3x+P1VeoI7b6CnyImESNqzXs3bCqQifmaNn/RR0NcRgcKrrOE
         GuuzXDeHanZaalLWP+MlsGa/h1i385RdWDNxXoNgj56IBV5Nz2vAxP9QHra0a55GT8yq
         3c9Yv+ES715X12C3tg41PnrUbpeLQa3xwYzKlUUte2TeREOalAPn6mG/WedvOaEUhxnb
         DKZ/cLcDDHehwWZ+kzJg7cuGKOiEYCCTCkLUp3Z8oMaivVcZ/5R3Nrt8Ojj23PAHUVxR
         cwfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243238; x=1797848038;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17c1CAz25/Ij6hxlqUD++NzuMZDCiHuNHEsqgWTUFhA=;
        b=Outs7SBiYVRbiDtn6rUN+9ns+T70QBuYuJbtQ0tSUXAvjYrO4DCjL2edskJXw8nK8R
         uClnPg3GULdXDAmSp5lkl7TmKQN3PlkRpz/XXFI0XyWIL+xhjje/pZE65SDefXegMcEs
         axdLaVXpJ5Db0TH6/NxJwobMU2n8Xp3suGbM0Kt1zuJjjHPWtoraUqtVVQpbyL9Gh6Xy
         THiDwK12iIZZUwEgn4mVqcz0ju/HiMSA50TTAZcmwRymcZCEUOONhUymGOY5Kmq5z/Wk
         42HuyZTzk7x27fajf5muM096IUu9Eqdp02BPuoPxITBZGJTym8msCSjHXL83YWBimAgc
         jESw==
X-Forwarded-Encrypted: i=1; AL+hErGzDkCJ8XzdmV2reEIm6lRA4MqhYiYsF+AojkIZdGeuzvkwufOfdP6jByKblEiV3hZfIBGVntk5eDb/Uq8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8c6hs0wQ+x4X00xhtUVpSWZrrm1cZ13pTgNm2laJA+JhTDxKGj
	XfgG3Jt8+dwiyUVDYlNtn7lfrrp/N8rYycsBPO4Ie1I0yjKkUYzwuVzLrq2qYHgLsioM6j/2Sri
	GEOdmVq73sO1x0sAbZKtdCZaojmr1BSRAnppIIFktDmuAYE2ykpkix+lQme2JCf21gw==
X-Gm-Gg: AZFdTZe9uKWIqpttWIGTD6X2wVEpIxOm+EJNmigUn3oGK4Ayz93e1kudvkFGZkwZ+FT
	XAAea+6akSNd2CCXN2fbmNhtK/xTYJPngT0j8lka7ilZfHIOo/2nnBDupUobLYqQt/agwkH/0d8
	PkdwRdc1FhKj7qeHY+pkiYoFuJzlVC8i++osrL9dfo13rq0YdVmi2mIdf0yMrpvVErvLYm15Q8j
	4nKgFdnD/V+hw3AylZ7xhoZO2ykAhK+qtmDDkccLz7oLf6AZIofZNwXMVIzelBa5IwlbWKxTqbk
	LynMLmFVX+CZEL5vSSSwzPFwZ49+27wkwKdzDuYUBBMeawTQNx+EsAMkXw2F7sbmgYkAkZpHF9g
	C7zV/5zCRpN0sk/jbcubzFM1cPIFhzRRem/+dsVo22NA2jJlZFC015SSASYjanw3j4JXTwULBKL
	xGKVmCOlGCXlxU+g==
X-Received: by 2002:a05:600c:b8d:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bc36818386mr99320615e9.3.1797243238080;
        Mon, 14 Dec 2026 02:13:58 -0800 (PST)
X-Received: by 2002:a05:600c:b8d:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bc36818386mr99320285e9.3.1797243237724;
        Mon, 14 Dec 2026 02:13:57 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd853ecdf7sm30577315e9.3.2026.12.14.02.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:13:56 -0800 (PST)
Date: Mon, 14 Dec 2026 11:13:54 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Michal Blaszczyk <michalblk@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/deadline: Update the tick dependency when a
 dl_server is (de)queued
Message-ID: <ax_BYnynvIbfBY8f@jlelli-thinkpadt14gen4.remote.csb>
References: <20261209111510.346562-1-michalblk@google.com>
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
In-Reply-To: <20261209111510.346562-1-michalblk@google.com>

Hello,

On 09/12/26 11:15, Michal Blaszczyk wrote:
> Commit 52d15521eb75 ("sched/deadline: Don't count nr_running for dl_server
> proxy tasks") fixed a CPU hotplug stall by no longer counting dl_servers in
> rq->nr_running: inc_dl_tasks() and dec_dl_tasks() skip add_nr_running()
> and sub_nr_running() for them. Those helpers also update the tick
> dependency, so since then nothing re-evaluates it when a server is queued
> or dequeued, although a queued server still counts in
> rq->dl.dl_nr_running, which sched_can_stop_tick() checks first.
> 
> If the dependency is evaluated while a server is queued, e.g. when a task
> is enqueued or dequeued, TICK_DEP_BIT_SCHED gets set and stays set after
> the server is dequeued, until something else updates the dependency. On a
> nohz_full CPU running a single task that could run tickless, nothing may
> do that for a long time and the tick keeps running at HZ.
> 
> This is easy to hit with sched_ext: a task with SCX_SLICE_INF on a
> nohz_full CPU runs tickless until a per-CPU kworker runs there. The kworker
> starts the fair server; once the server's zero-laxity timer fires while the
> CPU is busy with the EXT task, the server is queued, and the kworker's next
> wakeup sets the dependency. After the server is dequeued, the tick keeps
> running. In a 4-vCPU QEMU guest with nohz_full=1-3 and HZ=1000, one
> CPU-bound EXT task with SCX_SLICE_INF pinned to CPU 2 (scx_simple) takes
> 333-1009 local timer interrupts/s, varying from run to run, after
> "echo 1 > /proc/sys/vm/stat_refresh" (which queues work on every CPU),
> and even before it, as kworkers run on the CPU periodically. With this
> patch it takes 0-1/s. A single CPU-bound CFS task wasn't affected in this
> test.
> 
> Restore the tick dependency update for servers in inc_dl_tasks() and
> dec_dl_tasks(). Servers are still not counted in rq->nr_running, which is
> what fixed the hotplug stall, so the stall doesn't come back. As
> before the nr_running change, a queued server keeps the tick running on
> a nohz_full CPU, consistent with how sched_can_stop_tick() treats
> dl_nr_running.
> 
> Fixes: 52d15521eb75 ("sched/deadline: Don't count nr_running for dl_server proxy tasks")
> Signed-off-by: Michal Blaszczyk <michalblk@google.com>

Makes sense, thanks.

Sashiko flagged a CPU offline corner case [1] that I think is real, if
narrow. Skipping the update for !rq->online servers, as Sashiko
suggests, should be enough (or Frederic might prefer not kicking on an
offline CPU in tick_nohz_dep_set_cpu()).

> Change-Id: I575bd5c5fe3d7554677b9507a08f0344825f0c57

Please drop this in v2.

Thanks,
Juri

1 - https://sashiko.dev/#/patchset/20261209111510.346562-1-michalblk%40google.com
