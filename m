Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507101;
	b=jfSjHFMWkE2yjguI9l6DmdH541bdmaC+0yxP8ULnurYuU4y1gP0g0NHV7u/kiEu8eQjt
	 DuwpoQL6wX6eIpND6hmhUdZd/KUrK8KijVKWFzYyufJk0qehTrRNeGnuPFf/8RtJjq6rJ
	 WLfwIYcSuR+9wcj3yRx05uX7NYHaWaMlounchNj2A6cdc83dSBL+G6ezqIwX3mePsgXCf
	 13kVpad0PRhXy3hcpVykrOGZCzsbhr10O9LZLqIwdXnV1L5LtFUffgPkwFqQDtRBis8wc
	 vfDkcI++iEcS2OSlZM6O3VIdnMtqWndKMtjdXV0A011RNIebfon5XUUFlqf94Fsawuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
	b=NEga+CGzHjLw0FjD1iPGjALWAoYojLufWZ0wNh+Ptly9Eh/gXZeO4AzX4apizXq03Um4
	 K9b9GUXc0uaEDnYcPdUTho5nRq4SnpDaWdfPZCBkwrupUjyCOS9gFutRxCQHWbl4GLv4e
	 nOU3P3JyIdaKi7gdNelVbKzxtekHvfr8OQC59+u6AgYcRc4hifkTBTROU+qPhWfXJtEJo
	 EggwQBgfYm7yUGDRpACarm59QPq0eCp5IW5iKSAS1sqNDPIIfQ60NJMOMUOwrHJg0SqDL
	 P86dBlCz+d2Vli/Ze1QsY3sbYmWHjikQlxtQV/7ysF/S+BS+gig8pw3xPHQV/nCz5cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHCSFj7p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC60606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHCSFj7p
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5499315e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:31:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507100; cv=none;
        d=google.com; s=arc-20260327;
        b=GS34vHQAqVDrpCdirsgtYClofiFZgJcr54uvfOhK64564ZUatxVnLM3NGXZjgVNSjn
         nFfPl+IiNCdfUBMuaTPN7WwPLZ3VbzyJ011IKTXsq3XjgfDgfBjmQY3MFPXkPaDyVYFN
         +hiN2l45rnZ3wymJkILkp6l1D+cPKCtwfMlNvQT7o+IF88Hv5+xZhfzyj5ptWBqW1jQ1
         LPoiz2hUzPFCRXbA7wlrawtIlWlqfIIrtRBT0RId6HCTH226IY6CUD5JCU91R2duQtME
         K/9nCBXPkPZ1VyJZlddPiNUWb3nO+ekyKuPKpJOmCH20Z8FX4YDsp9ylpxBWjWTYi8Za
         kCPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
        fh=JjQuf5w8QBBVLbJBCxPl9IG+ZH0NzR/+oeha6nmqcTQ=;
        b=Iz7494l6XPR0Lg/0DKOKx0z3KaqhyyvwIB/+sX7UGsFnWvzaYfgREEj4OHq4uNRuxv
         xfx1NYui+t8FyZQM7x2udo4iFp9M522WKYF9eEXtqdkTbeksxNS1pcfN/BfDmhJ98xyV
         UPpjS7E++83k4LVnWsksLtE5p7y1BrQm5Hb2YP3zBPXTz4+CmrsZkXgP/tDSOptvUOGh
         IAMKlF3jNXBJBEerrf3zD0+dleZFYNaQ7fNmSglxj35FYQphRlcaRJ2R4YA/PZn7fmvS
         hOaCphH5/cllNOfLg4/8GETjrTFUfRx0+meY2iBUB8ZXyYLZU04wzwRxDHI3D/MtWN9/
         mH5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507100; x=1798111900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
        b=eHCSFj7p6VGPQSdft6AAAVF2kLUiuY+7VX2zCTXVv+tptNUV3zlhRbM53OGbRMF+rp
         Jmljg4gSp7IXfRBRDxCkQHlqLY+lrLpQZhBAh9MQtFHkSISlgWEoHpAra54i/qKaYFqk
         Gl9RmRdnB25RyU23Wrp2SSRpoN5oAPmDApLiJVmISY2spwWkFSDXu7LKtXpfhb7Y0rG0
         PdnRnnjDFQf95MJTGtgxAqoNtUphcXIhXJHZhLQ81TiTauCmJqUKri1gE0+oB7QC6STM
         xf5bOpRTsDyiqSbdKBPA3/ycKJK7ZsfvWNqjSHBkOUI4q50xndePWmZFgnuJNCNdH1Gq
         A/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507100; x=1798111900;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
        b=KkETEqzg9p4XnGG4FWO5uq8Lti3Z8ksRPZSYs3vTKQL5ZqPdJDROBvNE+IKOPN7tg/
         UBxSU20yEuQA8/a3HUbQmvPlKllj7kq4bh4UetJiiaIH4Qt+23RDRAz+1uHP2bJovLbC
         npUj/xxlEtKb87yxKan6cGF5nGriK6tQnXiINGW4dthfjYn5s6dzt2cCzGhLYKyc36bn
         i0w9O5sxyueT/XlypK8lQVHr5Ua0MSN6qozSE4YMOj9r7oB0VjtJ7uaUpxndI9HNhvJa
         t2a5z3M+Ize4HpiGLFWU2dWMMoTDIm9B2fTvYYW9kQRhrMVvCb1PCEZEcsvAi8OFWay4
         Nd4w==
