Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634064;
	b=0VCZvCjZcQFUgDdL4UqVaB8URpMDj18PkJAsmeHtQtaUh6YOrhwcH34kY6HdbYOBKaaw
	 dsUC09N4MEdeNIRcIUqZs8qzRkBXwREoVkRNe9/bUmrzLhyTSjuID98mpDGbLW+EaA5Sk
	 FNiVSVWvHLBc5LM56nCwgxqlpmpvdPFBKLqNqT+1Xgc4UeVHGc9wzEvpFFdsGypUmwvqh
	 28hdXSrB8u5LLKKigh8vwpzT/ssdDbcrj8cEEV3rT1XGhqvpwth4TFnq+MGaq9b/1IfSf
	 myHyQLU4DTH8kIOoshK/Ni3CLWvM29+LKKwm3cAd1TI92qhBttcOqdyYbnxF7M8rQHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634064;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Language:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=xbBw9wqu5s+uuRE4KJXCjxwSNU7uMavapG+w70Ab5Aw=;
	b=5AAjXTD4es7teh2i9fZieHtEw/dfLn/uWVaDNR1EPTIVhsm+W2FHLsZ0v0R9vf9chLr5
	 Mkv3HF2ioO9iYrHRfFmiIjDzuMMeCWq39hXASKvlndGU16RGQ6Ms9Y9xwXtuE68Sxyaj+
	 VA2HqvvADb1ioWwTQIsoFuGjKUgVqg7ZfvpUjm197afxw8w4tb3YLW6D9ss44+1ZP9Pwf
	 Yy6eMzds9R2o0wAekcSM/6O1FqIXaGwZSzlAtBdY6gMx3Qnveh9kyBYfOlAtlODmowooN
	 +Ab/iLVUiMpmVrB4qH/TyyJEiLHHvrtam49XCKH8wEJ2FUoAiB0vBhRdHy51wBvZ6Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="foTQNqm/";
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BACD606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BACD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=foTQNqm/
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=xbBw9wqu5s+uuRE4KJXCjxwSNU7uMavapG+w70Ab5Aw=;
	b=foTQNqm/C/7I8R4gSOUJxfPGlUyS0AYi/0B8YLnFf6UaJAlN/EYVsbZ5nfzA80ZLJPaDw8eh2
	iXNSPEwhsA5JmjcvOPYbKbsI/lemGRvvZKY8LyVeSIr+7XnErl3m5u1YSuFDi4SxkiEyBKO4uZ3
	QRXfBGd7QgGtvhMiEDhtlbA=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjbdC5PZwzKmSh;
	Mon,  7 Dec 2026 16:59:27 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id D85CB40563;
	Mon,  7 Dec 2026 17:00:55 +0800 (CST)
Received: from [10.174.178.219] (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 17:00:54 +0800
Subject: Re: [PATCH v2] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
To: <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <wangzhigang17@huawei.com>
References: <20261207081554.404-1-yuzenghui@huawei.com>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <fcfaf4eb-878c-8e01-07d0-3fa911adfbbf@huawei.com>
Date: Mon, 7 Dec 2026 17:00:49 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261207081554.404-1-yuzenghui@huawei.com>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemo200006.china.huawei.com (7.152.185.252)

On 2026/12/7 16:15, Zenghui Yu wrote:
> gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
> within the kmalloc() limit. It is broken in two ways:
> 
> (a) It adds @istsz instead of subtracting it when computing the ID bits;
> 
> (b) and it only updates its local lpi_id_bits, so the caller keeps using
>     the original, uncapped value when publishing the LPI ID space
>     (gicv5_init_lpis()).
> 
> The branch is dead code, though.
> 
> On 1-level-only HW, lpi_id_bits is at most max(LPI_ID_BITS_LINEAR,
> MIN_LPI_ID_BITS). We currently choose LPI_ID_BITS_LINEAR as 12; and
> MIN_LPI_ID_BITS is at most 14 as per the architecture. A table with 14 LPI
> ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
> with 4K pages and larger with 16K/64K pages.
> 
> On 2-level-capable HW, a linear table is used only when the whole ID space
> fits in one L2 table. The table is then at most 64KB, which is far smaller
> than KMALLOC_MAX_SIZE.
> 
> Rather than fixing the dead code, remove the cap and add a build-time
> assertion: the maximum possible linear table, derived from
> GICV5_IRS_LINEAR_MAX_ID_BITS and the largest ISTE, must fit in
> KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
> page/MAX_ORDER configuration that would make the table too large.
> 
> Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> ---
> 
> * From v1 [1]:
>   - merge the two comment blocks, so 14 is explained where it is introduced
>     (Lorenzo)
>   - for 2-level-capable HW: make it explicit that the linear table can not
>     be bigger than 64KB
> 
> [1] https://lore.kernel.org/20261204092042.1457-1-yuzenghui@huawei.com
> 
>  drivers/irqchip/irq-gic-v5-irs.c   | 46 ++++++++++++++++--------------
>  include/linux/irqchip/arm-gic-v5.h |  2 ++
>  2 files changed, 27 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
> index ead76560ea08..4a58e8aada91 100644
> --- a/drivers/irqchip/irq-gic-v5-irs.c
> +++ b/drivers/irqchip/irq-gic-v5-irs.c
> @@ -7,7 +7,6 @@
>  
>  #include <linux/acpi.h>
>  #include <linux/kmemleak.h>
> -#include <linux/log2.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/spinlock.h>

Oops... I just realized that it was based on the wrong tree (I've applied
Sascha's fixes series [1] locally). I'm sorry for that.

Should I wait for more review? Or resend it from the correct base now?

[1] https://lore.kernel.org/20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com
