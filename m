Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415538;
	b=gWtUT4B4DSapRfjAPbEzYJRU/DivRRzoMa5yAQi2mBxfxZeSspxKf21xxjeYxSQOR44H
	 rejd4JAlN+56Az5Xyqc5/+e0NylvR8hjGBKYf0nU5RldqB3PUWRgcxB8nxMp44lzdbnk2
	 xUD4tCdgTU/q9ZcIj8tTeIu0H+IzZbDxuGl9tlUhDdSuFLVJZoJIvKYzDg/hcXWRdYB1F
	 GUs/dhR5ZE90zhtQy2BpIgZhzBAlXxujTl7leMTfuc0jlEqGVjBAxE2mq1048ySW+0IPQ
	 szHD/vWdsFpi40Y0AOqCwU/dcINnx3Y2Q5a+tQO0ZF9Gbis6q2ySHm4jnj/8d0bOtNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415538;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
	b=Pjw0Q4ZWOcX4yO+W/sMhGQuJ2K23g91UeSPgT4sEqfCV5/XTl1Qqg4TAjPrA0pkiwIn8
	 t2SySDKmOPFhLnR1oxO8FkCDZMMfLccjUcU5nuGuZM03rMNIXq864+UWMITb4ks9Ee4vj
	 aCkrsEdRFvdUokIg1r0lPbzpsHWNiWU4a5KQxjfCyr1T47IAqkIH/R/EoIsIijAGGyYWG
	 O+JQUNgBbfsMTI6+DeCt3J+2ltRf3n8znL9Y9RoahosECTaLsHjnrEnHufThQgG8XtaRS
	 PVJdBFvHszTSi+GMPPfxNW5dk3k0v2IBDupBeTb92iDPy2YwfewNrrBykftoyFqfRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7tCuYhj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JYUeSjVZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF71606C090
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF71606C090
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7tCuYhj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JYUeSjVZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797415536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
	b=N7tCuYhjt+sU/aG/3QQGkVwO81xFP6syVa2Nj3dzWB9JsgvW3dzPjZgtVld/9pJgqeV61h
	aSnoOevLdp7xRBhVDEcb6w9M/gwaUvFoLv2uSH2SzgR/5uhbXZ22EuWMtx46UPyzaF6x2F
	j2Y47g8whAKBwQ3L3kwBOfEDSLgYGbM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-379-fmom1GW0OOSIZSNncSj5Mw-1; Wed, 16 Dec 2026 10:05:35 +0000
X-MC-Unique: fmom1GW0OOSIZSNncSj5Mw-1
X-Mimecast-MFC-AGG-ID: fmom1GW0OOSIZSNncSj5Mw_1797415534
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso15197885e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797415534; x=1798020334; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
        b=JYUeSjVZMKEMpbnbP1Fscp79miLfXzyOuFZoxBPb3CgDq9aj12m1cHkVWr6S+dSeKr
         UgLOeOo1CB3oj+GIZtC7lJmTAL/dPxGTWNvO/BtSIXNCi1yxFFvaBDnmVtJq+hNaInMM
         mtx/NrCPQy0MLbOq0zTWYSITz47CyIzzYXE46OMX3Jzvc4O1OUXQGRemlQguN/5pWpCX
         yTXZQ5jm1yHjdAHoyJD9PzK+cS1j5DyKIiPPq7fykazGaUNG/KF37iCvI6GntuvXj3ps
         tHI7obDKFz6M+RC50PcXke+ybVUnVq/9WoWP6JzSor8LB5FpArjFy0YwW5+BiWFJQ2k7
         o6Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415534; x=1798020334;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
        b=ODYX36e0IaXrHofqrjPTtKKtkhnQ2vEXK4CY3Nny+fSp9ZRw1zup2EvcXV6KUI9Yfj
         T+3YDASnfTNJq5r15S3TMh6bkJJyhtNHYVDE858MLedpgSdHl3jJOHPvBXNK7JwvdiYF
         DYpEeIasHKrXJysguGaYAvT89x/L9JAx5Z8K6xpVynFsGbhHPxbaAbCtJCJx0Htjawfn
         rQG8f1ms1QLiym4xoS3QCxoPTuaILhQgz6X/U61m946+x/F23/NJvIXrCN/T3/Lvp6TC
         wfaEbF4j0qHpzUIYSKTDdzGFbvWViSHY9jkM2BT6P66h/wL7MRmkSw0YF9hSlK/elvwV
         weYQ==
