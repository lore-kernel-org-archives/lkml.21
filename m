Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353707;
	b=MrGTMe9SUhBZyy/Xz+h/NqC9rq+EWxRVVgsOQCtywECZEcTOlUadP83KtUj9BvJeQD3b
	 1opO7oNsBkye5FYTxfh+Lm8EgxmCeZHxYKhDbW+VSWmJrGv0mz5bB7SgdQsIJ/tScgDUt
	 O7FrVnRQ6REEgkMv57D1f4KPFzzfiV7yrXvL9eVHfY7TEJoHZS24BJtMFdrUqhO721Cce
	 9aHT0xHlSlN6Rtkm5hpWT1TUl2CcQe6YOUk68sfmigx1/TxmXryE1N7jkXZnHvQ4TZKNR
	 jVZyscRu6c9h3CnJdrZHBggP/qH4iYbsPyAEYMVgIXl9Zdttp9ZHMOMJJ9Uoq96ffVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353707;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GsnUFKUyV5acyZEeEWIPCY+VeLd8t67ofNLHOAiD2do=;
	b=oTrajYoWYlZEGRLXk+wFFHsriqzSLgDFsxk1dQvBkmeT4D+KPSOfW3WtXBgo5tOqQ4uK
	 NrronS//zr1WxLeyG2GnsR+grYK4+poRT+cNPLCqOZeaY7lna0qqqEJYPNuXwckpMsJCc
	 S5b6ucDW78Nsn9ZGfEJEn+ExVmxYwOLkdEy26Pj6MYWdQQcYaFfBy4OLvQFi8M1beTe+6
	 RsOJ0Ct0GUbTGt8M0Xty2r5xpKMjzEUNlN20s4sk62QbBkc802TEbmgKUgKKTVE+NMuHL
	 r3GdyggpJzfM3wMsDPnXvccyJbbTGQ3BleIekry8NeoK+NytQWqWa3Q8OxOx2ozaCew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z+KbqO94;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=K3p1PBUy;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E95606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z+KbqO94;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=K3p1PBUy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797353705;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GsnUFKUyV5acyZEeEWIPCY+VeLd8t67ofNLHOAiD2do=;
	b=Z+KbqO94PjTTJSrEV4VciWTbxoQykJoHq+hSwmlLUW+tpDDw3my4Cz3iTQRt9Ydv8XxDDK
	YmzjHaVDOwSWpPQAAsz9e00YiDVWDUa3W7fYOZ8q+CVpFGoYh7VvmwEZkV5I04k08aY+7K
	1cTe6UG6+uaaL0T1SHSJ3URRraHkerY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-686-wqBtCxalOQyjHwUNBCf2Iw-1; Tue, 15 Dec 2026 16:55:02 +0000
X-MC-Unique: wqBtCxalOQyjHwUNBCf2Iw-1
X-Mimecast-MFC-AGG-ID: wqBtCxalOQyjHwUNBCf2Iw_1797353701
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd84319f38so7476855e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797353701; x=1797958501; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GsnUFKUyV5acyZEeEWIPCY+VeLd8t67ofNLHOAiD2do=;
        b=K3p1PBUy105t/DLB4cw4aD944yspZuMloJUTvMLCo1QZhb6JFDWABzURqOeF1vOa1H
         kzN/BL5VdYVe6JXNB48t5XfWrnPL2N1DJuA33vScYf+Lbu4r8RuEPipvePQUJwo6dexI
         6MDSZ/39csxRhW1R/9SWLMtvbwrUfRIokEHAEZx2LKBqem8MaDvXUEeGbowM2MP1ZsEa
         hLh/nL26DarvyHFnS8JfKsyk0jwIKXBCrI4MYBXlFgVt8JeFb1/f+DWfY6RQ1HiSzAcX
         wqfKvHhkOyJFJ2qDfMnzvIY4GKOqnFSUb+zoGCpkQQwV9sufhHr98Z635rUu4kLXjdIj
         tjbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353701; x=1797958501;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GsnUFKUyV5acyZEeEWIPCY+VeLd8t67ofNLHOAiD2do=;
        b=MrEEwmSUd9/y9OmfBMz3t88kbqTYAALJjvYsS6t5Ej9KX8pVrI2kB8c9CP7mAKOp03
         AAwUwN39QgvvZJyIn3T0ODeISi4ugo5zb7wM3TL+p6rEsiKYNkXFVB6ylA0n2kjU1QXv
         E6o78Rbs2XJd5GuEN1XjjUqui1A1tbN0uN8vHdUDozV9aoGvMXs2/zh3d+hrtoIGtPvV
         BtmcxKA5qYdBydjBn6DqR2oMcWwPnMLrwQZNXgzHcRVrpkApFA3SpC8XbencFSJeIPVv
         Jw4jXKY8ca+sQBGb7VNptDukEps/C0Tcn3KYSpiQsipDYOK9cEWiHIrx7f0btVZsNFua
         db/w==
