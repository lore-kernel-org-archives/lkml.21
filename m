Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656999;
	b=fZLrXmOmS2Z0EUaiI1tpk5bgRjt4rCvcf9gItHO/TgmuN8WSboPmSeAXAZ23ztPXvnLS
	 3CWQB8x5fyOInTrRVNccHeiqPTtnMPrmIjIZRbjon2cy1DuLM6U0i/5n/WiPjmhb0sia0
	 bwTC6bz2UOdlmWiu4TvixJcKq5HVdijcAElTZknDQRVmSBgwwqdn25/3W7St04I2IidI0
	 6NszmlqwGVEbsCsDmbIMxVMCbZ0Q7zoDbIw9hlMtNT7UzepJssKFkzyJp3zuSefRyBo9V
	 D+D9BvFTS9l3zRc2ax5lSda796WTFiLLR0DWLzrgvRNpVoUBF5HqQgdbYUAszhS2Rzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656999;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kwC3Uf+EqRCyq1wSlnRpvdC8R9AGzz1mufAWBBySVA4=;
	b=KV6cvunhVxJWev/bZaTesu8gDPcK3QgRi2E1mrsUwpUuFHc/e1fS3DAZcNOfy8+RLueH
	 NfLp2lMtGSS0CV9BGspnwsqk1KTL4mCjUX3+RqLk0OcmWF6klZ9G1fffcILdvgaB3TNxn
	 bVKoywEM0cOtrk/qbmWpey9zwxTcqjDMUBKWSRl3/O4vCdF1LY8dIXWV/t+JLBV4mbMMv
	 C+0nZdx2nZuowixrD4tWN5zJQuXJ5/FSC2YdYksqKk64qtg31Ld3q/ZReFFt0eNe6aJgX
	 Sj129erTy5kNWq7rlIyPx/341jj20wKY8Lx+68Ppn1qR+XQ4ya+FcL+4w14xnlTlpOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qaMDjKXM;
	arc=none smtp.remote-ip=91.218.175.101
