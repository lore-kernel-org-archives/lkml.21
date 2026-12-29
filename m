Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511051;
	b=cFv4we/FAZ+fTe1km2lKAwHp5yW3cwf55MV0eNorQ7eK15WbGNbiUmWQwUwg2baiEUA6
	 pL0BTVFHc8DW/gIrf8m+S3o0luZDLSQmcJ7vmSe0l2T2b6HpW+Iaa0j6zAUP1f9fNN0HU
	 JvOmf73ReiZAINqHfNi3E0/FKxYu2xszd5N0PaxHqkUNbl0jIm6lJldCSA8nbjTPaEidw
	 nhzywKBDr9hupm0JzduudgdIAf7sREM0jTGI216jUmgZUjHcnAeyhfXUNgfs1LOLKrY6G
	 woUmgHB4WeuoJtB0PvFr4wucCZh70aAhw0Wo46CBUn8Ga+z95qOUxkrQsfSpyjlcwbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511051;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:CC:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=7dMzS4jS5mSuqVAj46c0qhWywAI3g4fau6kYyrlZ0Cc=;
	b=AGptF9hSQB61eMASe2O1X9MCd8ygDjRcCyqsEJd5hvfOdviIQjbq2XeZPOB3vyN8tV5p
	 gKJaSKLb7UWn4rGQZAP1a/bHlrmFmxGNcttsFgzyxiZE8eygNn+KCGCMpSpq9lXXXXcLt
	 rIDAfmypl31UWYIxz5iNAqgnkYHoR27trMYr+ZmVhgaIJ66B11xr17N6B7JW6XCdNhD1/
	 evt1LCJ3jYQpfqueWiA1lsAVgLVSJxUn517JDcNZwoXa2wArDsXC0WU8jA8VBKc7P6vCY
	 1+tM7hQu7ClvZIXYB7DT7pwHkY+0WTXSYZJ/f5TFUAB1lTRuzoXJ6ufaeLR/6zvcIpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ffwC6r29;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B243606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B243606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ffwC6r29
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=7dMzS4jS5mSuqVAj46c0qhWywAI3g4fau6kYyrlZ0Cc=;
	b=ffwC6r29f4RMIQ4OoMfbqn+9G3A4WyWj35iVj72USMsEzotXJMz5OeAhha1slP2wIiLuIlbJl
	RiFZZmpaP7fW3QvNTDF6rNN42DgkcVdYpg8P60y5+ytYjdUOr4l3zsfHRfLxXACFVY5Ybkz1VNk
	e9y1DKgaUp0GLpL3/Q6kg8c=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jyxmW3XQdzpTKc;
	Tue, 29 Dec 2026 10:22:03 +0800 (CST)
Received: from whupemk200005.china.huawei.com (unknown [7.152.185.164])
	by mail.maildlp.com (Postfix) with ESMTPS id DB1AB40561;
	Tue, 29 Dec 2026 10:24:05 +0800 (CST)
Received: from [10.67.109.234] (10.67.109.234) by
 whupemk200005.china.huawei.com (7.152.185.164) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 10:24:04 +0800
Message-ID: <73fa59e2-16b2-4273-acba-eafe90392805@huawei.com>
Date: Tue, 29 Dec 2026 10:24:03 +0800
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
Subject: Re: [PATCH] sched/cache: Avoid redundant per-CPU initialization in
 mm_init_sched()
Content-Language: en-US
To: James Sawyer <jamessawyer@outlook.com>, Qing Wang <wangqing7171@gmail.com>
CC: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel
 Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak <kprateek.nayak@amd.com>, Tim Chen <tim.c.chen@linux.intel.com>, Chen
 Yu <yu.c.chen@intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
References: <20261224101608.292973-1-wangqing7171@gmail.com>
From: Luo Gengkun <luogengkun2@huawei.com>
In-Reply-To: <20261224101608.292973-1-wangqing7171@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemk200005.china.huawei.com (7.152.185.164)