X-Forwarded-Encrypted: i=1; AL+hErFmkhUagxTRTxO9Ato1osZ/dx6P9NddFwGDAmwk4cUcwyyUA3fIRRiZoyIXRazjyAwEcQfuPKzMTpgFhzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGebhTwGFkYgPW+0OQvzwyagadEj7spWMGox5bMKuWsuC2PzNy9
	P11ygQRCjX4CcXokndiL7q9J/X3F/LI254kH8waJMFE1g6icXfuIOnjVVn2/thu2xnbBxbzpwdF
	drX4vX3q2HuGoeijmg/8lp/4+TtttijC+GW1VcXUU7gowFK2l4Kk7xsW+lrIAY6MpSw==
X-Gm-Gg: AZFdTZdNDWArLD839mU6ZyZjH6WPHrlLwuGb2fgThvw+aBh1IhO8bwSRn8AJQrjkku0
	su6PgOIvM9gyNzdB9n+SdynJ2TKL0GOyClCrUW02JC+hUgQFdodFFMkbL2QioFtgBw0xz9jiVbt
	P8IdU9R09dgvZ+FDqeDtCEC9TZbH8EaRe3d39xwV5STs+/pB16mkfEGXuexYmLxzKltetVus0HN
	2gNSNn3fd3TDuZCUpLhoRLGjnw0U5AD3yqamZdSXgIaCSG+lcQObRIuzirLyWDWxnVmvJbESvyd
	00+kNsfTkKLd4xyqhed8C0h0977evFuO9qWLb5PSZslYWYhwgybknFGkDla0D43N2bnJ/VlUS+n
	5rq5V3o0McGpeD3uYOdBQXuMU3csmMHif2Z3HTYswvDwi0kmHSnVC2tciC6w4tAMdi52UQ86vYJ
	2gN4v+/VfPK6RhPg==
X-Received: by 2002:a05:600c:8715:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bd936d0d33mr29804015e9.33.1797415533376;
        Wed, 16 Dec 2026 02:05:33 -0800 (PST)
X-Received: by 2002:a05:600c:8715:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bd936d0d33mr29803345e9.33.1797415532665;
        Wed, 16 Dec 2026 02:05:32 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm125362885e9.13.2026.12.16.02.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:05:32 -0800 (PST)
Date: Wed, 16 Dec 2026 11:05:29 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <ayJiaah7DHdkGxK4@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
 <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
 <20261215140421.GD2160990@noisy.programming.kicks-ass.net>
 <20261215141556.TA42_0KW@linutronix.de>
 <20261216075633.GE2160990@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261216075633.GE2160990@noisy.programming.kicks-ass.net>

On 16/12/26 08:56, Peter Zijlstra wrote:
> On Tue, Dec 15, 2026 at 03:15:56PM +0100, Sebastian Andrzej Siewior wrote:
> > On 2026-12-15 15:04:21 [+0100], Peter Zijlstra wrote:
> > > On Tue, Dec 15, 2026 at 03:00:57PM +0100, Juri Lelli wrote:
> > > 
> > > > > 
> > > > > I am all for it if the interface suits everyone. Not sure if we want to
> > > > > move both interfaces at once or one after the other. But they look
> > > > > reasonable enough to pick them for the v8.
> > > > 
> > > > Not sure either. Would be nice to hear what Peter and others think about
> > > > it.
> > > 
> > > I wanted to sit on the debugfs interface until we get that whole
> > > rt-on-deadline-server thing sorted. By then we'll hopefully have a
> > > better idea of what our interface requirements actually are.
> > 
> > What do you mean by that? Don't we have this already as the fair-server
> > or do I miss something?
> 
> That all lives in /debugfs and is per cpu. This is one global control
> and then we get cgroup controls that are looking to be a single file
> where you can write granular (read per-cpu) or global things into.
> Something we can probably use for the fair/ext servers too.
> 
> It would be nice; if we're going to break things (like moving procfs to
> sysfs will be) to make sure they're all aligned.
> 
> Also, at this point I'm not sure what remains of the global setting
> beyond perhaps disabling bandwidth control entirely -- ideally we'd get
> rid of that option and limit it to inside a server.
> 
> This then completely removes the need for this global knob.
> 
> Anyway, once we have all the pieces in place, we should look at what the
> full interface actually should look like.
> 
> Have all the various server controls take the same format; remove
> redundant settings, etc.

Just so everybody following this discussion know, I just replied to the HCBS
(rt-on-daedline-server) thread trying to summarize the interface
discussion (including global controls for dl-servers):

https://lore.kernel.org/lkml/ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb/

Thanks,
Juri
