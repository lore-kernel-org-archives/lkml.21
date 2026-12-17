Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515032;
	b=D6a6/2ZExX/nyd4YwkrNSqsjXXqck6HR1jCo59eRlHOC0I/SO7bK5DbVy3NXZBi6K3hb
	 xYKUyvf9s+3E7xPnsprZ+xG8lTMv0NihsLD9cSXo8B9Ae+Vr2JLk0erDezwNXvVyPeYlc
	 nph3IMXQ5r4hZyAqxX1dOLWjqX5FBkbVDlJjmD1bQkWSdXo2S43nFk6Ay6Pp0f4Rem+ry
	 9V843EDSXvv4ZuT1Q9ZpdCpPauCJCwgUlL5kR74ydTpCwxfmfQQccqwk6zcOIqlUXJiEC
	 NhzIyxpG6MIjBibGkoiTtVvYxX29/21HTAbmrGvsuGZg7xCLOPPFx5vYW1lCTHbbnAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515032;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VTrv1rf7cYvPiYHxeMOBWsc0BfSv5yrNBV/KBFu3F90=;
	b=tesl2gRyji6I1hwnAzwwtNVqoqx0Q7TiqffCN01AtuBUOAlMpTfKg83DojEOutt5NM7O
	 vv7+ULTnBkvkHaKKnBwzRPLSZc23rCZSvqn8qDWNRStwJcxJMoecEv9W/VUGeEXHHFnJQ
	 asIS3OFOqojmQ0oDX1Ay/3tCyfoZzBQ80CwSSw6nubpwROImmDzMstyY+zfbpgpzrvrse
	 b55WPN6Qx6KzqUzGjexlGEIQ/d4Qj3D84aLRVEqSOmlq4okKEDgGyoHFXjWld+VvugFNB
	 JuLwuMvQlbu1QzGLItZPcpc7OtUzBu6YVxyFDjI9O4WaohvAfzPGew82f4vXcL2MFOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=BuC4gmbS;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A162606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A162606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=BuC4gmbS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=VTrv1rf7cYvPiYHxeMOBWsc0BfSv5yrNBV/KBFu3F90=;
  b=BuC4gmbSqxoWAP+m4ORRdXBstJPw62nGEq/RqlSPEBRAE5Ch0aHrxHbo
   0iY6NaBzZ1Ib6oRhHkMqtqZX/6XV7+yK9UAeYw3OAbeXOkbmQls3XjVP4
   j3H7UAFCgTw4UaD8ClieUsgOFaO1Zg+QxhjA2IIMjDaFDbot4jea1iuGx
   g=;
X-CSE-ConnectionGUID: 3YEdMCtlQUiVU9BhSgoMRw==
X-CSE-MsgGUID: TAZZauhuS5WPrS5OETeSdw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="311020430"
Received: from dt-aponte.paris.inria.fr (HELO [128.93.67.66]) ([128.93.67.66])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:43:42 +0100
Message-ID: <ec5386fc-11c5-406d-9669-7e38b80695db@inria.fr>
Date: Thu, 17 Dec 2026 14:43:42 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] sched/deadline: Use rd->online for DL affinity checks
To: Juri Lelli <juri.lelli@redhat.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org
References: <20261207144504.294612-1-keisuke.nishimura@inria.fr>
 <ayPi7bjXf-i_P5g1@jlelli-thinkpadt14gen4.remote.csb>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <ayPi7bjXf-i_P5g1@jlelli-thinkpadt14gen4.remote.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Juri and Mathieu,

Thanks for the review. Your points (and Sashiko's findings) make sense to me, 
and I am happy to have the fix included in Mathieu's series.

Is there anything I should do on my side?

Thanks,
Keisuke

On 12/17/26 14:26, Juri Lelli wrote:
> Hello,
> 
> On 07/12/26 15:45, Keisuke Nishimura wrote:
>> When creating a new DL task, its affinity needs to cover all the CPUs
>> in the root_domain. If a CPU goes offline and the CPU is moved to
>> def_root_domain, a new DL task cannot be created on the def_root_domain
>> (e.g., in an isolated cpuset partition); the span of def_root_domain
>> includes the offline CPU, but the CPU cannot be in the affinity of a
>> task in the partition.
>>
>> Check the online CPUs, instead of the span of a root domain. The same
>> applies to the affinity check of an existing DL task.
> 
> The direction makes sense to me: DEADLINE bandwidth of a root domain is
> computed over its active CPUs (dl_bw_cpus()/__dl_bw_capacity() use
> rd->span & cpu_active_mask), so the affinity check should look at the
> same set. Please say that in the changelog, and make the scenario
> precise: the task runs on an isolated CPU (isolated partition or
> isolcpus=), so its rq is in def_root_domain, and some other CPU is
> offline and parked there. This does not fix the two isolated partitions
> case discussed in [1], please say so explicitly.
> 
> Sashiko reported two problems with using rd->online [2], and both hold
> when checked against the code:
> 
> - A sleeping DEADLINE task keeps task_cpu() on a CPU that went offline,
>    so task_rq(p)->rd is def_root_domain, and with no isolated CPUs its
>    online mask is empty. The subset test then passes for any mask in
>    dl_task_check_affinity(), e.g. pinning the task to one CPU of its
>    real root domain. Worse, set_cpus_allowed_dl() then sees
>    dl_task_needs_bw_move() true (def_root_domain span only has the
>    offline CPU) and subtracts the task bandwidth from def_root_domain,
>    where it was never added, so total_bw wraps. Today the old check
>    returns -EBUSY there (wrongly, but harmlessly).
> 
> - rd->online lags cpu_active_mask when an isolated CPU comes back:
>    set_cpu_active() runs first, the rebuild does not reattach it to
>    def_root_domain, and set_rq_online() only happens at the end of
>    sched_cpu_activate(). In that window dl_bw_cpus() already counts the
>    CPU while the affinity check ignores it.
> 
> Comparing against rd->span & cpu_active_mask, i.e. the CPUs the
> bandwidth is accounted over, closes the second one. The first comes
> from testing the wrong root domain for such a task, see below.
> 
> Mathieu (Cc-ed), patch 16/58 of your v16 [3] changes the same two checks
> to test the root domain from dl_task_admit_cpu(), which handles the
> sleeping-on-an-offline-CPU case properly, and 21/58 stops the bandwidth
> move in set_cpus_allowed_dl() from that path. It still tests rd->span,
> so Keisuke's isolated case remains there. Since the two changes touch
> the same lines and only make full sense together, would you be OK with
> carrying this fix in your series, as you did with Andrea's affinity
> check fix in the first set, on top of 16, testing
> span & cpu_active_mask there (the empty set case then goes away)?
> Keisuke, would that work for you, keeping your authorship?
> 
> ...
> 
>> @@ -646,7 +646,7 @@ int __sched_setscheduler(struct task_struct *p,
>>   			 * the entire root_domain to become SCHED_DEADLINE. We
> 
> Please also update this comment, and the one in dl_task_check_affinity(),
> to say active CPUs of the root domain.
> 
> Thanks,
> Juri
> 
> 1 - https://lore.kernel.org/all/20261207144347.294504-1-keisuke.nishimura@inria.fr/
> 2 - https://sashiko.dev/#/patchset/20261207144504.294612-1-keisuke.nishimura@inria.fr
> 3 - https://lore.kernel.org/all/8c0f8b55fd9179bbb927cf019eb91850df9bc5fc.1797258820.git.mathieu.desnoyers@efficios.com/
> 