Received: from mta0.migadu.com (out-101.mta0.migadu.com [91.218.175.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8628C606A697
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8628C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qaMDjKXM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=55zXee4VRj0izOACxFxu7IXxI17Brlb3DPJ8Qfrfj9Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796656995; v=1; x=1797261795;
 b=qaMDjKXMq6GdYHumchUd+oj/JfEQ/irxlJJ5G2LE53yPPjFNjkHRE+0/+bCHjZ9EhoyPOJKN
 QK17mUI43m3f3aEBUwhKNRvcNOBTDREh0XLa1KhO6Q/+cPUPcHdv2MpUK7SyEUMSn0gvyXpNNUL
 TSCcWiYlgES6uTaDdB2eJbDk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 67d7179080d0dfee;
	Mon, 07 Dec 2026 15:23:15 +0000
X-Mizu-Trace-ID: 67d7179080d0dfee
X-Migadu-Flow: FLOW_OUT
Message-ID: <6b898874-1707-4a6e-849b-791cd83648c0@linux.dev>
Date: Mon, 7 Dec 2026 23:23:09 +0800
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
To: Marc Zyngier <maz@kernel.org>
Cc: Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, lpieralisi@kernel.org, tglx@kernel.org,
 radu@rendec.net, wangzhigang17@huawei.com,
 Sascha Bischoff <Sascha.Bischoff@arm.com>
References: <20261207081554.404-1-yuzenghui@huawei.com>
 <86h5gpwgtm.wl-maz@kernel.org>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <86h5gpwgtm.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Marc,

On 12/7/26 6:00 PM, Marc Zyngier wrote:
> [+ Sascha]
> 
> On Mon, 07 Dec 2026 08:15:54 +0000,
> Zenghui Yu <yuzenghui@huawei.com> wrote:
> >
> > gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
> > within the kmalloc() limit. It is broken in two ways:
> >
> > (a) It adds @istsz instead of subtracting it when computing the ID bits;
> >
> > (b) and it only updates its local lpi_id_bits, so the caller keeps using
> >     the original, uncapped value when publishing the LPI ID space
> >     (gicv5_init_lpis()).
> >
> > The branch is dead code, though.
> >
> > On 1-level-only HW, lpi_id_bits is at most max(LPI_ID_BITS_LINEAR,
> > MIN_LPI_ID_BITS). We currently choose LPI_ID_BITS_LINEAR as 12; and
> > MIN_LPI_ID_BITS is at most 14 as per the architecture. A table with 14 LPI
> > ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
> > with 4K pages and larger with 16K/64K pages.
> >
> > On 2-level-capable HW, a linear table is used only when the whole ID space
> > fits in one L2 table. The table is then at most 64KB, which is far smaller
> > than KMALLOC_MAX_SIZE.
> >
> > Rather than fixing the dead code, remove the cap and add a build-time
> > assertion: the maximum possible linear table, derived from
> > GICV5_IRS_LINEAR_MAX_ID_BITS and the largest ISTE, must fit in
> > KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
> > page/MAX_ORDER configuration that would make the table too large.
> >
> > Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> > ---
> >
> > * From v1 [1]:
> >   - merge the two comment blocks, so 14 is explained where it is introduced
> >     (Lorenzo)
> >   - for 2-level-capable HW: make it explicit that the linear table can not
> >     be bigger than 64KB
> >
> > [1] https://lore.kernel.org/20261204092042.1457-1-yuzenghui@huawei.com
> >
> >  drivers/irqchip/irq-gic-v5-irs.c   | 46 ++++++++++++++++--------------
> >  include/linux/irqchip/arm-gic-v5.h |  2 ++
> >  2 files changed, 27 insertions(+), 21 deletions(-)
> >
> > diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
> > index ead76560ea08..4a58e8aada91 100644
> > --- a/drivers/irqchip/irq-gic-v5-irs.c
> > +++ b/drivers/irqchip/irq-gic-v5-irs.c
> > @@ -7,7 +7,6 @@
> >  
> >  #include <linux/acpi.h>
> >  #include <linux/kmemleak.h>
> > -#include <linux/log2.h>
> >  #include <linux/of.h>
> >  #include <linux/of_address.h>
> >  #include <linux/spinlock.h>
> > @@ -16,11 +15,30 @@
> >  #include <linux/irqchip/arm-gic-v5.h>
> >  
> >  /*
> > - * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> > - * table. Systems supporting only a 1-level IST table aren't expected
> > - * to require more than 2^12 LPIs. Tweak as required.
> > + * Upper bound of LPI ID bits used by a linear IST.
> > + *
> > + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist()
> > + * asks for at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID
> > + * bits. LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such
> > + * systems, which aren't expected to require more than 2^12 LPIs.
> > + * MIN_LPI_ID_BITS is at most 14 as per the architecture, so currently
> > + * the table is at most 256KB (with 16-byte ISTEs).
> > + *
> > + * LPI_ID_BITS_LINEAR may be raised above 14 as required; the assertion
> > + * below makes sure the maximum possible table fits in one kmalloc()
> > + * chunk.
> 
> I am really ambivalent about this comment. What would be the criterion
> to bump things up? I could see a point in this being driven by the
> page size, but given that we don't make this a configurable item, I'd
> drop the comment altogether.

I'll drop the "may be raised" paragraph. It was only meant to note that the
assertion re-checks the bound if LPI_ID_BITS_LINEAR is ever changed, not to
suggest a tuning rule.

> > + *
> > + * On hardware with 2-level IST support, it uses a linear table only
> > + * when the whole ID space fits in one L2 table. The table is then at
> > + * most 64KB, which the assertion below already covers.
> >   */
> >  #define LPI_ID_BITS_LINEAR		12
> > +#define GICV5_IRS_LINEAR_MAX_ID_BITS	\
> > +	((LPI_ID_BITS_LINEAR) > 14 ? (LPI_ID_BITS_LINEAR) : 14)
> 
> nit: isn't this MAX(LPI_ID_BITS_LINEAR, 14)?

Yes, I'll use MAX() in v3.

> > +
> > +static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
> > +		  GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
> > +	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
> 
> I think a separate macro turning a GICV5_IRS_IST_CFGR_ISTSZ into a
> number of bits would be nice (every time I read this code I have to
> work out the meaning of the "+ 2"...).

Seems that we can use the GICV5_ISTE_SIZE() and GICV5_LINEAR_IST_SIZE()
helpers in vgic-v5-tables.c for this purpose.

> 
> Other than this nitpicking, this look OK to me..

Thanks!

Zenghui