On 2026/12/24 18:16, Qing Wang wrote:
> The per-CPU allocator already clears every sched_cache_time slot.
> mm_init_sched() then walks all possible CPUs again to zero runtime
> and copy each runqueue's epoch, even for a short-lived mm that will
> only run on one CPU.
> 
> Remove the redundant per-CPU initialization loop. Both
> account_mm_sched() and fraction_mm_sched() call __update_mm_sched()
> under cpu_epoch_lock before adding to or reading runtime. The first
> update advances the slot to the current runqueue epoch, and decaying
> a zero runtime still gives zero.
> 
> The benefit grew with the number of possible CPUs. Tests ran in x86-64
> QEMU TCG with four CPUs online and cache-aware scheduling enabled.
> Timings exclude child exit and reaping. Each column shows the median
> of eight paired runs.
> 
> Possible CPUs  Operation    Base p50 (us)  Patched p50 (us)   Diff (%)
>              4  fork                247.21            250.68     +1.00%
>              4  exec                443.63            441.36     -0.70%
>              4  fork + exec         818.78            813.11     -0.12%
>             64  fork                308.21            290.27     -4.81%
>             64  exec                505.50            482.98     -4.12%
>             64  fork + exec         955.47            903.55     -5.27%
>            192  fork                396.18            350.01    -11.48%
>            192  exec                619.77            558.05     -9.89%
>            192  fork + exec        1192.64           1069.26     -9.81%
> 
> Bare-metal measurements are not yet available but would give a better
> estimate of the real-world performance gains.
> 
> Signed-off-by: Qing Wang <wangqing7171@gmail.com>
> ---
>   kernel/sched/fair.c | 23 ++++++++++-------------
>   1 file changed, 10 insertions(+), 13 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index da0d9e19c457..40a151f09edf 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1603,8 +1603,7 @@ int mm_init_sched(struct mm_struct *mm,
>   		  struct sched_cache_time __percpu *_pcpu_sched)
>   {
>   	struct sched_cache_group *grp;
> -	unsigned long epoch = 0;
> -	int i;
> +	int cpu;
>   
>   	grp = kzalloc_obj(*grp);
>   	if (!grp) {
> @@ -1613,18 +1612,16 @@ int mm_init_sched(struct mm_struct *mm,
>   		return -ENOMEM;
>   	}
>   
> -	for_each_possible_cpu(i) {
> -		struct sched_cache_time *pcpu_sched = per_cpu_ptr(_pcpu_sched, i);
> -		struct rq *rq = cpu_rq(i);
> -
> -		pcpu_sched->runtime = 0;
> -		/* a slightly stale cpu epoch is acceptible */
> -		pcpu_sched->epoch = rq->cpu_epoch;
> -		epoch = rq->cpu_epoch;
> -	}
> -
> +	/*
> +	 * No need to initialize _pcpu_sched here. The per-CPU allocator
> +	 * zeroes runtime, and __update_mm_sched() synchronizes the epoch
> +	 * before use. Decaying a zero runtime still yields zero.
> +	 *
> +	 * Keep using the last possible CPU's epoch for grp->epoch.
> +	 */
> +	cpu = cpumask_last(cpu_possible_mask);
>   	raw_spin_lock_init(&grp->lock);
> -	grp->epoch = epoch;
> +	grp->epoch = READ_ONCE(cpu_rq(cpu)->cpu_epoch);

Hi Qing,

Using the last possible CPU's epoch for grp->epoch doesn't seem very
meaningful here. Would it be better to just use raw_smp_processor_id()
instead?

grp->epoch = READ_ONCE(cpu_rq(raw_smp_processor_id())->cpu_epoch);

Thanks,
Gengkun

>   	grp->cpu = -1;
>   	grp->next_scan = jiffies;
>   	grp->nr_running_avg = 0;
