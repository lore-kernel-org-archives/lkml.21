Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343269;
	b=Xs9cRfdCEh8sCDhcYfaKh3wrikCKqeWcULvCPg3ZkXvxHrkjFRwSS0M5XGfxbrkBESxt
	 RTKkDeDps54yTICAm908Kp9LJbxEG227ECSjukalQgsZepboV/jhPE+n6nO7RlbHXcsIL
	 KklH/B3Js61tC42Mqzj7VrQHU74ttSllFkMANo0BS/6rJjqBHwUmttFqOzML47fywQyTP
	 WGTXsDumUgFGh77kMMUAiSMLjMvDRyiN4iykH6f4/0qb4dClvhPcFy66XDZmTrFr5q2S2
	 plZPyVh0AdKzyhJY7254NVQpwPPsefjvZ9hKBO3rRdi1M4dkEcFsb5NlDhBDpzS+ctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343269;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
	b=HRs2xNNyyeOtDef/BI8sTvcrtjJFtKBx8pLu9lUU+qgrFUW1YcZsO1Sz3x8OGWwI/ovP
	 5O7yVOE7QQt4IIEDGrC3abtvyYrBBd4VkBpa9c4Mo36u5C1wE2/vfL8ReCpigwavsjHi3
	 NLmEbjU97RcsH4haTbEK+MZva4Iln1o55jfjcO2FGnNy5Z98gjQTDu0xtFOO8lSQXEN++
	 J4SBLipsl8wcFkAtqEw/S/VrUE3JEUmRM5sEF5s0CEa+0Jo8VcWKFEel5pkClhS+hb5It
	 ftKSDY6jPPXJYPpnlw8K5l+ZmhdPDOAXkzwBIhwq1G+aMFp6RBgXpOVvv0WpG0/yHxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YmabQhwS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iGtiD+H4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29399606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29399606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YmabQhwS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iGtiD+H4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797343267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
	b=YmabQhwSYzKz+cfatPUwRrXBdAa4cyaEKaG+KHWbB3JWflTN4C1UXN5NVzGECtEmV+rXgN
	GVgBLpOrfCvhsdCe0hNdpDmWVIVFWza5BIhRrxb1w4OfU0W0VXjVQ/DNBWO8IgO8Cz045T
	KaTBi76FpDnNenurv8IjQMOokPhR/30=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-218-UdLXMXcZNQuIV61BbLij4A-1; Tue, 15 Dec 2026 14:01:03 +0000
X-MC-Unique: UdLXMXcZNQuIV61BbLij4A-1
X-Mimecast-MFC-AGG-ID: UdLXMXcZNQuIV61BbLij4A_1797343263
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso5872725e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797343262; x=1797948062; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
        b=iGtiD+H4CT3ARvOihiiV7sP6FqiIbuWYnkh68huGTrPQwCLMapDjLEhxB1zC/R2W8d
         OphQfS9K4MFC3/GiX6QzBrfQzw89d3C1ziK4FVFx+bE+78sHxKLF2OgfwTl9fc4G7NI4
         FCsQft70G6nlVJ2oM66Y0Bji0VkRAB4gqScDMn8gpO7OcvA3sR9HsQ9MAD00GSB0rzHX
         XTR5fyDMoltl8uqbQyoOng3GqMZJUfpI0Lv2cnOTU1WbWxKWvSvE+yJzhlgOFRUr6I42
         XMWq6/anACMqozq2E8xL+wsJmmh5dM7MKRpHN4DezxMICnF8MSjWF1VDBfvO4TYkZ7Na
         KjeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343262; x=1797948062;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
        b=jH5mAAJBsp85SDrPSXbydNzmoblp6k0hdg7YNLKzNd5kSK0Cht3i8cF4yrsWFIiBf3
         ruZpRV2wNGJs+nlc6+CpXc4XOMl5byApMknA2/LoCnqSHhxKjSURnkl6+nxsT4rpVXuO
         5kF7YiMmzyblmfQBWWWxGFUBMlgxvScWrVBOikBx0RVQtHBAZuN9xTSlBeGlsTQHhFBK
         hvinJjHfySwv1iJpYM4Us4We9hSbvX6rZxyRY2ZdGce2wQlkv6wV83jdvskzu4QHX5/L
         XzAeYh/bdeJG04WjmmK29u+iKqrWswL1LWG0uc1t+Xf4C4Hk6+8S/Wlj92GXZKSEuwnO
         V3vg==
