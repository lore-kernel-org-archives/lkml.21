Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513976;
	b=FDt49EQ5gKJOgcPgi/srMrzkmQLar0NgD3FPKCpkKTgWsVOYRRMxiI1soKWJ2KEZ5zCq
	 Nfq4mLwmTzgjphuU0HV2l1srYQx7WyRL4kUH0XAFtTzow43lb3Jp622Oo7A3CIkdKPL+t
	 18azsITEpQ6gfxYGmHf0OCs9HTQ0UN3OjvfYXfkIWtkRvnDpyF4+7wl89mL9lCEHlL8aA
	 sNuvMfs+lhzkBLNCFv/OdFmSd+kcMH6H4zkOGoioFZFrsmQ2BMqZtesCiWdkPkvp4iZo9
	 eZMf8u9PQnJciBTpzB/cfpznhC7iH5nAE2supoaOF3WqsGOOQ6HaPUMuxN0/VSi5V7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513976;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gMsUotu91g2DdL4IfxLphcsXY7YkicqC5hTZlQWn84s=;
	b=IjFrgXrmWaUzTz7F/Y7xxdTEc+u9illbaA4ZS5wW1gtVBXvis+vJkMgM6flHLjzw1nva
	 zROZkOGGaXzHEJwvFmbNAxKb/T56wzN7SWHGWHMJxdwLUpxWmh35GA32GHVIffajYSs4Y
	 PU9Yti3vGZTPLpqbhAKYn20Rkmxm6cQvR0Vu7LAKVQGNAgq4IoEE1RFuQjcFylbcdrWcn
	 SCEnuGurJ1om1KTn+hzKnwSTvRkfU/IExxsxCm1pHbgjqXhP12oZ9tMC0vEnrpm5d8tPC
	 ZMd3s5I2+Owbf8rlxykpL/OAEhHuyBh3HS4pHPvDxo13sKQ6hvpIqLgQ2SOEbwNh9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="a7QeaZ/f";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SaLEfgaG;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477EA606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a7QeaZ/f;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SaLEfgaG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797513975;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gMsUotu91g2DdL4IfxLphcsXY7YkicqC5hTZlQWn84s=;
	b=a7QeaZ/fwX8rHh8JAgGAUyF09ofmSsVs+1qMcPgDdHU/L/cxxVgZuHzG88XxiejdrNF5Dt
	VrPSId7jFfMaTzstJRQv8wwPgC+dQ8lS1oJHMFwkDokJVVPtadO5+lj1bNDsAubKE+W3UJ
	qqVRvIf0wlyeJ8BkQsJX29afQb910so=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-378-1DYWGAGUOFS9j5CtTaiNSQ-1; Thu, 17 Dec 2026 13:26:12 +0000
X-MC-Unique: 1DYWGAGUOFS9j5CtTaiNSQ-1
X-Mimecast-MFC-AGG-ID: 1DYWGAGUOFS9j5CtTaiNSQ_1797513971
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4eb00d2ee40so538212f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797513971; x=1798118771; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gMsUotu91g2DdL4IfxLphcsXY7YkicqC5hTZlQWn84s=;
        b=SaLEfgaGdxbjt/jcTzvCDT/M2GBUsowt2XCqOKeo6DoN/He4tHw5lfCUsrpDx0S78N
         8UsaejxKe4/sS5OHVXwHSr34BkMvZU2FaIrqKZAP2562q/2e/k1AFXuIuIyWInBJf5eZ
         gfdV7SuiyLWU83ZtTikgkzIXwGeAeXCTSpus3D3kiZWHZdM9h+g/RIBu8dxDZLHZ/Hax
         1xdm46iZUXeT3aAd+m7axU7YV5KBS16jnpjhIIHgAp/iJPqAxXiOofnrmNLfpySZOQcd
         +d9109+rsneDrB20VaXLzUOiitbu1oBVEdFWbdDTBK+Gcsgu9JwLaN/iTo1XC0/BdKcL
         +kEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513971; x=1798118771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gMsUotu91g2DdL4IfxLphcsXY7YkicqC5hTZlQWn84s=;
        b=eDqLXTNytgXv2d3qrhoJxHCRJuvA3NMwuSCRgUdtDyIfznCxGRsS/1NIdqrz4UYcVb
         35JsxdvOzXmo8EovXTmytMrR8CbpyBXQCzciwWHaeZ9UoVX3NkW9Yk2onQ6EV8i68ADd
         +I6whJPxyxxk30ouNI+R6h0r7gHUc5Xc4aBySEEo3hw07HRthc53X5iLvCipoHfbo52q
         6MJQe9idEGcDmvN1AHnEtcc23oLmsHvoOi5Ns2Qj8vMSzS/A6Cgl5nCfl9HVSIhlVi2f
         RUGzEjQrnxetAXGFoO90pLYv3LsBzcY/BGkD0B6t3IUsEzGn4wreODaj/s5TAbxJplnw
         qjpg==
X-Forwarded-Encrypted: i=1; AL+hErH4jTKTMFzmTkVnFNz3t2Bb7wKuZgrXKTGU3H6bRWwLMERl5h7+a7V9bjVqZuSAIPBc/W40QucdjHAeVzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZCPawpetbzU4+TeZ+aTKkQH8/xnY+8GwBrHtSiGbiqRObjWFB
	0pEnysenXdeYgVs+g1PC7jiwMYseZeNOLQTPQNcHbPJ+yR9nQi9/UE2zB+gJTeah/Gwl1nahIgf
	dXqbLhnsVACkWXq5kKF4AsbwsG9yX8JgAjvwXJCljw24cN9BJhXhpIV7EYSkI27HR6g==
