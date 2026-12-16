Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414937;
	b=fr5nxK1cGsznxiGJehkreFqX/kDlxMEB0F1AzxQBp0lCcggVqieFoZeLiymkkspATmJ/
	 9AeJ9iWBBCP5rRQ9Mcrzf3MT/XOu0f/Ajf4ZR/V45IH9bSlXxZez5YZrmPes7PPijc7mG
	 86uyUBb+sm2vWzOnIpTg/JLIXJHDd1Kjs/jZl38caFZdKLASpIF/yfwdI8Wh3oGK6i7wM
	 RBwZEER0RzbBQWdQ+a2MIYRjJxtYgKmE8p4cZVF8Z1/SeBwYwdeDOdGnek1RDShBVslcu
	 o9jI7tCJAFPhR3fSmKhtQYtDzE6PBI38qcGomvLgh+tHYNp/hnki9J8jep4ZYvPsrDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414937;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9sPw1vFkZtU4dKtQLpL7i1nA1lUGU/JXP3cFkyIF8kk=;
	b=CbPALmqgnh48UQUkxpz0p3gW2ZLhcw1dC2M3ZA94wRiUwxHB5TJ4MIiOqzkXREYc/HUK
	 8ZbAs0mtCwPH1WLn52oum0s3h/QlZSw3BXGHw3LV4mV4NQ3HWomw/3SAZFV8kN3utNAjq
	 H9Yd8FvwcxLgY7NRtObSPWhaZ4T4J5FGn9qaVxZInxx5BE0JP05QLFgIsdUdHvqlKTD/V
	 b2qUrNxah9ehNTw6aJ2wBtdf73EYaV+V0PxMiYY+9+VsqZJWOo9MZjAVTVJcS3Z8bXG+C
	 ZFL3JOBwK+HnznSIa3GiVb2+E38RfpPEsEfGYYPVZl7gC5M6rJ1k0tYRL8/E7Lf+tHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="L/IW5ZlU";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MlbCcgMX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1B5606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE1B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L/IW5ZlU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MlbCcgMX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797414935;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9sPw1vFkZtU4dKtQLpL7i1nA1lUGU/JXP3cFkyIF8kk=;
	b=L/IW5ZlUABWrv6ig2BsSEwEOdNyGB12eBYRsLcsPfaZpu8/qM3aRr4d4kzKBiVSz1xaO4I
	g84/nofk9CA7lHo8KeYERvZx4KdRGsQwfw00PuIGWw2SFSWG4roS21c9O2cDQEXhy6iJsp
	boCPw4gsCJ4MxxNrK7hbeo5zn8Bs0O0=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-255-1SXE5syMMeqtE3kaE9GemQ-1; Wed, 16 Dec 2026 09:55:34 +0000
X-MC-Unique: 1SXE5syMMeqtE3kaE9GemQ-1
X-Mimecast-MFC-AGG-ID: 1SXE5syMMeqtE3kaE9GemQ_1797414933
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4dddb4066baso1227378f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797414933; x=1798019733; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9sPw1vFkZtU4dKtQLpL7i1nA1lUGU/JXP3cFkyIF8kk=;
        b=MlbCcgMXA2f7HBEUKV0tmNXQxH1oO/AVCdVWiNrjb0aU8x9YJrNS/bo4MQAj2S7wRN
         RqYPADLVzg1x8ZM3MJJePpFzOANsN0VkqJI011FY4GGOHrxvt3JtPC4RQnW3hSmdvAn+
         DeqECLKMnFMkGo5+r+udqxcsejGv5TZ86gxW14lxFg6/SygU2Ly6Wwdy9sNxEa03nPf2
         mqoUL1+TMKptC5NCZSPcNB4bYcf5xRsPZXIpAdpY/5GbSi/xVv7HyEYT59yqyiausigQ
         TnXDWnh9fSHl7CrDRrs/ekRt58BxvC//mbRj7oHZSiGRV7yZAzRW8lySz7lk+6PB2HUb
         NRMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414933; x=1798019733;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9sPw1vFkZtU4dKtQLpL7i1nA1lUGU/JXP3cFkyIF8kk=;
        b=vwUsAnx6LkIIQTjLc4toO0GV2L+F+T/wUHj3JiIMm2Pz8QcpF1eImiW8VePQbwzzzs
         V3oiDHhXvzfUdyECjKkDd1ORm/TAWbLeiJ12r7rT8s8QHfPTXSaA2EezacMneQVHTUYS
         CW8QvVQfiDmPylLdBJ34rZ8Zmb1Aenhe1NA/VtFmDNz6mqyRWWVvJ/nEypO28UyfB4N+
         mvDXabY45312uMOobvXO0tKt1xuNQuGbxTZBDtv9zFNmDImWtl/Z/XO0wp2rSV3PUCet
         wKwMKGLk6jaitdNpx96AdUN/QF3gYuFML0SIgW7N16U2z+dIWzwXz/loEFNKaPFpm90c
         dcAw==
