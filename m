Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587065;
	b=1SfkBxUnbczgIqRtQkpSPu+llDqUYpvx9537cMXNrEUpFrCS+HrYFe8TTrp6KdVGFUmb
	 HJK27/vogujukNmBRBFb2BUIed3rDVpBFmpGGiBeDGwAKdujboC4Gb6sNsGAweYNBBFrc
	 IMyM/GGqbyoHoE0fPVS3HRylUcNUk4uxcwNKQa63dcXAr/KSE8nPIz7/ZpLh8Bc0IQQsB
	 tARiTAq84bEW71gQhG/70z2LYUBFL6bgM0obKBUsB9SXipTAFtXOns3yEG4HrZINCn1Ud
	 Hv1HW2G2GSuqeWdczYHn56ErdvQ5wnSKxhWXqUyd9Lr0EnsLWgpf1ybhBBXXCxkIUew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587065;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=WtF5qzdt5k+awVl8kjcvHncCjC/W339bSSZvYt8XddU=;
	b=FVNOtpg3kfCY3v9/y9U6F2scgLF+H6kxrDIwK+jNP9VBcuggGHh6gGYyEPWWKmXx+dEl
	 mGQya9/ceDL5/nNSuoobl/UNJFw3fDwacdStQzvugxyrIQ2bODFVrgDd/cBR/pM6w8++d
	 6poDQM6Q/Jmb4GbgZCPIYHbQ4Oy10OTdLPX+oTD4GlbDZErbprpDL/pa8qSSGQN64ZqIb
	 N3XwJSS3ji2zgXEC0jxT3RSokG/VzIZ24GOhkgYzkLFk/cde3MeCDgVK4Me0Dk5H8Ij5K
	 K7aq/zR+L8KOwYRSe9LyB1ldYMUOpX0Vb0GQT+va2U0YjQIQ9ykVIyfRGZIb1s2oJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=w+0C5pa2;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0633606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0633606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=w+0C5pa2
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=WtF5qzdt5k+awVl8kjcvHncCjC/W339bSSZvYt8XddU=;
	b=w+0C5pa2cfd1NB89+NOALvgrMT8sE4FJ35sXJIvb0hJMKWGquAm78LGTkpsDN9MY3V/g3UiqI
	jRqCIakHaacpkTDl3730DcWFnCvW5qCtG1mlsVsN/LWH2gfaIxkVncD3FqxpVtz9K6GsQTsFRmS
	cWCn64kWwKOfx8kbVU0qqJQ=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jrN3y1vSDz12LDl;
	Fri, 18 Dec 2026 17:42:38 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 98BD24057B;
	Fri, 18 Dec 2026 17:44:14 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 17:44:13 +0800
Message-ID: <1c1f6796-1560-41af-9ddb-c511e922db8c@huawei.com>
Date: Fri, 18 Dec 2026 17:44:13 +0800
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
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
To: Ben Horgan <ben.horgan@arm.com>, <clarke.li@hj-micro.com>,
	<james.morse@arm.com>, <andre.przywara@arm.com>
CC: <reinette.chatre@intel.com>, <fenghuay@nvidia.com>,
	<srivathsa.rao@oss.qualcomm.com>, <jonathan.cameron@oss.qualcomm.com>,
	<gshan@redhat.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
References: <20261126020029.686144-1-clarke.li@hj-micro.com>
 <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
 <5ca8aff3-81ca-4868-a591-6c3913e92cd0@arm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <5ca8aff3-81ca-4868-a591-6c3913e92cd0@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/12/18 17:32, Ben Horgan 写道:
> Hi Jinjie,

Hi Ben,

> 
> On 18/12/2026 03:22, Jinjie Ruan wrote:
>> Hi Hongnan, could the following patch solve your problem?
>>
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index 27abf60f4d67..ba8386d4c06a 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -2959,30 +2959,19 @@ static irqreturn_t mpam_ppi_handler(int irq,
>> void *dev_id)
>>  	return __mpam_irq_handler(irq, msc);
>>  }
>>
>> -/*
>> - * MMIO based MSC accesses must run in non-preemptible context, as they
>> - * might have affinity requirements to check.
>> - * MPAM-Fb based MSC accesses must NOT run in hard-IRQ context, as they
>> - * can sleep.
>> - * So split the IRQ handling up, depending on the MSC access type.
>> - */
>> -static irqreturn_t mpam_shared_hard_irq(int irq, void *dev_id)
>> +/* MMIO based MSC accesses must run in non-preemptible context. */
>> +static irqreturn_t mpam_mmio_irq_handler(int irq, void *dev_id)
>>  {
>>  	struct mpam_msc *msc = dev_id;
>>
>> -	if (msc->iface == MPAM_IFACE_MMIO)
>> -		return __mpam_irq_handler(irq, msc);
>> -
>> -	return IRQ_WAKE_THREAD;
>> +	return __mpam_irq_handler(irq, msc);
>>  }
>>
>> -static irqreturn_t mpam_shared_thread_irq(int irq, void *dev_id)
>> +/* MPAM-Fb based MSC accesses can sleep, so run them in a thread. */
>> +static irqreturn_t mpam_fb_thread_irq(int irq, void *dev_id)
>>  {
>>  	struct mpam_msc *msc = dev_id;
>>
>> -	if (msc->iface == MPAM_IFACE_MMIO)
>> -		return IRQ_HANDLED;
>> -
>>  	return __mpam_irq_handler(irq, msc);
>>  }
>>
>> @@ -3018,10 +3007,17 @@ static int mpam_register_irqs(void)
>>  			smp_call_function_many(&msc->accessibility,
>>  					       &_enable_percpu_irq, &irq,
>>  					       true);
>> +		} else if (msc->iface == MPAM_IFACE_MMIO) {
>> +			err = devm_request_irq(&msc->pdev->dev, irq,
>> +					       &mpam_mmio_irq_handler,
>> +					       IRQF_SHARED,
>> +					       "mpam:msc:error", msc);
>> +			if (err)
>> +				return err;
>>  		} else {
>>  			err = devm_request_threaded_irq(&msc->pdev->dev, irq,
>> -							&mpam_shared_hard_irq,
>> -							&mpam_shared_thread_irq,
>> +							NULL,
>> +							&mpam_fb_thread_irq,
>>  							IRQF_SHARED | IRQF_ONESHOT,
>>  							"mpam:msc:error", msc);
> 
> Doesn't this forbid sharing of interrupts between MMIO MSC and MPAM-Fb MSC?

You are right. If a platform supports both the MMIO MSC and MPAM-Fb  MSC
and the ACPI table configures them to the same SPI interrupt number.,
this solution has the problem you mentioned. If the platform supports
only the MMIO or MPAM-Fb, I understand that this solution can be used to
solve the problem simply.

The extended per-action oneshot mask solution seems more universal, but
it may be difficult to push for its merge.

Thanks,
Jinjie

> 
> Thanks,
> 
> Ben
> 
>>  			if (err)
> 

