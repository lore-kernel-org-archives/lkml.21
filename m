Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798266773;
	b=1srnzxRmSJVEY7gV5cqgGBpGU65slfpxyh9RPU4dDmVHEH0lKXGoPRZHgK8hyfBgknW4
	 aYJRQEBcYGf+VFlUx+B7V6rxjY97eekr7PoZjyvlm1FDJ1iFuBvbN/sWpf3yrMUI3vT18
	 UHdzaI7ls4CgG5WvdTS4NNyWVhwpTxo2blPnWtb4eapl2qJYy3oyZZL6Dxx3lUwJ1afsU
	 4SOZWqv0v+Z0uKDpGYQaL1Mjd/OQKWx2+8+89ofwSYtqjoGeUj27wMrpT4HT+80OKyuj2
	 1yhOmKsleveQ7qNDPLQ5nKySKYwVVxMu7d3iMiOuIXuSpBEDQ5n1nlzfoMy/g5wi8zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266773;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9sk4zhu/C9KyWz5fmGQoJNurenazlF5MMl4qSmuTn9M=;
	b=kjWi1EskQIXKvaWJ3gN9rJdyuxibYayniqHAA+/E7mXG/fxIVK9JCavdpOddDuRFKMcA
	 WYpxBfVIDuNYq/bJ8use/E5vgVMdYExgmXPDdHOYuZrWe+YbYLAqvmRQPqv0il8gFvX8j
	 VIdZdKdPsy+HdH8fy8egQM6mMw+gq5WRX55rhANeKnD0IX6PbfF7jU4Qs1m4K3mBHwipn
	 OLngBTCif+iUvW8dQbuS/tlRYMAYdNAbfmjjtD3ymC+rEf073OFgWBCK6+Wd1z8PI3yaY
	 2eLZnjbedmI2NPFrdeQHpSasqTJN7gHR3ki3lCI2GaANJP/C8nJxeoA6JdUk8qLXCfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFB2606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jxCS26hQbz1rqfl
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:31:46 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id B5C6B4056E
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:32:45 +0800 (CST)
Received: from [10.67.109.234] (unknown [10.67.109.234])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgB3rZSMXy9rSSdDCg--.43063S2;
	Sat, 26 Dec 2026 14:32:45 +0800 (CST)
Message-ID: <4dd3f75e-2f98-4a45-a38e-ad1b3df6d6a7@huaweicloud.com>
Date: Sat, 26 Dec 2026 14:32:44 +0800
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
Subject: Re: [PATCH] sched/cache: Round nr_running_avg away from zero
Content-Language: en-US
To: Chen Yu <yu.c.chen@intel.com>
Cc: hang.zhengyang1010@gmail.com, bsegall@google.com,
 dietmar.eggemann@arm.com, jemmywong512@gmail.com, jhladky@redhat.com,
 juri.lelli@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 mgorman@suse.de, mingo@redhat.com, pauld@redhat.com, peterz@infradead.org,
 rostedt@goodmis.org, tim.c.chen@linux.intel.com, vincent.guittot@linaro.org,
 vschneid@redhat.com
References: <34ee7023301c5f1afa10fa0b87b26dbe43057540.1796981894.git.yu.c.chen@intel.com>
 <20261225093928.3548663-1-luogengkun@huaweicloud.com>
 <ay5Sfn2TSwKYm5dB@chenyu-dev>
From: Luo Gengkun <luogengkun@huaweicloud.com>
In-Reply-To: <ay5Sfn2TSwKYm5dB@chenyu-dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgB3rZSMXy9rSSdDCg--.43063S2
X-Coremail-Antispam: 1UD129KBjvJXoWxZFW7uFy8WF45tr4xKr1UGFg_yoWrWF4fpr
	Z5KF1UtF4kXryY93ZFva1rXr48G34fJayYkw15KFWxAwn0gw1YvryfKa1Y9F1UAwsYyw13
	tFs8XFZrAryFyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS
	14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWr
	XwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0
	s2-5UUUUU==
X-CM-SenderInfo: 5oxrwvpqjn3046kxt4xhlfz01xgou0bp/

