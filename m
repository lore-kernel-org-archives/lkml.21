Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574466;
	b=XhA8/dCSm/wCBK87M+pr1t+740f0XUVHvcGxYDYp9rn11+t9ppxPHdxMuEoyXSYSYLxC
	 T9ViIGiidpF4QkULqY4eNiVnUEtpfVa6vMrRa+fvTaV1K8jFu8Bfpz9FpOqvvmJZzHSza
	 E5rBaKQ2om3sya5EqrAX7PBkk7K4hS7PNyPOPAcKh33wBxbuD99g/t7mXy6Y+s2hW+wl0
	 aTfPWhVed+JZmHOvySZoY0/vZxTg2px+if+Mic+8M+Xn0+1UG+RBZSx2knlHQHhQ0hRKt
	 z6xcO1CiEJP1YFF0l/+ku0QuGmtdqIlFPRp4cf50F9eKydIYFSUZjiydcCTulWByYiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574466;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1zGmC640Vz5P3WctYtJfjjGsTMonb7UH4orFbC1pC2w=;
	b=g0RYSP4xr9409Vs+ZJOjTAK/mMttcb+JCH85oGcvmMqstWPnpqCaVUjjLXNdCPIMxGtT
	 dEpOhu63Vnsmu1QF3BULLqHi7FS6ixsMgYy2ADvkr18+3C3RGdMngMAl8N6wAprvojTZd
	 QBd+Nkjdxuc1B+KfCUJqDIvRPcxPr/0ouqP2B0FjU3YcNp8BqulmPnPSKZRnjEBMr3aqw
	 hnskbvlt9Qrc11LEMQzfKGdEjpJpNbNpSvFhHlIfAbaHNxvMzB4/Ec9nUtHrvVv+CQMaA
	 vzeI9kkK3BxxGbC2UZtY+y0EJNGnPoK+KUsbM6EQ11iMfLWFA/JWNXqtY/0rgri/MnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O2QzaUvW;
	arc=none smtp.remote-ip=95.215.58.125
Received: from mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161C4606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O2QzaUvW
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1F8b0TAbm+sfBqqVXw/rsQ7Jfha0ywK26OgQFBVwuSM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796574462; v=1; x=1797179262;
 b=O2QzaUvWH7QVYpGu0oEvvb81/eh+7Zl5J4tj7rkSPAguk4Mo8+T460uNybSFxe6nCcYnDO2A
 Wi13UFhaLfCE/y/1s1MaDTDCly5J468RQRQ15mhVmuo1xmiZwFNVExGcgCNDGtGI9nAxYADUz6O
 xiFZpz+lomaIwWzzSQzjQrtc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e6cf4293331b23f3;
	Sun, 06 Dec 2026 16:27:42 +0000
X-Mizu-Trace-ID: e6cf4293331b23f3
X-Migadu-Flow: FLOW_OUT
Message-ID: <15ccbbd3-88d4-48fb-8f07-2285a437264e@linux.dev>
Date: Mon, 7 Dec 2026 00:27:33 +0800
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
Subject: Re: [PATCH] irqchip/gic-v5: Replace the dead linear IST ID cap with a
 build-time check
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, maz@kernel.org, tglx@kernel.org,
 radu@rendec.net, wangzhigang17@huawei.com
References: <20261204092042.1457-1-yuzenghui@huawei.com>
 <axKntDfq9JDCtyFg@red-moon>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <axKntDfq9JDCtyFg@red-moon>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 7:44 PM, Lorenzo Pieralisi wrote:
