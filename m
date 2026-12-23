Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015369;
	b=QOmUV6CDv4co37RXcfvjfRUOKFp9vmFB2ZudqTsSnRiSCZ0YpdnonAV8fSznUGX+/tNE
	 jIssrb6ixdJMza+GR/1eFax1WH8tJqcwId1HZMIneQYl0eqO3dJRANbfj1xUXAnA2ywV2
	 h18hjYjUD8Fb/oFhA7Wxzlx33IlSdY2aeqJpZ+dT/5ECECOKrVAEc8C91NLOSJmYb6IpZ
	 iNlKefunaYSmFlcx7PFz8UeZ1UVN6suxoutA5pi1G92ct9hNR/K3ocS9kpBBqOFhoFO1H
	 Ag8fZ8QlWbc7nWMnSAom7rq1MD9fc14V8CWEwFkvV4SMEKGG3dXF3WumFcCiQxDGkZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015369;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Pat5JhFq0q/tcXk0lYbiBYnTSbEzsksbgqkjZ1U2nK8=;
	b=ffa4M5YcSb4YPBBsZUmDGYM9zHsenz5wY+PyU6wyf2ke6NtXgb+y7E2P2kNjJYZIk5zK
	 S7YyKqERUbmx2BEm1uly5GVoEvAM5/D2Lot0+rcikaBlxAYWX9aYliE+QCCwIijpx/tcS
	 bhDYsOIBbhCg7aGjeMm8u9JzyttPt1wURZFAb8yEoW8pbowHERnATBh/J4AtaZRMhpCVf
	 75htv76QoMb8zR/qWWix4nEqTda48UZXnzNptuvfQovzKzq2POTrZVDxQzdUrWTi5Hjaz
	 /+nO0mVOCKVB71+GDT6E6KRRE7Mvhe5TTFHTVkC9dwLMJmSRkuK+JUPAanyqY9VvjbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ciJFuOi5;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D8A606A31A;
	Wed, 23 Dec 2026 08:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ciJFuOi5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798015370; x=1829551370;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Pat5JhFq0q/tcXk0lYbiBYnTSbEzsksbgqkjZ1U2nK8=;
  b=ciJFuOi5278v7QGrBPzJAlh9C1rexv8a1w8hCqzNyF6K084HAq5ccQXS
   udyrRrlBX9DrQcKlESXZPfeShShXDIFsRWd9f+/1IGfa7DU0A3YnYMUSC
   ro4Sh88emDLdVo9rGG3WPv11ZvPRZYVMktEUT/UkR6Sxqnz9ejVfC4TvU
   RVqzESfF5qh7Gswx+30CtuCoPMUVlJZIt41m2tFf+WZcFVB9bkTsCcp73
   QDiS8hVan5cBJ+oUawe0nMYoWT5XKZvt10SYsxilFjUhDznd0TgpUnaWa
   DkOLDEIYF03SkE/toMD9AGad1zv5f49NLo+VWfZYsSj5EBLtRb4/2sL8I
   Q==;
X-CSE-ConnectionGUID: KCclrwfqSbmBhZr2HPgelQ==
X-CSE-MsgGUID: 8aXCExAgR2mxdh5p3djddw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7056837"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7056837"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:42:49 -0800
X-CSE-ConnectionGUID: Uxxw/jTOSeWPxeNos4aiAA==
X-CSE-MsgGUID: RyrmJBflRi2rcrl4uu63TQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19796391"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:42:48 -0800
Received: from [10.107.18.217] (unknown [10.107.18.217])
	by linux.intel.com (Postfix) with ESMTP id 0F12620B8CEE;
	Wed, 23 Dec 2026 00:42:45 -0800 (PST)
Message-ID: <d8495f00-e338-46df-bf67-62ec5a46b485@linux.intel.com>
Date: Wed, 23 Dec 2026 16:42:44 +0800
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
Subject: Re: [PATCH 2/4] pps: generators: cancel TIO timer outside spinlock
To: Rodolfo Giometti <giometti@enneenne.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <20261202172254.1188109-3-khai.wen.tan@linux.intel.com>
 <2af530dc-9bc5-48b9-a8ec-5bf5f1cedde6@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <2af530dc-9bc5-48b9-a8ec-5bf5f1cedde6@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/2026 5:29 PM, Rodolfo Giometti wrote:
> On 02/12/2026 18:21, KhaiWenTan wrote:
>> From: Voon Weifeng <weifeng.voon@intel.com>
>>
>> Move hrtimer_cancel() out of the spinlocked section. The timer
>> callback takes the same lock, so cancelling while holding it can
>> deadlock. Serialize enable, disable and removal with a mutex.
> 
> About the mutex: after 1/4 every ->enable() call runs under
> pps_gen->info_lock, so what does it protect besides removal?
> 
> If the mutex is needed only from 3/4 on, could it move there, and
> this patch just move hrtimer_cancel() out of the spinlock?
> 

Agree, mutex can move to 3/4 to simplify 2/4 to just move 
hrtimer_cancel() out of spinlock. Will update in v2.

Best Regards,
KhaiWen
>>
>> Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
>> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
>> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
>> ---
>>   drivers/pps/generators/pps_gen_tio.c | 25 +++++++++++++++++++++----
>>   1 file changed, 21 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
>> index c6d41fb2105f..9e3142041269 100644
>> --- a/drivers/pps/generators/pps_gen_tio.c
>> +++ b/drivers/pps/generators/pps_gen_tio.c
>> @@ -13,6 +13,7 @@
>>   #include <linux/hrtimer.h>
>>   #include <linux/io-64-nonatomic-hi-lo.h>
>>   #include <linux/module.h>
>> +#include <linux/mutex.h>
>>   #include <linux/platform_device.h>
>>   #include <linux/pps_gen_kernel.h>
>>   #include <linux/timekeeping.h>
>> @@ -44,6 +45,7 @@ struct pps_tio {
>>   	struct hrtimer timer;
>>   	void __iomem *base;
>>   	u32 prev_count;
>> +	struct mutex mutex;
>>   	spinlock_t lock;
>>   	struct device *dev;
>>   };
>> @@ -167,22 +169,31 @@ static enum hrtimer_restart hrtimer_callback(struct hrtimer *timer)
>>   static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
>>   {
>>   	struct pps_tio *tio = container_of(pps_gen->info, struct pps_tio, gen_info);
>> +	unsigned long flags;
>> +	int ret = 0;
>>   
>> +	mutex_lock(&tio->mutex);
>>   	if (!timekeeping_clocksource_has_base(CSID_X86_ART)) {
>>   		dev_err_once(tio->dev, "PPS cannot be used as clock is not related to ART");
>> -		return -ENODEV;
>> +		ret = -ENODEV;
>> +		goto out_mutex;
>>   	}
>>   
>> -	guard(spinlock_irqsave)(&tio->lock);
>> +	if (!enable)
>> +		hrtimer_cancel(&tio->timer);
>> +
>> +	spin_lock_irqsave(&tio->lock, flags);
>>   	if (enable && !pps_gen->enabled) {
>>   		pps_tio_direction_output(tio);
>>   		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
>>   	} else if (!enable && pps_gen->enabled) {
>> -		hrtimer_cancel(&tio->timer);
>>   		pps_tio_disable(tio);
>>   	}
>> +	spin_unlock_irqrestore(&tio->lock, flags);
>>   
>> -	return 0;
>> +out_mutex:
>> +	mutex_unlock(&tio->mutex);
>> +	return ret;
>>   }
>>   
>>   static int pps_tio_get_time(struct pps_gen_device *pps_gen,
>> @@ -206,6 +217,7 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
>>   	tio = devm_kzalloc_obj(dev, *tio);
>>   	if (!tio)
>>   		return -ENOMEM;
>> +	mutex_init(&tio->mutex);
>>   
>>   	tio->gen_info.use_system_clock = true;
>>   	tio->gen_info.enable = pps_tio_gen_enable;
>> @@ -233,9 +245,14 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
>>   static void pps_gen_tio_remove(struct platform_device *pdev)
>>   {
>>   	struct pps_tio *tio = platform_get_drvdata(pdev);
>> +	unsigned long flags;
>>   
>> +	mutex_lock(&tio->mutex);
>>   	hrtimer_cancel(&tio->timer);
>> +	spin_lock_irqsave(&tio->lock, flags);
>>   	pps_tio_disable(tio);
>> +	spin_unlock_irqrestore(&tio->lock, flags);
>> +	mutex_unlock(&tio->mutex);
>>   	pps_gen_unregister_source(tio->pps_gen);
>>   }
>>
> 
> Ciao,
> 
> Rodolfo
> 

