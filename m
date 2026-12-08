Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718839;
	b=IJTfmvY3UKIidFffIrGLq5TtQ5x2LBWyP+5JZUxLL3uReEaQp7d4R08OmLWc2inyZNcv
	 sMt4eD6rH27YBh65VxLaAFMCJ3n6xPxrMSCvAYwQNUXGQ44l/CxFcIwr+BzSdbHlB2ubJ
	 Yt0m9sjqN+MXQ2LXd6/HjZB0eQr9qWpUuTL2l1Ezp6V7ZajAULWSXPS3upAJKWWhvuSs+
	 yBcD+jUbNu9zK5PhUN1t8RCTKm5o0waHQuYkWHx1LOHoc4bQiS73uWwCbgLsMabPD1WqQ
	 agJjFMg8O9QrsOIbE5CX2hnqHgtc/dKCvRrXhfHVyw0FDG4N8I2Me9dnQKzu3AAPl4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718839;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tH5Mbt4GZLkCMCmFt9OqBFvToGM0fYjlLvUNXCmJRKw=;
	b=T9uHlcziaQt4Ft7iu59CQpCRhCvxH01sBGfypPk6mctQvIEGfSa/Sx3QkRRIWEWrYW/p
	 ROR4XhmCux0+NJXAK7Vpd5KS1hJmN7NXTwze80v20cjywFc8OIyvbGeetFnaD3XWwlhQy
	 qPfdFFhmPVIyRfRpsetkz1UlIM75u8hHZHmchH4UDB9PJkoazKMs6+eqVfPTThllXlQQj
	 BLY60HqjO67cn1v0pMzkNmFNC8rv+OTnwjkniC+QaZDuukMVlOMq9fUL+2MAr5imZf2JZ
	 PYhk5rSqobvHGuhbhQPFt4K3JKJ34hArTJ0RDIXMicdUbXgPdnoTxrgcz3nhXLnNM8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="A/7XOOBZ";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDAE7606A692
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDAE7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=A/7XOOBZ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 526881476;
	Tue,  8 Dec 2026 00:33:48 -0800 (PST)