X-Forwarded-Encrypted: i=1; AL+hErFm+Zm7zNsDEdZRvoj/vTSma0pQQaQODYuJqj1YoRG3Q/HwcWu9GPxAmhUYcHhc8/BxnVR5vVFTLCQCXHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9Duj+pe151al0qdshfUtpcroEZTqDxOV/PQNBDb7CeaKJx93s
	lTMgnpCkx0HsWUuzDRqANMkmtAok+O7jbGAiUjhakzZZn3UMkFQ52aFFCna6m0qP9wjpgj4btSu
	oNjBgdzM1b5GDGvEGfrAmRcae05OrcLo=
X-Gm-Gg: AZFdTZd2X7BvCATp/vg78jY28XHy8OD6UvDkTE3ZVl3NSMKHDNCz8TEaywa1zKgYZ/D
	XI5Xonfy1xVB69ij+WBu6JTyiXv2EMg8vH5VM2GhLjgTcupnYdAGED8lae2Ou7D7nROWBZmgfm3
	QtNb4TssfFit5auXyZ0oDfoPfUSV4pWxX0fUTyK/XhW+LhnXa4rVj24sNfxQnsEtQZABUTTnHn/
	WP1K9z3xM/Q9288pQ6pkyXqtUE1AILHpBM/8oErnlXQzH3eezwX1Dzh0IUELVOkXswrk9noPelT
	0EU+pTInFqBhQAfgmH15C9SGIpegWhNVxw9/KmDGyRSXdZGmSUUf+I1uYaUFMQQKNoGMzgUd80/
	fFH3MkhEE3BffC1Dczi1uB5HmfOC5Z3z+t7phrkASAObfggfbkjvr3ddBZZhUSfpfWCYWz75AJQ
	iKGjhlVgqWu/K/4MUDs4oUjSOpMILi1d66JYG0
X-Received: by 2002:a05:600c:37c4:b0:4bd:9136:4190 with SMTP id
 5b1f17b1804b1-4bd9e11a7c1mr25048245e9.11.1797507099274; Thu, 17 Dec 2026
 03:31:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201205558.1318-1-shyckless@gmail.com> <20261204101403.6ab8973b@shazbot.org>
In-Reply-To: <20261204101403.6ab8973b@shazbot.org>
From: Wong Steve <shyckless@gmail.com>
Date: Thu, 17 Dec 2026 19:31:26 +0800
X-Gm-Features: Aa3M54o10knwFcut2c31YTS2EeLPJmrUlwWGcPenJXoGL9DFv2k2Z81zvd2eHao
Message-ID: <CA+X8SdjU4o6jTjO67t=4yLLs7YMCyh5vtkW0UtYtJ2GJ_mMFNQ@mail.gmail.com>
Subject: Re: [PATCH v2] vfio/spapr: Check the whole IOVA range in VFIO_IOMMU_MAP_DMA
To: maddy@linux.ibm.com, tpearson@raptorengineering.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Alex Williamson <alex@shazbot.org>, mpe@ellerman.id.au, 
	chleroy@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Madhavan, Timothy,

  Gentle ping on this one. Alex is fine with it. Madhavan, could you
  take a look at the change to iommu_tce_put_param_check() in
  arch/powerpc/include/asm/iommu.h, which now takes the number of
  pages? Timothy, could you review the vfio_iommu_spapr_tce.c part?

  Thanks,
  Suyuan