> On Fri, Dec 04, 2026 at 05:20:42PM +0800, Zenghui Yu wrote:
> > gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
> > within the kmalloc() limit. It is broken in two ways:
> >
> > (a) It adds @istsz instead of subtracting it when computing the ID bits;
> >
> > (b) and it only updates its local lpi_id_bits, so the caller keeps using
> >     the original, uncapped value when publishing the LPI ID space
> >     (gicv5_init_lpis()).
> 
> Bah. See below. Thank you for spotting it and fixing it.
> 
> > The branch is dead code, though. With the current LPI_ID_BITS_LINEAR (12),
> 
> Yep, that's a symptom of how useless the current check is, (a) and (b) are
> the obvious consequences.
> 
> > a linear IST is used with at most 14 LPI ID bits. On 1-level-only HW,
> > lpi_id_bits is at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS), and
> > MIN_LPI_ID_BITS is at most 14 as per the specification. On 2-level-capable
> > HW, a linear table is used only when lpi_id_bits fits in
> > ((10-ISTSZ) + (2*L2SZ)), which is at most 14 as well. A table with 14 LPI
> > ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
> > with 4K pages and larger with 16K/64K pages.
> >
> > Rather than fixing the dead code, remove the cap and add a build-time
> > assertion: the maximum possible linear table, derived from
> > GICV5_IRS_LINEAR_MAX_ID_BITS and the largest ISTE, must fit in
> > KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
> > page/MAX_ORDER configuration that would make the table too large.
> >
> > Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> > ---
> >  drivers/irqchip/irq-gic-v5-irs.c   | 46 +++++++++++++++++-------------
> >  include/linux/irqchip/arm-gic-v5.h |  2 ++
> >  2 files changed, 28 insertions(+), 20 deletions(-)
> >
> > diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
> > index 9d60f474aa4f..79176a9a7c2f 100644
> > --- a/drivers/irqchip/irq-gic-v5-irs.c
> > +++ b/drivers/irqchip/irq-gic-v5-irs.c
> > @@ -7,7 +7,6 @@
> >  
> >  #include <linux/acpi.h>
> >  #include <linux/kmemleak.h>
> > -#include <linux/log2.h>
> >  #include <linux/of.h>
> >  #include <linux/of_address.h>
> >  
> > @@ -16,11 +15,32 @@
> >  
> >  /*
> >   * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> > - * table. Systems supporting only a 1-level IST table aren't expected
> > - * to require more than 2^12 LPIs. Tweak as required.
> > + * table. Such systems aren't expected to require more than 2^12 LPIs.
> > + * Tweak as required; raising it above 14 also raises the size bound
> > + * checked below.
> 
> Nit: 14 seems to come out of thin air. Maybe we can move the two defines
> below together with the single comment (very clear) that you wrote below
> explaining the reasoning as a whole.

Agreed. I will send a v2 using:

/*
 * Upper bound of LPI ID bits used by a linear IST.
 *
 * On hardware that only supports a 1-level IST, gicv5_irs_init_ist()
 * asks for at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID
 * bits. MIN_LPI_ID_BITS is at most 14 as per the architecture, so
 * currently the table is at most 256KB (with 16-byte ISTEs).
 *
 * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such
 * systems, which aren't expected to require more than 2^12 LPIs. It may
 * be raised above 14 as required; the assertion below makes sure the
 * maximum possible table fits in one kmalloc() chunk.
 *
 * On hardware with 2-level IST support, it uses a linear table only
 * when the whole ID space fits in one L2 table. The table is then at
 * most 64KB, which the assertion below already covers.
 */
#define LPI_ID_BITS_LINEAR              12
#define GICV5_IRS_LINEAR_MAX_ID_BITS    \
        ((LPI_ID_BITS_LINEAR) > 14 ? (LPI_ID_BITS_LINEAR) : 14)

static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
                  GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
              "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");

Please let me what do you think.

> >   */
> >  #define LPI_ID_BITS_LINEAR		12
> >  
> > +/*
> > + * Upper bound of LPI ID bits used by a linear IST.
> > + *
> > + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist()
> > + * asks for at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID
> > + * bits; MIN_LPI_ID_BITS is at most 14 as per the architecture. On
> > + * hardware with 2-level IST support, it uses a linear table only when
> > + * ((10-ISTSZ) + (2*L2SZ)) covers the ID space, which is at most 14 as
> > + * well.
> > + *
> > + * LPI_ID_BITS_LINEAR may ask for more than 14; the assertion makes sure
> > + * the maximum possible table fits in one kmalloc() chunk.
> > + */
> > +#define GICV5_IRS_LINEAR_MAX_ID_BITS	\
> > +	((LPI_ID_BITS_LINEAR) > 14 ? (LPI_ID_BITS_LINEAR) : 14)
> > +
> > +static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
> > +		  GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
> > +	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
> 
> Nit: if I really had to be picky this caters for the worst case where
> MIN_LPI_ID_BITS is at its max level and so is ISTSZ, which I don't necessarily
> expect but this patch makes sense to me, certainly more than current code.

I had the same concern but I can only use the strictest form as a
build-time check. :-)

Thanks for your review!

Zenghui