Received: from [10.0.136.87] (M0PRX50XMG.cambridge.arm.com [10.0.136.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B01D83F7B4;
	Tue,  8 Dec 2026 00:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796718831; bh=N22pUHBjl/G2gXWlvNnTrvuT8SJZrgW/Z8LWsExIh/Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=A/7XOOBZzSjEkRrRbI0yfdyHIcd5/qKMyptrApO1+ZdDV8fV+8brRb8YHF3Fm4002
	 zn81ekXQOn4iee5/cNpVMmqKnlbT/U2BJwSKTBsrr4CT4L5FwHn6GExp3VTL+jyE4J
	 QIK3c7sTJtVmiwhyAn/SVySP/peUDKosUvR8lZgU=
Message-ID: <76cdf44c-48d3-4ec0-b018-edcb8e742f79@arm.com>
Date: Tue, 8 Dec 2026 08:33:48 +0000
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
Subject: Re: [PATCH v2] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
To: Zenghui Yu <zenghui.yu@linux.dev>, Marc Zyngier <maz@kernel.org>
Cc: Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, lpieralisi@kernel.org, tglx@kernel.org,
 radu@rendec.net, wangzhigang17@huawei.com
References: <20261207081554.404-1-yuzenghui@huawei.com>
 <86h5gpwgtm.wl-maz@kernel.org>
 <6b898874-1707-4a6e-849b-791cd83648c0@linux.dev>
Content-Language: en-GB
From: Sascha Bischoff <sascha.bischoff@arm.com>
In-Reply-To: <6b898874-1707-4a6e-849b-791cd83648c0@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zenghui,

On 07/12/2026 15:23, Zenghui Yu wrote:
> Hi Marc,
> 
> On 12/7/26 6:00 PM, Marc Zyngier wrote:
>> [+ Sascha]
>>
>> On Mon, 07 Dec 2026 08:15:54 +0000,
>> Zenghui Yu <yuzenghui@huawei.com> wrote:
>>>
>>> gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
>>> within the kmalloc() limit. It is broken in two ways:
>>>
>>> (a) It adds @istsz instead of subtracting it when computing the ID bits;
>>>
>>> (b) and it only updates its local lpi_id_bits, so the caller keeps using
>>>      the original, uncapped value when publishing the LPI ID space
>>>      (gicv5_init_lpis()).

Thank you for spotting these two issues.

>>>
>>> The branch is dead code, though.
>>>
>>> On 1-level-only HW, lpi_id_bits is at most max(LPI_ID_BITS_LINEAR,
>>> MIN_LPI_ID_BITS). We currently choose LPI_ID_BITS_LINEAR as 12; and
>>> MIN_LPI_ID_BITS is at most 14 as per the architecture. A table with 14 LPI
>>> ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
>>> with 4K pages and larger with 16K/64K pages.
>>>
>>> On 2-level-capable HW, a linear table is used only when the whole ID space
>>> fits in one L2 table. The table is then at most 64KB, which is far smaller
>>> than KMALLOC_MAX_SIZE.
>>>
>>> Rather than fixing the dead code, remove the cap and add a build-time
>>> assertion: the maximum possible linear table, derived from
>>> GICV5_IRS_LINEAR_MAX_ID_BITS and the largest ISTE, must fit in
>>> KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
>>> page/MAX_ORDER configuration that would make the table too large.
>>>
>>> Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
>>> ---
>>>
>>> * From v1 [1]:
>>>    - merge the two comment blocks, so 14 is explained where it is introduced
>>>      (Lorenzo)
>>>    - for 2-level-capable HW: make it explicit that the linear table can not
>>>      be bigger than 64KB
>>>
>>> [1] https://lore.kernel.org/20261204092042.1457-1-yuzenghui@huawei.com
>>>
>>>   drivers/irqchip/irq-gic-v5-irs.c   | 46 ++++++++++++++++--------------
>>>   include/linux/irqchip/arm-gic-v5.h |  2 ++
>>>   2 files changed, 27 insertions(+), 21 deletions(-)
>>>
>>> diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
>>> index ead76560ea08..4a58e8aada91 100644
>>> --- a/drivers/irqchip/irq-gic-v5-irs.c
>>> +++ b/drivers/irqchip/irq-gic-v5-irs.c
>>> @@ -7,7 +7,6 @@
>>>   
>>>   #include <linux/acpi.h>
>>>   #include <linux/kmemleak.h>
>>> -#include <linux/log2.h>
>>>   #include <linux/of.h>
>>>   #include <linux/of_address.h>
>>>   #include <linux/spinlock.h>
>>> @@ -16,11 +15,30 @@
>>>   #include <linux/irqchip/arm-gic-v5.h>
>>>   
>>>   /*
>>> - * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
>>> - * table. Systems supporting only a 1-level IST table aren't expected
>>> - * to require more than 2^12 LPIs. Tweak as required.
>>> + * Upper bound of LPI ID bits used by a linear IST.
>>> + *
>>> + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist()
>>> + * asks for at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID
>>> + * bits. LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such
>>> + * systems, which aren't expected to require more than 2^12 LPIs.
>>> + * MIN_LPI_ID_BITS is at most 14 as per the architecture, so currently
>>> + * the table is at most 256KB (with 16-byte ISTEs).
>>> + *
>>> + * LPI_ID_BITS_LINEAR may be raised above 14 as required; the assertion
>>> + * below makes sure the maximum possible table fits in one kmalloc()
>>> + * chunk.
>>
>> I am really ambivalent about this comment. What would be the criterion
>> to bump things up? I could see a point in this being driven by the
>> page size, but given that we don't make this a configurable item, I'd
>> drop the comment altogether.
> 
> I'll drop the "may be raised" paragraph. It was only meant to note that the
> assertion re-checks the bound if LPI_ID_BITS_LINEAR is ever changed, not to
> suggest a tuning rule.
> 
>>> + *
>>> + * On hardware with 2-level IST support, it uses a linear table only
>>> + * when the whole ID space fits in one L2 table. The table is then at
>>> + * most 64KB, which the assertion below already covers.
>>>    */
>>>   #define LPI_ID_BITS_LINEAR		12
>>> +#define GICV5_IRS_LINEAR_MAX_ID_BITS	\
>>> +	((LPI_ID_BITS_LINEAR) > 14 ? (LPI_ID_BITS_LINEAR) : 14)
>>
>> nit: isn't this MAX(LPI_ID_BITS_LINEAR, 14)?
> 
> Yes, I'll use MAX() in v3.
> 
>>> +
>>> +static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
>>> +		  GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
>>> +	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
>>
>> I think a separate macro turning a GICV5_IRS_IST_CFGR_ISTSZ into a
>> number of bits would be nice (every time I read this code I have to
>> work out the meaning of the "+ 2"...).
> 
> Seems that we can use the GICV5_ISTE_SIZE() and GICV5_LINEAR_IST_SIZE()
> helpers in vgic-v5-tables.c for this purpose.

I think it makes sense to pull those out of the vgic-v5 code and into 
the shared arm-gic-v5.h header, if you don't mind?

> 
>>
>> Other than this nitpicking, this look OK to me..

Same!

> 
> Thanks!
> 
> Zenghui

Thanks,
Sascha