X-Forwarded-Encrypted: i=1; AL+hErE+NZivoJk6hL9Y4+HJBijcdPRPPSP556+/dGGcFIJB3lGZiGag9R6xjLXE4SZKgvJnVLZW/O4sicrfGXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDkQJkoUlHWPELMS+2vAHughuV0TM8x4uigH64U38VOfNFz6yu
	fPQyynFIN46cEkFqx1KRgfEnPy8DHyycnZk8b5/OYecns9IQFiz2BEV3yc1wIe7dXhJVR3jTMob
	yIAdlgnIyhbDaXjxG9D5w/sqgnjh1wvlAL9fr7NuogYR4/9T211OJyFk8704mxIxMTw==
X-Gm-Gg: AZFdTZdYNX4vVVczBpZLDfz0H6ivWonGD+Y7zirh860OtnjKz/JVqpYc2GqJ3oGrP1y
	+3ZP2CLeh8xiUqNSpHcrQWiChGYCuYXuaJJDQ0/tU/W3vRJ9ckEAe/3ujAGwvywU0RG2ePyaVdS
	ywEXS22j55Wh7CRNg6uwhFQ0Ho6wC6vcWQsGKNeeapFxJnyJR4ezo8UNAT6tQ4RGo6VkgI7NHmI
	pk6xKMOo4588rWmaIfOn42mCEYbtPelMGvQAZDRmqlcbn5wEBUprjweJF0UOQNwWFCbPC0q7JLl
	Tjc0FhZpiIBmD3UEkJ1fJlUwNSA/BdhFyM+8AzW1Mg8La0Uvh5ABx2T84ZlJGF7wNGAOdpyhBg2
	EoUeMNLL6GbndhL50tjGoCPNNvzxQ1KQEY2sJJtqJfEivdpPaFCl1xLcyx4EwdKYp+cmoZK93uW
	GerxcvzYpqrqDtzQ==
X-Received: by 2002:a05:600d:11:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bd8c2e4224mr40144445e9.35.1797353701345;
        Tue, 15 Dec 2026 08:55:01 -0800 (PST)
X-Received: by 2002:a05:600d:11:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bd8c2e4224mr40144035e9.35.1797353700872;
        Tue, 15 Dec 2026 08:55:00 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm5208316f8f.10.2026.12.15.08.54.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:55:00 -0800 (PST)
Date: Tue, 15 Dec 2026 17:54:58 +0100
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
Subject: Re: [PATCH v2] sched/deadline: Update the tick dependency when a
 dl_server is (de)queued
Message-ID: <ayFw4o0fSD4_ZzGW@jlelli-thinkpadt14gen4.remote.csb>
References: <20261215153044.1181809-1-michalblk@google.com>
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
In-Reply-To: <20261215153044.1181809-1-michalblk@google.com>

Hello,

On 15/12/26 15:30, Michal Blaszczyk wrote:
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
> Skip the update on an offline rq. sched_cpu_dying() stops the fair and
> ext servers after CPUHP_AP_SMPCFD_DYING has flushed the CPU's irq_work
> and CPUHP_AP_TICK_DYING has cleared its tick dependency mask. With both
> servers queued, stopping the first one would see the other in
> dl_nr_running, set the dependency and queue the local nohz_full kick
> irq_work, which then doesn't run: it stays pending, so after the CPU
> comes back online its nohz_full kicks are lost until some other irq_work
> runs there. rq->online is already cleared by then
> (sched_cpu_deactivate()), and the tick dependency of an offline CPU
> doesn't matter.
> 
> Fixes: 52d15521eb75 ("sched/deadline: Don't count nr_running for dl_server proxy tasks")
> Signed-off-by: Michal Blaszczyk <michalblk@google.com>
> ---
> 
> Notes:
>     v2:
>     - Skip the tick dependency update for servers on an offline rq:
>       sched_cpu_dying() stops them after CPUHP_AP_SMPCFD_DYING and
>       CPUHP_AP_TICK_DYING, so a kick queued there would stay pending
>       (Sashiko, Juri).
>     - Drop the Change-Id.
>     - Rebase onto tip/sched/core.
>     
>     v1: https://lore.kernel.org/all/20261209111510.346562-1-michalblk@google.com/
>     
>     An alternative to the rq->online check would be for
>     tick_nohz_dep_set_cpu() not to kick an offline CPU (cpu_online() is
>     already false when sched_cpu_dying() runs), which would cover any caller.
>     I kept the change local to the dl_server path since that is the only
>     caller known to get there; happy to move it if that's preferred.

Local is fine with me for the fix; hardening the tick side can come
separately if Frederic wants it.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
