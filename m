Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586349;
	b=yxKiGfDHHCQGDMC8XIokxZS1IweDmhBTJcSERXSV22F53Zb01d02JVjEZlHAg9fjhdLX
	 SnQwq5Bj+oiVoaNjgVBruNxCwIQptpMM6CREGEj6HnVeGwx61xa2IwGiU90xioKs9x/SE
	 pmJ+WVg3jv7L69/W57dosM9tRh2SDQFw8CN7gtyg4Smc+cfUkG2BMu+k63MH1VXWuA+WU
	 4ASmt8cO0oLna5SOlqLDD12gZa8PiyG9/N1cagaG8blTNxcf6Ye37N/GZV8IXIbky8QLO
	 eXaHhdqR3uYHf3fgxjN2GxHNf1mYcy+LyUd1GAsDGXOu9j9Ecx2EmA2lWgZey1+WMfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586349;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s7a/C7Pk0B3O39EDtSx6hjS0IhidtPOGtfyU1uz38WU=;
	b=SEcEH7VOzXFtPbTptdAdKoe7JQ5GGeLzFFzybtvJ+4+D+HxpPtDL8XyX0jkgJWpEIYoH
	 Yt45qLnEJp7NeErTCQL+m/+s3732G0C+9D6E088cqi+qTapAetA1HFTJKH7sglrfwsIW2
	 gVTkQJh0amS5MvSQR5oKa8CODrMbTTGG4cbcb3+Ce9eobNOQb82HXP/+YWJxhzhhbaxDS
	 0IlhsodWC0wXxaVl/3jL0At6zYOgYEb1jUn5bsCpCPiRB3xtvD0I6jusRoF83PMZe3J/E
	 WZUbiB9ahWRJMGEm3llSkv+G3XH5s5XGQedRCQD6vBeM/g6aoskn4mnOcM/Qu0GYyTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="NUZq/TuG";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4883606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4883606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NUZq/TuG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E2ED0143D;
	Fri, 18 Dec 2026 01:32:23 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.81.85])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 57EE73F632;
	Fri, 18 Dec 2026 01:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797586346; bh=5jwZLzJFHO4LE7dWyR0dXaGbiJfiYubcJr80baH+Z8g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NUZq/TuGbV9OWRXW2aiyZSc7Hj0XEbJhKE7o8bgC0QI1WGA69O3gJx7vXfXgYuO6v
	 257P9BmMrJxmMfHQPwnuyRXu1YL50Wz+K1PuT6sskfcrNs9L8Z/QVNgGZamm6nMp0G
	 QaThzVignyHRWUmr8kehZNamTduBNPMQEKDtYmKY=
Message-ID: <5ca8aff3-81ca-4868-a591-6c3913e92cd0@arm.com>
Date: Fri, 18 Dec 2026 09:32:15 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
To: Jinjie Ruan <ruanjinjie@huawei.com>, clarke.li@hj-micro.com,
 james.morse@arm.com, andre.przywara@arm.com
Cc: reinette.chatre@intel.com, fenghuay@nvidia.com,
 srivathsa.rao@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
 gshan@redhat.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261126020029.686144-1-clarke.li@hj-micro.com>
 <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <00a2eba7-0630-4e4c-8d76-1eeba57dff57@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jinjie,

On 18/12/2026 03:22, Jinjie Ruan wrote:
> Hi Hongnan, could the following patch solve your problem?
> 
> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
> index 27abf60f4d67..ba8386d4c06a 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -2959,30 +2959,19 @@ static irqreturn_t mpam_ppi_handler(int irq,
> void *dev_id)
>  	return __mpam_irq_handler(irq, msc);
>  }
> 
> -/*
> - * MMIO based MSC accesses must run in non-preemptible context, as they
> - * might have affinity requirements to check.
> - * MPAM-Fb based MSC accesses must NOT run in hard-IRQ context, as they
> - * can sleep.
> - * So split the IRQ handling up, depending on the MSC access type.
> - */
> -static irqreturn_t mpam_shared_hard_irq(int irq, void *dev_id)
> +/* MMIO based MSC accesses must run in non-preemptible context. */
> +static irqreturn_t mpam_mmio_irq_handler(int irq, void *dev_id)
>  {
>  	struct mpam_msc *msc = dev_id;
> 
> -	if (msc->iface == MPAM_IFACE_MMIO)
> -		return __mpam_irq_handler(irq, msc);
> -
> -	return IRQ_WAKE_THREAD;
> +	return __mpam_irq_handler(irq, msc);
>  }
> 
> -static irqreturn_t mpam_shared_thread_irq(int irq, void *dev_id)
> +/* MPAM-Fb based MSC accesses can sleep, so run them in a thread. */
> +static irqreturn_t mpam_fb_thread_irq(int irq, void *dev_id)
>  {
>  	struct mpam_msc *msc = dev_id;
> 
> -	if (msc->iface == MPAM_IFACE_MMIO)
> -		return IRQ_HANDLED;
> -
>  	return __mpam_irq_handler(irq, msc);
>  }
> 
> @@ -3018,10 +3007,17 @@ static int mpam_register_irqs(void)
>  			smp_call_function_many(&msc->accessibility,
>  					       &_enable_percpu_irq, &irq,
>  					       true);
> +		} else if (msc->iface == MPAM_IFACE_MMIO) {
> +			err = devm_request_irq(&msc->pdev->dev, irq,
> +					       &mpam_mmio_irq_handler,
> +					       IRQF_SHARED,
> +					       "mpam:msc:error", msc);
> +			if (err)
> +				return err;
>  		} else {
>  			err = devm_request_threaded_irq(&msc->pdev->dev, irq,
> -							&mpam_shared_hard_irq,
> -							&mpam_shared_thread_irq,
> +							NULL,
> +							&mpam_fb_thread_irq,
>  							IRQF_SHARED | IRQF_ONESHOT,
>  							"mpam:msc:error", msc);

Doesn't this forbid sharing of interrupts between MMIO MSC and MPAM-Fb MSC?

Thanks,

Ben

>  			if (err)

