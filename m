Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305473;
	b=Dy/sH5PWXR/MKU/tOXj7+QJh/hoKAWTGi1ABU21lbdevvMC4g/ZfGLA/6iVhxvgaCIPq
	 o80hwRBuwm1GLzz5lqvthgHrhSc2hOywfRb9jspmEnyjLi4m9rgHfybs3s14nJwGF1fVE
	 cEmpy1JMx3n5MsCGlStF2dYTyCdruiC8k8IIHAo0+3v0gdZN+tJ14OO1bCpos/ga4Onap
	 A+1ZBhCfzr19cLR142U6uVyqK6IgpFC7nriw8V0wBgV3TbLfjTj10H8qsxnZeqoz0wWj4
	 FIVyJvA5PQDkRoH81DQRcFSNsU2SsU0QURxVEBlOFy+5zoXvGxLjvfojXfwN43llClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305473;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f9wqmGH5AVdbIj/q6kbdTE5ziKKuUsRfqu1474dMbh8=;
	b=xeenfg227lvoQ94Q9P6F8tF8chhGkSxwTgJvVYgsQcPr89KYLPI4blztw91rQamOYaXo
	 lvoZRBkTcKkN0P5EZjDXSZykV7TU5ZYrh0To14nFQp2U+U36duzXzho6lDGoQPM9/uNt3
	 fORm4HBtn0hpDpX2cXb1kCI/MvqND03e3YsO5xmjoo+lNvHlm/H9dMEapExW2CQkVqnC/
	 12EwzikFeJBUIVJ7Of/TQ5+3VWzTlNvLFhQFU43yLjAJyv6bh7wEsVmXe12GeWCb7+AOF
	 RyHOTeheptXlJhrtLavqIvUJut5QIwhAFsBHYp7G6bPwP9RahyzqKlKNezV4JAtG8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VmVi3aU9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF2EB606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF2EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VmVi3aU9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B13A4497;
	Thu,  3 Dec 2026 05:44:29 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 25D6A3F7D8;
	Thu,  3 Dec 2026 05:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305472; bh=iZm6ibMpY/lU+YSAKboznXRWcJDFFv3yko4OutxMKWs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VmVi3aU9FXK1Obt4Ym4xAr5TZZP2NdhCMbXLYe2jMqmcukWdykb4G56U8yZFkyzgQ
	 209W+HapSvmP5Tfa/r6/D+oR7rIaqLB7zYeG1Po6jYH50ZNfdId4rL3zPnv84TJPuq
	 t4KuoRMaQbcLRuZvE32Q0cL0a5jFAKcU2703fMOs=
Message-ID: <91d30f76-86bc-4099-b8eb-080826f09751@arm.com>
Date: Thu, 3 Dec 2026 13:44:28 +0000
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
Subject: Re: [PATCH] irqchip/gic-v5: Rename gicv5_hwirq_init() to
 gicv5_hwirq_set_priority()
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 radu@rendec.net, tglx@kernel.org, maz@kernel.org
References: <20261203095338.111945-1-vladimir.murzin@arm.com>
 <axFP8AEhvXVs48WB@red-moon>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <axFP8AEhvXVs48WB@red-moon>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 11:18, Lorenzo Pieralisi wrote:
> On Thu, Dec 03, 2026 at 09:53:38AM +0000, Vladimir Murzin wrote:
>> Since commit a1ee1a1ca75b ("irqchip/gic-v5: Defer default SPI and LPI
>> IAFFID programming"), gicv5_hwirq_init() only sets the interrupt
>> priority. Rename it to reflect its actual functionality.
>>
>> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
>> ---
>>  drivers/irqchip/irq-gic-v5.c | 20 +++++++++++---------
>>  1 file changed, 11 insertions(+), 9 deletions(-)
>>
>> diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
>> index 8c0303af71e7..14ed0c384f72 100644
>> --- a/drivers/irqchip/irq-gic-v5.c
>> +++ b/drivers/irqchip/irq-gic-v5.c
>> @@ -85,16 +85,18 @@ static void gicv5_ppi_priority_init(void)
>>  	isb();
>>  }
>>  
>> -static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
>> +static void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
>>  {
>>  	u64 cdpri;
>>  
>> -	if (hwirq_type == GICV5_HWIRQ_TYPE_LPI || hwirq_type == GICV5_HWIRQ_TYPE_SPI) {
>> -		cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
>> -			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
>> -			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
>> -		gic_insn(cdpri, CDPRI);
>> -	}
>> +	if (WARN_ON(hwirq_type != GICV5_HWIRQ_TYPE_LPI && hwirq_type != GICV5_HWIRQ_TYPE_SPI))
>> +		return;
> If we want to warn it does not make much sense to make it a runtime one given
> that we always pass in constant values.
> 
> Can we make this function always inline and turn this run-time check into
> a BUILD_BUG_ON() ?
> 

Absolutely! v2 is on its way!

Cheers
Vladimir

> Thanks,
> Lorenzo
