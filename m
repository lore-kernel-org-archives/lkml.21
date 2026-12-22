Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934990;
	b=pq8JNvWe3u27k0T5lcBVe7g0onWKuBm7WpRy4+8OU92p7wTFePz/CT3vCuqGg1UghIBs
	 ltlxgrp6fleO50rA2RN0l4Xm/GuIvhJkn2WL300aSYueWSQqbumzB1UlTtDS9I6tnwtC9
	 FxdqjicSwYyeAoA/0T5trH3+YEdMUxNBkJOF8Kg9ivP38mrM8o59LEeDIfxCqZqWvUFHK
	 l+sqeP79y15PGSbvWMCZAs+gCs5PhzJGoxJmA37C09V57U/KSGewyOnSrm/xBmtT5sIVc
	 5UzODikuo2uva9Qt304hb88NSsm5wtlK4CWZa5r0axie4FN0ZM877h6phRqwqg6omHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934990;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ye4FXr0zOPhZvgHV4NPG5qTgKd4eJXCBJYRpkDzbM/w=;
	b=DSdXJSuU9wes+Qh2ecJBECJr6Rqwui65daHG9pK/Z/bvj+XbrSvWUfw9cbY6nHY6PJhk
	 zTeJ6dDsGmMtq0PYlR4uvBZ0MGiNzG/K6NSc1Ai05p5q9P0LG0uxmtBf2xC4h1u7f0+wj
	 fyLulqOVqVZFC3DdciEpLlZbf4KEpNM+kYelzbVcLYVOag8SzZsvt47KWZn95vfxt8InP
	 hkL0NtuTjwNf5T8ci81S4upGS06ynpKFVyWjJjJiQlLL7EZRf5+Dtkm0fjKonMVwAdDt1
	 56Ibr8Fej3G/ppq7LTP+I9J56Oot0YTap0AxevvvdwwgoaG/TRuPoQVPEJINuVu5sfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KYS+6wTF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B4E8606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KYS+6wTF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B3CCA152B;
	Tue, 22 Dec 2026 02:23:05 -0800 (PST)
Received: from [10.57.2.170] (unknown [10.57.2.170])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2EA803F628;
	Tue, 22 Dec 2026 02:23:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797934988; bh=tTq7zYTX+lyhRV/TRNI6oKRyWwKnq7V4+UuUYUmRqQg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KYS+6wTFvrvA6R+Ls7OguULer3T1g6hareZ+CJT8YkWVhCA35QjYcbjx8dDQiBszY
	 PP6/TolpKw1rzLI+uOz4Yrcl3Lg+DGu1nMuBw+Vhb9y94ssbXlJYaiJ6NmZyBN3qmC
	 ek5kzdclE7SwHKrIAR0vSA4HdqiuOGF5DOmg2/I4=
Message-ID: <7b7977f5-188f-4a61-b102-90dd85c1442f@arm.com>
Date: Tue, 22 Dec 2026 10:23:04 +0000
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

Reviewed-by: Christian Loehle <christian.loehle@arm.com>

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