X-Forwarded-Encrypted: i=1; AL+hErFUMTZkqf71Ua2U+N332u+RY9XwhmwYf5VuK/H0FVPCM1huMQVvSvXH234nURBiBBQmH+JD9rwEXpOXFd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi7jD9FsEZKBMGJUPsXe55p62NIqZ3miNzsR3xWVsTvBqkhLlg
	tPQuEVFen3JxebhHlHKcVuB9B2YPXhWn1eUHupI017S0M4x0oA1EXtW3akX4ekUB4i2o+1lfUtz
	dLu2mTvZPXg2o9+bGiVR8PHOpPF6c6F6w9c2SbgYo5mBiA+XLduJ6+F37vodGWExw+Q==
X-Gm-Gg: AZFdTZcTQl7lVojsaqxXrtUFstH2EWhTEDiYlg1wjN4aeoHuA1E7D8x6Gp9DBD7Dbka
	sHm4Kv1krvDPi50Cc8+Z89IPNeo+NjSDXLavdM4oQuTaYQKoS99CWAexOjlxbk47ckZtL8ubyq3
	9RjjjzgS+Vmn4KoTgCeV3NIe555vIcz+TSWx1ppDdbKQqkBhMFdN7Rqjc7ZlNv88tHTANdXQCTy
	kzrCWq00KoOWdVFj7VWK+hYleFmIbo25wGLxCgH1u+NIbwnuBL/JGr/rYAzlvlCpFkDcciBoSDd
	dYpOKn58UnahSvdiXmvRt/E30UURYMU9wjFTyrILsKUmX02iX6hwZ1RFdlcjE5Yw9OjMdLWKRXV
	yTDxX3sGDkR0Py+TaT90B34WtIfYjMS8hjC44l4CzBr7fhZE/eHuADqIvW2F8wEdwIL/8ThPi71
	3ditk2dV30E1t6ZQ==
X-Received: by 2002:a05:600c:8b2b:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd93a094d9mr35175245e9.4.1797414932604;
        Wed, 16 Dec 2026 01:55:32 -0800 (PST)
X-Received: by 2002:a05:600c:8b2b:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd93a094d9mr35174525e9.4.1797414931822;
        Wed, 16 Dec 2026 01:55:31 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm110316685e9.3.2026.12.16.01.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:55:31 -0800 (PST)
Date: Wed, 16 Dec 2026 10:55:28 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Tejun Heo <tj@kernel.org>, luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>, bsegall@google.com,
	cgroups@vger.kernel.org, dietmar.eggemann@arm.com,
	hannes@cmpxchg.org, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, mgorman@suse.de, mingo@redhat.com,
	mkoutny@suse.com, rostedt@goodmis.org, vincent.guittot@linaro.org,
	vschneid@redhat.com, yuri.andriaccio@santannapisa.it,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [RFC PATCH v7 00/29] Hierarchical Constant Bandwidth Server
Message-ID: <ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb>
References: <20261120120659.2e902463@linux.fritz.box>
 <6fef47e08a37079c08806b3c57994778@kernel.org>
 <20261120212418.10221f2e@linux.fritz.box>
 <06f4c157677f99fc5386dba4c9d68cd2@kernel.org>
 <20261123084345.4e24e3ca@luca64>
 <awQTy09VbrDn9RpA@jlelli-thinkpadt14gen4.remote.csb>
 <20261127114828.GS49833@noisy.programming.kicks-ass.net>
 <awmVSkc4T0AuFntw@jlelli-thinkpadt14gen4.remote.csb>
 <4f3afbc84c522f9477d62a35ad01d5a5@kernel.org>
 <20261130133822.GE2668564@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261130133822.GE2668564@noisy.programming.kicks-ass.net>

Hello,

On 30/11/26 14:38, Peter Zijlstra wrote:
> On Fri, Nov 27, 2026 at 09:22:27PM -1000, Tejun Heo wrote:
> > Hello, Juri.
> > 
> > On Fri, Nov 27, 2026 at 03:35:54PM +0100, Juri Lelli wrote:
> > ...
> > > Either the entry's bandwidth
> > > stays claimed while its CPU is unreachable, so cpuset changes never
> > > fail but that bandwidth sits unused, or it's released and claimed again
> > > when the CPU becomes reachable, which means growing a cpuset can fail
> > > because of the cpu controller. Tejun, Peter, does either work for both
> > > of you?
> > 
> > My preference is the former. I'd like to avoid intertwining the two
> > controllers as much as possible, so an entry would keep its bandwidth
> > claimed whatever cpuset says and a cpuset change wouldn't fail because
> > of cpu.rt.max.
> 
> I don't see how we can avoid failing extending the cpumask. At all times
> the bandwidth allocated must be less or equal to 1.
> 
> If we have 4 CPUs, and 2 disjoint cpusets: A, B; then both A and B can
> claim up to full bandwidth for each of their CPUs. The moment we want to
> extend the cpumask of either group to overlap with the other, we must
> guarantee the bandwidth allocation remains valid.
> 
> Example; let A have cpus 0,1 and B 2,3. Have them all have 0.8 bandwidth
> for all CPUs. Then if we try and extend A to include CPU 2, that CPU
> would end up with 1.6, which is not valid and must therefore be
> rejected.