X-Gm-Message-State: AB4q+uGFF1OBDZgujf9M3eSGd1k4E+7QL0fCVy0Teku7gIml0q1ZY/kx
	k4ZsclO03+0y5kxTpSNclb2VXpfa3XUU8wdRgq/pGq7Q9wcQ/tKtWkNksT17T0JzLkRTinTGE3y
	dVLaIZE3YDauMfRk9XqOD/yS7wfjtRmYY5gog9r0sb0lRt40ni0s98ILNCiJkiD77UQ==
X-Gm-Gg: AZFdTZf1yjIy0/eZ6HoVwVPeiP0BnUd9rCkNDU7ka11UyzZsehZj7MeC7BpRwMeV/ss
	ALk9UYDfBXd7cGIG4eukj6MhSMpNT0c41sBgQ20O65mL/zIhRgKOx+4ih/kUIzHC+UJvUlVaaRS
	jMl7dztQ3EdVEvJR50yk40iuVtqoIzRA+YndW3JRLWUs76HpgBR74N2epjMJNkW0QloWhIl+nxr
	XA0x/XCf9dDRU417Nn1VJogjmTMtO4KFUwNRrWU/spdwRmHVUNInlNoZwt+89bovd8YoavTJxZ2
	YmWl+F/wx//bSTvZPw4id4apidmdWt93mX9koMpb5a6rFqntWl4/0YIWgOuWvpyKoy2k+hiJsGL
	fpcOuK31vZehsb3TujUCg6e3cTfK3Ml/SlvPc4XvIccBTY6KqRGiIq/VYFPhcyMO8/T/aTDyjkn
	QIR3/mLUOgbzfioQ==
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr158517875e9.24.1797343262572;
        Tue, 15 Dec 2026 06:01:02 -0800 (PST)
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr158516445e9.24.1797343261328;
        Tue, 15 Dec 2026 06:01:01 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm82509565e9.8.2026.12.15.06.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:00 -0800 (PST)
Date: Tue, 15 Dec 2026 15:00:57 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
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
	John Ogness <john.ogness@linutronix.de>,
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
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
In-Reply-To: <20261215135710.no0iC4m5@linutronix.de>

On 15/12/26 14:57, Sebastian Andrzej Siewior wrote:
> On 2026-12-14 18:10:10 [+0100], Juri Lelli wrote:
> > Hello,
> Hi,
> 
> > On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:
> > 
> > >    - Sashiko complains that the sysfs interface does not verify RT_GROUP
> > >      budget (which is marked broken). Do want that? It also complains
> > >      about the rollback in the RT_GROUP case which I am not to worried
> > >      about because we want to remove it…
> > 
> > Agreed, with RT_GROUP_SCHED depending on BROKEN I wouldn't add anything
> > for it. If anything, I'd rather drop sched_rt_global_validate() and the
> > rollback from the procfs handlers too, so procfs and sysfs behave the
> > same and there is less code to remove later.
> 
> I rewrote that part actually in v7 and decided that it doesn't matter,
> if we go for compatibility with proc let's do it correctly. Then I broke
> a few things while at it and have now a v8 ready which should hopefully
> solve all that and it got a bit simpler.

Ah, cool. :)

> > ...
> > 
> > I wonder if we should add cpuX/ext_server_{runtime,period}_ns as well,
> > since with a BPF scheduler in switch-all mode the ext server is the one
> > doing the job. Not to put more work on your plate (and we can leave this
> > as a follow-up series), I've put together a few patches on top of this
> > series doing that (plus the sched_ext selftest update), feel free to
> > take them if they look useful:
> > 
> >   https://github.com/jlelli/linux/commits/wip/sched-ext-server-sysfs
> > 
> > Also, Andrea (Cc-ed), what do you think?
> 
> I am all for it if the interface suits everyone. Not sure if we want to
> move both interfaces at once or one after the other. But they look
> reasonable enough to pick them for the v8.

Not sure either. Would be nice to hear what Peter and others think about
it.

Thanks,
Juri