On 2026/12/25 19:24, Chen Yu wrote:
> Hi Gengkun,
> 
> On Fri, Dec 25, 2026 at 09:39:28AM +0000, Luo Gengkun wrote:
>> update_avg_scale() tracks nr_running_avg as an integer, and
>> div64_s64(nr_running - nr_running_avg, divisor) truncates any delta
>> smaller than divisor to zero. Once a thread burst pushes nr_running_avg
>> over the LLC limit, the average gets stuck and never decays back below
>> the threshold, permanently disabling cache-aware scheduling for the group.
>>
>> Round the delta away from zero before dividing, the same way
>> perf_adjust_period() does after commit 62c0b1061593 ("perf/core: Fix small
>> negative period being ignored"). A nonzero delta now always moves the
>> average by at least one, so the average properly decays when the group
>> shrinks and converges exactly to a steady sample.
>>
>> For example, assuming an LLC of 16 logical CPUs (SMT2) and a divisor of
>> 4, nr_running_avg behaves as follows:
>>
>> 1. Steady load (sample = 10):
>>     epoch:   1  2  3  4  5  6  7  8  9 10
>>     before:  2  4  5  6  7  7  7  7  7  7  (stuck at 7)
>>     after:   3  5  7  8  9 10 10 10 10 10  (converges to 10)
>>
>> 2. Load drops from 10 to 4 at epoch 11 (LLC threshold = 6):
>>     epoch:  11 12 13 14 15 16 17 18 19 20
>>     before:  7  7  7  7  7  7  7  7  7  7  (never recovers)
>>     after:   8  7  6  5  4  4  4  4  4  4  (recovers, settles at 4)
>>
>> Fixes: deee5e27d5b6 ("sched/cache: Disable cache aware scheduling for processes with high thread counts")
>> Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
>> ---
>> Hi ChenYu, Zhengyang,
>>
>> While reviewing this patch, I noticed a remaining edge case with
>> nr_running_avg. Even after updating it before exceed_llc_nr(), integer
>> truncation in update_avg_scale() can still cause nr_running_avg to get
>> stuck above the LLC threshold once a thread burst happens, preventing
>> cache-aware scheduling from ever recovering when the load drops.
>>
>> Here is a follow-up fix on top of this series to round the delta away
>> from zero before dividing. Any feedback is appreciated!
>>
> 
> 
> The same truncation was discussed under patch 6/6: Jirka saw nr_running_avg stuck at 1 for a
> 2-thread process on POWER9[1]. I first proposed a symmetric minimum step, which is nearly equivalent
> to yours, then made it upward-only because one snapshot that misses a running thread drops the
> average from 2 to 1 and lets the process pass the check. Your example shows that the upward-only
> version can still get stuck above the limit when the load drops, so we need to handle both cases.
> Maybe you can consider that direction and create a new version?
> 
> https://lore.kernel.org/lkml/ayZgw5nw2kDLoYW0@chenyu-dev/
Thanks for the pointer! I've read the discussion under patch 6/6.

I think the root issue is relying on the periodic snapshot, which tends
to undercount active threads (and cpumask_weight(visited_cpus) could
also be skewed by task migrations).

For v2, I'm considering tracking the runnable task count directly via
account_llc_enqueue/dequeue (e.g., maintaining a nr_runnable counter per
cache group) and feeding that into the moving average instead of the
snapshot sample.

I will send out v2 once I've implemented and tested this. How do you
like this approach?

Thanks,
Gengkun
> 
> thanks,
> Chenyu
>   
>> Thanks,
>> Gengkun
>> ---
>>   kernel/sched/fair.c | 12 ++++++++++++
>>   1 file changed, 12 insertions(+)
>>
>> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
>> index 44dbc3a02668..cb751f707cb7 100644
>> --- a/kernel/sched/fair.c
>> +++ b/kernel/sched/fair.c
>> @@ -1984,6 +1984,18 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
>>   	 * factor of EWMA in update_avg().
>>   	 */
>>   	divisor = clamp_t(u32, (factor >> 2), 2, 8);
>> +
>> +	/*
>> +	 * Round away from zero, like perf_adjust_period(). Otherwise,
>> +	 * small deltas get truncated to zero, leaving the average stuck
>> +	 * above the LLC limit when load drops or unable to reach a steady
>> +	 * sample.
>> +	 */
>> +	if (diff >= 0)
>> +		diff += divisor - 1;
>> +	else
>> +		diff -= divisor - 1;
>> +
>>   	*avg += div64_s64(diff, divisor);
>>   }
>>   
>> -- 
>> 2.34.1
>>

