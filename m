Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941551;
	b=mcxutyirtWm3e7qKDNRPqAVDBXBrcALtfkNJ1O9829PFR4z4kHE2J6otgXPPnAgB4xdv
	 5EUUTegrM0JZXwVIzNrGTAK5S0YXe20lMguxUA5UJpL1CLSH7+0d+9k6Ou6IvN73tuBWa
	 KsHbidGV1rpJkH5pcl7zN1yaaT3jeQPMVng5J/I888bB+K9lzdcXIALrdu87TdsmwEfXB
	 WR/NIcY6lcoORgINqKgDPzx6bJ5tb6jdK8NcfDDZqTafrGe07dKvVh5PVVnVrR3BTwCUy
	 EA0/CYsfrI4q4fWXkB+tkwchnY5dt3FGHxPu5aIur5X91Q2045apYoQzgBe7kS+4rAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941551;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=G5wyCH6TkQmTQmZB0ctJA6b0P38IUZ6C5Y62FEB2saE=;
	b=dBBidqPVOdKAqWyVuuPJLzSGQK1Xh4uwZlg5x4Yl7nBEDww0Dahr3DwCUtLV4OWtvvk5
	 /hBplEeQoEdFijDj/QW4TgSUcWvCMyPSh642m7s7mtlsRWjjJsRE3etvzeNgM6ewgTaVQ
	 bgNxyYHw7Uux+TzET+x4YxQeqFsB66WPMZ+BwxPMWoMJwjNS4Si8+IhOsvQG3wohk+n4o
	 jmmNCK0QkeC+6SdFYLm7SHhiKDhm+f+XX6SU+PS6VA0rP80YEC1YhE6+ufrBWN9w4fCjY
	 TDayFeOcqABXkUDDsteuj5/GvXLOXHT7xbXL8dGQ124o7GRXFIZrZx6KggT4NaNSu4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rwAQ8Rm9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A35F606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A35F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rwAQ8Rm9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 125D4152B;
	Tue, 22 Dec 2026 04:12:27 -0800 (PST)
Received: from [10.57.2.170] (unknown [10.57.2.170])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C03843F628;
	Tue, 22 Dec 2026 04:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797941549; bh=Ieoe2y/Dfb7wEaPGGNefpzJrNs4iLsPedjuzyTSBngI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rwAQ8Rm9Ec/qkS5aPHwvQOd4YDeTS8/avplM6Wooq6a5Dk+anuzvJdNn48OrXDHfS
	 2qCn5KqH9JVGFo9uTr4xYtAUdLTrUO4BcEewj4uLjHpIXXz3/txJqe7+1TrDTz652u
	 Hnw16PQLb0tOIGOV0Lk0X372MY/MybkSo73XmaME=
Message-ID: <1c978918-d56a-4a9b-ad4d-8e2b87313ac5@arm.com>
Date: Tue, 22 Dec 2026 12:12:24 +0000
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
Subject: Re: [PATCH] sched/fair: Initialize uclamp bounds for each CPU in EAS
To: Qing Wang <wangqing7171@gmail.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Qais Yousef <qyousef@layalina.io>, linux-kernel@vger.kernel.org
References: <20261222033806.217756-1-wangqing7171@gmail.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261222033806.217756-1-wangqing7171@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 03:38, Qing Wang wrote:
> Initialize util_min and util_max for each candidate CPU in
> find_energy_efficient_cpu(), rather than once per performance domain.
> 
> For a non-idle runqueue, the search aggregates the task's clamps with
> those of the runqueue. An idle runqueue skips that step, so it can
> inherit the clamps of a previously visited CPU in the same domain.
> For example, a busy CPU with a higher UCLAMP_MAX can cause
> util_fits_cpu() to reject an idle CPU that would fit the waking task
> under its own cap.
> 
> Fix it by moving the initialization of util_min/util_max from per-pd
> to per-cpu.
> 
> Fixes: e26fd28db828 ("sched/uclamp: Fix a uninitialized variable warnings")
> Signed-off-by: Qing Wang <wangqing7171@gmail.com>

Giving this a quick test on Pixel6 6.12-based which is also affected, shows
around .03% of feec scans ran with a wrong fits rating due to this.

Tested-by: Christian Loehle <christian.loehle@arm.com>

> ---
>  kernel/sched/fair.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index da0d9e19c457..cb184c5e62a4 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -9761,7 +9761,6 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>  	eenv_task_busy_time(&eenv, p, prev_cpu);
>  
>  	for (; pd; pd = pd->next) {
> -		unsigned long util_min = p_util_min, util_max = p_util_max;
>  		unsigned long cpu_cap, cpu_actual_cap, util;
>  		long prev_spare_cap = -1, max_spare_cap = -1;
>  		unsigned long rq_util_min, rq_util_max;
> @@ -9780,6 +9779,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>  		eenv.pd_cap = 0;
>  
>  		for_each_cpu(cpu, cpus) {
> +			unsigned long util_min = p_util_min, util_max = p_util_max;
>  			struct rq *rq = cpu_rq(cpu);
>  
>  			eenv.pd_cap += cpu_actual_cap;

