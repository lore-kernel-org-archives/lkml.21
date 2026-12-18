Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604115;
	b=VO2txDq4zQdJaTpfzVcKFw8g7YC1uTpQlKiEivDexFGl5/hsDC40v1Jl2TP28H35jZ2c
	 5i6Djtzm7glF56ebPfCLcRuXr/pctWxzuyexCpYd2xufZPf/zsoBeH/iNDdL6Yd/pPeRo
	 ITF/nXSlJqjTDvOP1hEC2khHvMpTMo4tOugVE3ZmPp9u0MwMkdMbFEn/PR4McVv2+h2fs
	 y1XXkPXAC8uNK2bnOEl8tJWpJykUX2u4M4H6PGpX250XzQz/jQDBelu2DLQ+q7c/nriVc
	 REsg5pBQhCk6MGhMq5siF4OjnGdYYaRQ3UEMKc1F8hm0+Skeh/gJ3mfHwMJ9yG3wLLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604115;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
	b=hPxOZs05lxmYyE2FTgeka03PKYwi+/w0t6kSkUh+4RKRi/ILYKDUnokcpRVznk5k/JDP
	 4Qe4fBriJ9x6L2mo+IfwvyPXYZNQP+Lx0h9nwB1xHPrBpqvfPVcqVkzl4218MA6xWRzLt
	 TIZjj1qHH+HpiDuqh0ofay9hREdCNsUXKNFXX00RWaGaIZlA3hB0e/63aEDeio4KTcGQa
	 SdIhcdwqnLWLPPgCWstgkx0bC1NToqNairUTzhE6Zp2tbu+ugyXVY521a9v/HzkwDz+GE
	 mprGjnOVa62Xjk9TP7h7fu7KpX10ikbmu8OSPSJhgb7uNWSxiBS9IwOUHSfqBzhrevQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jr9UXHTU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="J1G91H5/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39B9606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39B9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jr9UXHTU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J1G91H5/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797604113;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
	b=Jr9UXHTUTWoK9qc0xK3KwKKAas1EaNGtjVELIDYIzXe5XkMcCjcWyUFiM7cfBb1tm/L1Ff
	Bh5Fr7zcGpnv9RS8dT9Zogmf8kyDagfvOGlCKHME2nrXHFJVNCxfoBO9Xd/MnZXsxXYQuV
	JUn+NMiLXNLzZ8ECmtuH0eqPjF93xkU=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-98-mUw8K8zyMbO1tzdJ6BCRug-1; Fri, 18 Dec 2026 14:28:31 +0000
X-MC-Unique: mUw8K8zyMbO1tzdJ6BCRug-1
X-Mimecast-MFC-AGG-ID: mUw8K8zyMbO1tzdJ6BCRug_1797604111
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso19951085e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797604110; x=1798208910; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
        b=J1G91H5/xn5US6V4FUwjx9Ad0FO+UHixWJ+a5sF/rYRsohc5NCQhgDZu4VoI7DYgGe
         kGpXr1IP5fVt9p9fF5S/GZKbeT6n6eZ0nxxnkUJtXu7n3KshbB3sWE4DIaDocaz2hjeL
         u0ztlo4fkBluaC2/iutJVLd44+Dkl35HQq/oJR5U0a2JwCpCYWYPIcRUdliFBWHgCCtR
         nb4kqLsUUeQSEhKY2T7Yr3IBAO5YzI1Z7rLlPxmQc6RU9Iwa7jw7mbN+A8WeCYBKkXti
         Px4Zaajj4DJdn+vqe72ikJu4ciE1udPxvTY1NKa12uYkTSLXp0iY3JkWINHJ9F9Js5IM
         gZjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604110; x=1798208910;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
        b=oVCM9oUSbOObJlx7y00jfLQKhjm9A0mxivMURhR5QF76uJEut1J/TcbqgtyZoaDxB5
         LobSJ4UWU9AUp6yiw3AX8q50XQx8aqNey3wxcRKsIpQG3N/IT02MEmam+j01+nNi0j7H
         fuUVcLuqTmfEnl9e7p2fJ4DGyqX9H5kTnVEATC3YXP6MG0XFPhNPLkiUvsaL7hVi4O/9
         quQvBtq026dTXgnjtrlhLTcm5oD4vrwIth4y0r0gS8PSbp6Ap0sGggMrjZOPUoC31moy
         fUuugKRgaSyZJwj5NnKLwica5Nbj/jdVSVmYt93RiQON09FOQ0pGiIa9c8YqHglGY89l
         2eEA==