The thread has grown long (apologies for adding another long reply), but
Yuri and Luca are waiting to know what to implement for v8, and I'll
have forgotten all of this after the Xmas break :), so let me try to sum
up where I think we are. Please correct me where I got you wrong.

I think the example above shows that the two of you are working from
two different models, and that this is most of the disagreement.

 - Peter: the CPUs a cgroup has bandwidth on come from its cpuset.
   Growing the cpuset adds demand, so it has to be checked and may
   fail.

 - Tejun: the CPUs come from cpu.rt.max alone. An entry claims its
   bandwidth whether or not the CPU is in the cpuset. In the example,
   A having 0.8 on CPU2 would be refused when cpu.rt.max is written,
   since B already has 0.8 there. Growing A's cpuset to CPU2 later adds
   no demand, because the demand was already admitted, so it has
   nothing to fail on.

Either way no CPU ever ends up above 1. What changes is which write
fails: the cpu.rt.max write (Tejun) or the cpuset write (Peter).

What I think everybody already agrees on:

 - per-CPU admission. Cgroup servers are added to total_bw like the
   fair/ext servers, with a check on each CPU that what is pinned there
   fits, i.e. Peter's "give each CPU 100%, subtract the per-cpu demands
   and hand out the rest to the global pool";
 - no bandwidth set aside for cgroups up front. The root defaults to
   "max", and budgets are admitted against the DL bandwidth directly;
 - zero is a regular value, meaning no RT on that CPU;
 - "max" exists: a cgroup with no constraint is served by its nearest
   constrained ancestor;
 - unprivileged FIFO/RR in cgroups is dropped;
 - for now, switching between "max" and a budget while RT tasks are
   present is refused.

The open questions:

1. Can a single cgroup have a budget on some CPUs and be "max" on the
   others?

   Tejun called this "a fundamental part of the interface" [1], and his
   S/P/Q example [2] depends on it. Peter called it "lunacy" [3]. Luca
   is also against it: a task migrating between CPUs would move between
   reservations (or out of any) without anybody asking for it.

   Tejun, could you live with a cgroup being either "max" on all CPUs
   or carrying an entry (possibly zero) for every CPU?

   Peter, what [2] needs is a cap: the admin limits what a delegated
   subtree can reserve, on some CPUs only, while RT threads elsewhere
   keep running as they do today. Do you see a way to support that
   without the mix, or do you think it isn't a use case worth
   supporting?

2. Does the bandwidth follow cpuset, or only cpu.rt.max?

   Tejun's argument is that cpuset is not only about RT tasks: in [2]
   the normal threads of the container run on 0-10 while the RT budget
   is on 4-10 only, so the two masks can legitimately differ. Peter's
   argument is that keeping both is duplication and error prone.
   Keeping the entries independent of cpuset, with the bandwidth always
   claimed, avoids cross-controller failures. The cost is that the
   admin states the CPUs explicitly.

On a related note, Peter wrote in the thread for Sebastian's RT
throttling cleanup series [4] that he wants to hold the sysfs
interfaces for the global DL knobs and the fair_server parameters
until this is sorted, so that all servers use the same format, and
that ideally the global knob goes away. So whatever cpu.rt.max ends up
looking like is likely the template for the fair/ext servers too,
which have no hierarchy and are inherently per CPU. Something like
(file name made up):

  # cat /sys/kernel/sched/fair_server
  0-3,8-127 runtime=50000 period=1000000
  4-7 runtime=0 period=1000000

where a write without CPUs ("runtime=50000 period=1000000") can only
mean the same value on every CPU: there is no cpuset to divide over.
That seems to me one more argument for per-CPU entries being the
primary form, with a global write as shorthand for all CPUs.

Peter, when you say "granular (read per-cpu) or global things", what
does a global write mean for you: the same value on every CPU, or the
runtime/nr_cpus over the cpuset's effective CPUs you suggested
earlier? The latter only makes sense if the bandwidth follows cpuset,
so it ties back to question 2.

Once these two are settled, I think Yuri and Luca have everything they
need for v8.

Thanks,
Juri

1 - https://lore.kernel.org/all/58cb2cbaf82c0f671213eaca46465cd5@kernel.org/
2 - https://lore.kernel.org/all/c9eeab238a98617755772b8030109a31@kernel.org/
3 - https://lore.kernel.org/all/20261130134522.GF2668564@noisy.programming.kicks-ass.net/
4 - https://lore.kernel.org/all/20261216075633.GE2160990@noisy.programming.kicks-ass.net/