X-Gm-Gg: AZFdTZc4otWJO8wWI0JpTFoMMzX5LaJP/9wWdQLk1CzECacXyjXoV/HNVPFP3trvc3a
	JfsQ4LfQNiVJ3h0F2DJwaOUYKR2Ko23KSg+ZbKd2WcS1Aivi4qYc+dVfmt/kKnHCnqyXY8wQA6R
	LR5jPFRMNc0eil9/xbzBbdGAMYlE4/EjWBpjNCx+Nz2beHj2Cz5owFO3+zUccntLGGFx+h8vmbX
	6nxTRQYA9K8UD4S2hUHeBAEOqVf+LiuGcdw2x6MkWPg4NhYN3YXI8KZlNAHFNHJKwhkOdUTZ8WZ
	TzrN8X1vfL+dNQoDljxXi2Rug8dbjZR/IRm5L8K4mBjNnaHUpAI5nJpBBV08UmZb1SUf07kPwpB
	p2qNwJK5Vpoc5iZIfnAho17E3/+hVVq4BFOXBtYWEeodkyoCQ+t3O5NSy4YjgAOVGqfmUuDVF6k
	ByMzErmQqk6rv45A==
X-Received: by 2002:a5d:5f56:0:b0:4a7:1fca:e548 with SMTP id ffacd0b85a97d-4ec1eaea854mr3551623f8f.39.1797513970546;
        Thu, 17 Dec 2026 05:26:10 -0800 (PST)
X-Received: by 2002:a5d:5f56:0:b0:4a7:1fca:e548 with SMTP id ffacd0b85a97d-4ec1eaea854mr3551566f8f.39.1797513970015;
        Thu, 17 Dec 2026 05:26:10 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm1535756f8f.50.2026.12.17.05.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:26:08 -0800 (PST)
Date: Thu, 17 Dec 2026 14:26:05 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: Re: [PATCH] sched/deadline: Use rd->online for DL affinity checks
Message-ID: <ayPi7bjXf-i_P5g1@jlelli-thinkpadt14gen4.remote.csb>
References: <20261207144504.294612-1-keisuke.nishimura@inria.fr>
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
In-Reply-To: <20261207144504.294612-1-keisuke.nishimura@inria.fr>

Hello,

On 07/12/26 15:45, Keisuke Nishimura wrote:
> When creating a new DL task, its affinity needs to cover all the CPUs
> in the root_domain. If a CPU goes offline and the CPU is moved to
> def_root_domain, a new DL task cannot be created on the def_root_domain
> (e.g., in an isolated cpuset partition); the span of def_root_domain
> includes the offline CPU, but the CPU cannot be in the affinity of a
> task in the partition.
> 
> Check the online CPUs, instead of the span of a root domain. The same
> applies to the affinity check of an existing DL task.

The direction makes sense to me: DEADLINE bandwidth of a root domain is
computed over its active CPUs (dl_bw_cpus()/__dl_bw_capacity() use
rd->span & cpu_active_mask), so the affinity check should look at the
same set. Please say that in the changelog, and make the scenario
precise: the task runs on an isolated CPU (isolated partition or
isolcpus=), so its rq is in def_root_domain, and some other CPU is
offline and parked there. This does not fix the two isolated partitions
case discussed in [1], please say so explicitly.

Sashiko reported two problems with using rd->online [2], and both hold
when checked against the code:

- A sleeping DEADLINE task keeps task_cpu() on a CPU that went offline,
  so task_rq(p)->rd is def_root_domain, and with no isolated CPUs its
  online mask is empty. The subset test then passes for any mask in
  dl_task_check_affinity(), e.g. pinning the task to one CPU of its
  real root domain. Worse, set_cpus_allowed_dl() then sees
  dl_task_needs_bw_move() true (def_root_domain span only has the
  offline CPU) and subtracts the task bandwidth from def_root_domain,
  where it was never added, so total_bw wraps. Today the old check
  returns -EBUSY there (wrongly, but harmlessly).

- rd->online lags cpu_active_mask when an isolated CPU comes back:
  set_cpu_active() runs first, the rebuild does not reattach it to
  def_root_domain, and set_rq_online() only happens at the end of
  sched_cpu_activate(). In that window dl_bw_cpus() already counts the
  CPU while the affinity check ignores it.

Comparing against rd->span & cpu_active_mask, i.e. the CPUs the
bandwidth is accounted over, closes the second one. The first comes
from testing the wrong root domain for such a task, see below.

Mathieu (Cc-ed), patch 16/58 of your v16 [3] changes the same two checks
to test the root domain from dl_task_admit_cpu(), which handles the
sleeping-on-an-offline-CPU case properly, and 21/58 stops the bandwidth
move in set_cpus_allowed_dl() from that path. It still tests rd->span,
so Keisuke's isolated case remains there. Since the two changes touch
the same lines and only make full sense together, would you be OK with
carrying this fix in your series, as you did with Andrea's affinity
check fix in the first set, on top of 16, testing
span & cpu_active_mask there (the empty set case then goes away)?
Keisuke, would that work for you, keeping your authorship?

...

> @@ -646,7 +646,7 @@ int __sched_setscheduler(struct task_struct *p,
>  			 * the entire root_domain to become SCHED_DEADLINE. We

Please also update this comment, and the one in dl_task_check_affinity(),
to say active CPUs of the root domain.

Thanks,
Juri

1 - https://lore.kernel.org/all/20261207144347.294504-1-keisuke.nishimura@inria.fr/
2 - https://sashiko.dev/#/patchset/20261207144504.294612-1-keisuke.nishimura@inria.fr
3 - https://lore.kernel.org/all/8c0f8b55fd9179bbb927cf019eb91850df9bc5fc.1797258820.git.mathieu.desnoyers@efficios.com/