X-Forwarded-Encrypted: i=1; AL+hErHd+qFUzNrC+dG9uKeHXIO5CgHF89Xqt59G3M+KdwVcD525vuc3ZURc60dSuKBXNOj7az8y+MRly3CSHuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZRYZ4mi2NwDyp0PxG8Ch5DJggHTrgM8pHmPSsYe0nC5z7/e1N
	7OMIF61kyg26ICR9w1AE7Lc7PqrO3yyCbAVFvcIS0rAfb4YfrU9TT+m7GBnMo5iDXv3jbnuohaP
	rHRVvVaRyBxMoyhpeILCE2OTPnnPkLwKvqOYpizlSdS+/OAhxrfxXspCNrcxNI450TA==
X-Gm-Gg: AZFdTZeDg6YJHFOQddsczJK6rS4OS4Af3rpoGkHpiNY37lTfOMJ9k/B8m17DANxcmBj
	FFWL6Ymaq01e+WsePDnv35D0pgvOg3fz21X37MYccRkunjDm3aaamPExiTmrToNWiYCN2I+jRwa
	CAouzhUXtkrIWd5I/Goqctpa4y+2zrEcSKzpJM5JuZjTsY8w5+E0VTwlj0xjTyrkR0QYyMMAAGt
	2vKhcGje6DU/x3NqK1ersAGLI8ybLTh7IScPYglAqDHEdT45fiTl+hNPGwLYKItf40SpkqP2EUa
	wJPlWwPZkTj4TtUQhMtabrqW+jXzJAT9FsmMcEOO5Oogjx46c+SlMmjKsGRtg4gZWlUp7BeCp+H
	zSDwYwzWn7YjWbrfmY1Sty2yIlyOfo7RZ/ZMhRL53s4ReQvFOQv1xehcRJJZ7eM0n0OvwgG3ais
	uWb/JunMKsuFecYw==
X-Received: by 2002:a05:600c:37c9:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bd9e0de91bmr83615975e9.28.1797604110504;
        Fri, 18 Dec 2026 06:28:30 -0800 (PST)
X-Received: by 2002:a05:600c:37c9:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bd9e0de91bmr83615355e9.28.1797604109893;
        Fri, 18 Dec 2026 06:28:29 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm19249253f8f.43.2026.12.18.06.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:28:28 -0800 (PST)
Date: Fri, 18 Dec 2026 15:28:26 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Matteo Martelli <matteo.martelli@codethink.co.uk>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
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
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v8 1/6] sched: Mark RT_GROUP_SCHED broken
Message-ID: <ayVDCmjSHEyViP3M@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de>
 <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb>
 <bca333612357088af0bbb46c53cbd9af@codethink.co.uk>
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
In-Reply-To: <bca333612357088af0bbb46c53cbd9af@codethink.co.uk>

On 18/12/26 15:20, Matteo Martelli wrote:
> 
> On Fri, 18 Dec 2026 13:34:45 +0100, Juri Lelli <juri.lelli@redhat.com> wrote:
> > Hello,
> > 
> > On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> > 
> > ...
> > 
> > >  The default values for sched_rt_period_us (1000000 or 1s) and
> > > -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> > > +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
> > >  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
> > >  real-time tasks will not lock up the machine but leave a little time to recover
> > >  it.  By setting runtime to -1 you'd get the old behaviour back.
> > 
> > Read on its own, this now says SCHED_OTHER gets nothing and nothing
> > protects it from run-away RT tasks, which isn't the case. The fair
> > server is set up per-rq whatever RT_GROUP_SCHED is, so fair tasks still
> > get their 5% (50ms/1s by default) also with RT_GROUP_SCHED enabled, in
> > root and child groups alike. So I believe I agree with Matteo's v7
> > comment. can't we say something like the following?
> > 
> >   The default values for sched_rt_period_us (1000000 or 1s) and
> >   sched_rt_runtime_us (1000000 or 1s) don't throttle RT tasks at the
> >   group level. Starvation of SCHED_OTHER tasks is prevented by the fair
> >   server, which reserves 5% of each CPU for them by default, see
> >   Documentation/scheduler/sched-deadline.rst.
> 
> +1 on this. It would also make sense with the rest of the sentence: "These
> defaults were chosen so that a run-away real-time tasks will not lock up the
> machine but leave a little time to recover it."
> 
> Otherwise that should probably be removed.

I'd remove it. It explained the old 950000 default; now the time to
recover comes from the fair server, not from these defaults.

> While at it, it might be better to clarify this too:
> "By setting runtime to -1 you'd get the old behaviour back."
> 
> It's not very clear what's the "old" behaviour at this point, maybe it'd just be
> better to say that -1 disables the throttling behaviour? If that's the case.

It is, plus SCHED_DEADLINE admission control, which shares the knob.
Something like:

  Setting sched_rt_runtime_us to -1 disables RT group throttling and
  SCHED_DEADLINE admission control. The fair server is not affected.

Thanks,
Juri
