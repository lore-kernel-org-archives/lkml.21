Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364525;
	b=iKOoRTVIw3SgL+MHH/rCn2Sm0JnQJeS9dcS5XtZOjGEf1lyvhi2uy3q9QxXERlxpuRQo
	 saBgVMWRUJXfZs+cjrbGFO6BsQGIGXTrlLCP0LzN0gKpB9iDYg9WPGuuO+DWPRXKrWdv7
	 VxgND+Ar3/z8Jo1pIP5S7hvjkWYTVNR2itTjmUVvDkRGzmszJZ8IGk+JmVov79rsC/v6e
	 Hkd3x6eUFAa929Y1dBKt4Pe0sU3gI4Gkxo2gIdi2G0PE3TFzeY8FSCaZpnoXz4EK9PnSw
	 A6q3DRO4JaGYTxG1sAqcoHXzn0aRTWbKZkM3jd6EVhU24jZM/b2fb773QrrbpnUuPXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364525;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=r/iETG15zNidm0BSIqYyMKW58Qcb1FfVUevR3CDjY4E=;
	b=p4S0FM8V9fbfvwcssA4rxvUjz48iaGpgvpXJYpznedaI6qLpPKUgXd9PB+PwN1xum6hI
	 bwwmvW1jHb5mplMbm+0NeOkIQdWe/7h2t+SGd3iXLGUcAnR9wrkbS5ziPznRJnQg6ECBD
	 ugJb7C1gVIJzW3gM9eqmXJVfFsOUh+DAu5gROY+OzjMT0Fk51x/q7SORhbFervHLLMsJY
	 IRyUUScp4SOCRdLiBQrC38QNIInP4zQT/1+QJ7rSC9v7bkXSKPS1sM7Tbydeq8zYz1B2w
	 xGHPjELeSmz0LWEIE6ifSbA9r25jWBqJDLD3oX9G0f75rPR8sz1o6CwO3UtjwL07wMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SE4Zl8jP;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FCAA606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FCAA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SE4Zl8jP
Received: from [10.94.176.68] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id 31D7020B7169;
	Thu,  3 Dec 2026 22:08:41 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 31D7020B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796364524;
	bh=r/iETG15zNidm0BSIqYyMKW58Qcb1FfVUevR3CDjY4E=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=SE4Zl8jP5e+y59QBLwzQJF1Nmr51wmke9EPDSWSNKCzsPchKipkp2hhxfZNQ4jX+C
	 iM0JBnWWNbJ+1OO5WFGcgnAWhZ9+HwT68Jc3GdMTmn9LvAT3L1BuZEtypDIlaZ1XnP
	 AfBdOT0WmHJ3H1Lp0sWChYH3AhiuXH76nmYRoqk8=
Message-ID: <78b2c34e-0408-43a8-a4d3-19eb2fa6ecf1@linux.microsoft.com>
Date: Fri, 4 Dec 2026 11:38:40 +0530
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
Subject: Re: [PATCH 1/2] mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
To: "Pandey, Radhey Shyam" <radheys@amd.com>, jassisinghbrar@gmail.com,
 michal.simek@amd.com, tanmay.shah@amd.com, saeed.nowshadi@amd.com,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 ssengar@linux.microsoft.com, tgopinath@linux.microsoft.com,
 srivatsa@csail.mit.edu
References: <20261103062051.676519-1-ptsm@linux.microsoft.com>
 <15903ed0-d3bd-4cf9-a051-ec663411ae38@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <15903ed0-d3bd-4cf9-a051-ec663411ae38@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 04-11-2026 11:23, Pandey, Radhey Shyam wrote:
> On 11/3/2026 11:50 AM, Prasanna Kumar T S M wrote:
>> On driver removal, the CPUHP_AP_ONLINE_DYN CPU hotplug state is removed
>> instead of the its actual state. This can leave the mailbox driver
>> callbacks dangling. Use the actual CPU hotplug state during driver
>> removal.
>>
>> Hotplug registration failures are also ignored, allowing probe to
>> succeed without the callbacks needed to enable interrupts on CPUs
>> brought online later.
>>
>> Fixes: 6ffb1635341be ("mailbox: zynqmp: handle SGI for shared IPI")
> 
> Nit - only first 12 characters of the SHA-1 ID are sufficient.
> 
> Also describe the failure signature and how the error is reproduced.

The issue was identified by code inspection.

> 
>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>> ---
>>   drivers/mailbox/zynqmp-ipi-mailbox.c | 14 +++++++++++---
>>   1 file changed, 11 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/mailbox/zynqmp-ipi-mailbox.c b/drivers/mailbox/ 
>> zynqmp-ipi-mailbox.c
>> index 42d2583e44ca..b0643ee75db0 100644
>> --- a/drivers/mailbox/zynqmp-ipi-mailbox.c
>> +++ b/drivers/mailbox/zynqmp-ipi-mailbox.c
>> @@ -136,6 +136,7 @@ struct zynqmp_ipi_pdata {
>>       unsigned int method;
>>       u32 local_id;
>>       int virq_sgi;
>> +    enum cpuhp_state hp_state;
> 
> Warning: drivers/mailbox/zynqmp-ipi-mailbox.c:141 struct member 
> 'hp_state' not described in 'zynqmp_ipi_pdata'
> 
>>       int num_mboxes;
>>       struct zynqmp_ipi_mbox ipi_mboxes[] __counted_by(num_mboxes);
>>   };
>> @@ -863,15 +864,22 @@ static int xlnx_mbox_init_sgi(struct 
>> platform_device *pdev,
>>       irq_set_status_flags(pdata->virq_sgi, IRQ_PER_CPU);
>>       /* Setup function for the CPU hot-plug cases */
>> -    cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "mailbox/sgi:starting",
>> -              xlnx_mbox_cpuhp_start, xlnx_mbox_cpuhp_down);
>> +    pdata->hp_state = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
>> +              "mailbox/sgi:starting", xlnx_mbox_cpuhp_start,
> 
> what is :starting here ?
> 
> 
>> +              xlnx_mbox_cpuhp_down);
>> +    if (pdata->hp_state < 0) {
>> +        irq_clear_status_flags(pdata->virq_sgi, IRQ_PER_CPU);
>> +        free_percpu_irq(pdata->virq_sgi, &per_cpu_pdata);
>> +        irq_dispose_mapping(pdata->virq_sgi);
>> +        return pdata->hp_state;
> 
>   1. The new error path double-frees and then hits BUG().
> Please reconfirm.
> 
> zynqmp_ipi_probe() sets pdata->irq_type before calling 
> xlnx_mbox_init_sgi(), and its only error label runs
>    zynqmp_ipi_free_mboxes() → xlnx_mbox_cleanup_sgi() whenever irq_type 
> == IPI_IRQ_TYPE_SGI. So the new unwind runs, then the caller's unwind 
> repeats
>    irq_clear_status_flags(), free_percpu_irq() and 
> irq_dispose_mapping(). Before any of that, cleanup calls 
> cpuhp_remove_state(pdata->hp_state) with the negative errno still in the 
> field, and _cpuhp_remove_state_cpuslocked() opens with 
> BUG_ON(cpuhp_cb_check(state)), which rejects anything <= CPUHP_OFFLINE. 
> A failed hotplug registration now panics instead of failing probe.
> 
> 
>> +    }
>>       return ret;
>>   }
>>   static void xlnx_mbox_cleanup_sgi(struct zynqmp_ipi_pdata *pdata)
>>   {
>> -    cpuhp_remove_state(CPUHP_AP_ONLINE_DYN);
>> +    cpuhp_remove_state(pdata->hp_state);
>>       on_each_cpu(xlnx_disable_percpu_irq, NULL, 1);