Alex Williamson <alex@shazbot.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=885=E6=97=
=A5=E5=91=A8=E5=85=AD 01:14=E5=86=99=E9=81=93=EF=BC=9A
>
>
> LGTM.
>
> PowerPC folks, please ack the macro change.
>
> Timothy, please review.  Thanks,
>
> Alex
>
> On Wed,  2 Dec 2026 04:55:58 +0800
> Suyuan Wang <shyckless@gmail.com> wrote:
>
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > VFIO_IOMMU_MAP_DMA checks the request with iommu_tce_put_param_check(),
> > which only checks one page against the DMA window:
> >
> >     #define iommu_tce_put_param_check(tbl, ioba, gpa)          \
> >             (iommu_tce_check_ioba((tbl)->it_page_shift,        \
> >                             (tbl)->it_offset, (tbl)->it_size,  \
> >                             (ioba), 1) ||                      \
> >
> > tce_iommu_ioctl() then maps the whole size:
> >
> >     ret =3D iommu_tce_put_param_check(tbl, param.iova, param.vaddr);
> >     ...
> >     ret =3D tce_iommu_build(container, tbl,
> >                     param.iova >> tbl->it_page_shift,
> >                     param.vaddr,
> >                     param.size >> tbl->it_page_shift,
> >                     direction);
> >
> > tce_iommu_build() and tce_iommu_build_v2() write one TCE per page,
> > entry + i for i up to the page count, and nothing below them checks the
> > index. On PowerNV, iommu_tce_xchg_no_kill() goes through pnv_tce_xchg()
> > to pnv_tce(), which for a single level table ends with
> >
> >     return tmp + idx;
> >
> > where tmp is it_base. So a mapping that starts inside the window and
> > runs past its end writes TCEs past the end of the table. Each of them
> > holds the host physical address of one of the caller's pages plus
> > permission bits. v2 also stores the caller's userspace addresses past
> > the end of it_userspace, through the same pnv_tce() lookup.
> >
> > To get there the caller needs an enabled SPAPR TCE container with a
> > group attached and valid memory behind the whole range (preregistered
> > for v2), which is what QEMU sets up for device passthrough.
> >
> > VFIO_IOMMU_UNMAP_DMA already checks the whole range, as
> > iommu_tce_clear_param_check() takes a page count. Give
> > iommu_tce_put_param_check() an npages argument too, and pass the number
> > of pages being mapped. tce_iommu_ioctl() is its only caller.
> >
> > This relies on commit 0b271f7d7f5e ("powerpc/iommu: Fix the overflow
> > validation in iommu_tce_check_ioba"), before which
> > iommu_tce_check_ioba() ignored npages, so stable trees need that commit
> > too.
> >
> > Found with a static analysis tool and checked by hand.
> >
> > Fixes: 5ffd229c0273 ("powerpc/vfio: Implement IOMMU driver for VFIO")
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > ---
> > Compile tested only (powerpc64le, powernv_defconfig, W=3D1), I don't
> > have a PowerNV machine to try passthrough.
> >
> > Changes in v2:
> > - Extend iommu_tce_put_param_check() with an npages argument instead
> >   of adding a second iommu_tce_check_ioba() call (Alex).
> > - Cc powerpc folks, the macro is in arch/powerpc/include/asm/iommu.h.
> >
> > v1: https://lore.kernel.org/all/20261113-vfio-spapr-v1-1-e3107da71f5c@g=
mail.com/
> > ---
> >  arch/powerpc/include/asm/iommu.h    | 4 ++--
> >  drivers/vfio/vfio_iommu_spapr_tce.c | 3 ++-
> >  2 files changed, 4 insertions(+), 3 deletions(-)
> >
> > diff --git a/arch/powerpc/include/asm/iommu.h b/arch/powerpc/include/as=
m/iommu.h
> > index eafdd63cd6c4..33583dfca9e8 100644
> > --- a/arch/powerpc/include/asm/iommu.h
> > +++ b/arch/powerpc/include/asm/iommu.h
> > @@ -306,10 +306,10 @@ extern int iommu_tce_check_gpa(unsigned long page=
_shift,
> >               (iommu_tce_check_ioba((tbl)->it_page_shift,       \
> >                               (tbl)->it_offset, (tbl)->it_size, \
> >                               (ioba), (npages)) || (tce_value))
> > -#define iommu_tce_put_param_check(tbl, ioba, gpa)                 \
> > +#define iommu_tce_put_param_check(tbl, ioba, gpa, npages)         \
> >               (iommu_tce_check_ioba((tbl)->it_page_shift,       \
> >                               (tbl)->it_offset, (tbl)->it_size, \
> > -                             (ioba), 1) ||                     \
> > +                             (ioba), (npages)) ||              \
> >               iommu_tce_check_gpa((tbl)->it_page_shift, (gpa)))
> >
> >  extern void iommu_flush_tce(struct iommu_table *tbl);
> > diff --git a/drivers/vfio/vfio_iommu_spapr_tce.c b/drivers/vfio/vfio_io=
mmu_spapr_tce.c
> > index 1c0eec228cc6..f92db3c2f02d 100644
> > --- a/drivers/vfio/vfio_iommu_spapr_tce.c
> > +++ b/drivers/vfio/vfio_iommu_spapr_tce.c
> > @@ -948,7 +948,8 @@ static long tce_iommu_ioctl(void *iommu_data,
> >                               return -EINVAL;
> >               }
> >
> > -             ret =3D iommu_tce_put_param_check(tbl, param.iova, param.=
vaddr);
> > +             ret =3D iommu_tce_put_param_check(tbl, param.iova, param.=
vaddr,
> > +                             param.size >> tbl->it_page_shift);
> >               if (ret)
> >                       return ret;
> >
>
