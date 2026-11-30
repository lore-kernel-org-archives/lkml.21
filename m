Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062246;
	b=Tf0Iz884snTBpaWGJGorSWaR5YmNYClH2/kT0a4Cy7q4UTh98ujQxJlZxTQ6GPgrpgRR
	 Sr+c7zq3Pc7QqHea5/bJvxyGa/8HX9kG1tUoe4E6kVxIGSxbEYQJGZecQVT2io/d/a0+4
	 jTeD/nK6vtQqZJOsN7Ue0hIywflXXfEekRNSILGbU2HDi2+1tmZuIbjXJsg0ZQk24gCIV
	 SpfjTp2Bk0ge/9FodeSYSxAbVeKJFAfXRcwILxdCOOSsAuGLimkaEnncjZu4CJuko2UAE
	 QwB4rakztfQ9L0sz8SY0Vi+MclYHKA95Kkuz+54oQcbJC/w4qGw37zrZto9tuV1Npyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
	b=cRpMWJbqaz7O3CO4nBT1oY9aCjPMCHG8+/Pjy3zkxiGGZ0RDF/liEjMDA3Z5pS3nabyj
	 z0ayFE2xPbeWB2Hf+x+CL2PAoeBQFAqnfXQLL5fC/Et35cvpOCn8/TArdwGisvRQlSnP3
	 6zzWDWBuvJcjArQOnYDRdG+WkbhIPmL+T5Iv0ShuH7PG6B3mBrQKfjf/npBf4RWbNxp55
	 xGhe9CJER8CH0b4XrU7W2xLCja7BSTTssOYhRDzbUpurMlYX/E2oq9wvnmxA7cX19juPD
	 1lDuK7hpZs059KSHhgjDIb0hMEr5/SHYdK5cZlnAoy5agwwKON8oGVHgcm9hdQtnNYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki0figd8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96621606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96621606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki0figd8
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2c8141dc6so5661806137.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:10:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062244; cv=none;
        d=google.com; s=arc-20260327;
        b=U6qetqjEbJANPYVJSI5sO5svJz20tTbzDHABSvmC2wCuOUygMNgGhWm9kewjanFDEK
         h6ebQ7c6G5ps+osfHYEzqzqdz2mt/csF1OJxxXbH2AsDQ46DozTPamPig/Av23qRV4Hi
         1X9rLf+narmG9t/VEI69E/gMsT588GLlpKzXcefjYGdyjqSUYr1xtsSk5KLB7CxENKQY
         O+NJYoWNCYwkrCzjbuI6rIqa4Tq3wu7QapuOJgiWECxnBmDzkESIF0KkjROQdZV1Uds6
         AyZC/i4fMg3sSd+4xOWg2dYEoIZVQ7VYCbCDLbooFmG4Ly/3264pV9/WRrmVfa7WoBsz
         /9Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
        fh=Cq/uKhi0tAwmHNZ8S/wBCBacvGQq9dIXz3NlJ7EXebY=;
        b=Z6g491gxc2YWqBn8nmq7fCuhODIwA353kdDZkuyBQBRXTFkeBwZ/vfrmz2e6ol1cuu
         uD67/IwKwCwK/5uGO+IGYAWs0ETzOLVSukYWcz52Irgr+ErHy8BGmF228yBBE+ycZabV
         mEj1HVOdqyuj6TPF3u0PGPiWNkNYL8wqTtoyCWfZ+gf7dMWNhACJdkavMwJaEMemGgr/
         M1tiMu3acjA/tlHRYcfD2vkG8dYCr7iTpriQcICRco/tyIVMEcPbXwZugmMfJKxTUuXn
         pTVSoqCbAiNxR4ft+J6f/+79iDPD3NHlMsEtoMcNeB/l0zC/pL8cs61/2vgP/kUkTKJM
         grUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062244; x=1796667044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
        b=Ki0figd8wyKVX7A4VV8lpSPVDARzEKGxvqvVNXaq3TNUjEIUUn1nc/ezq8D4vEd4gh
         kM36rNYnjNzMFG3jhOB9LVeb94ak6ialEgWCDYPOLSESuQT06pTiujIMpA7DGuw0/a0Z
         t6MN/f7PkLUdb2654yZAOE6wynFVz8UdS3t1GW+Bo+Bt2oHcIX6V6U0bWSTnmLu2tAK1
         fD2ZIyvyenzMoy0wlfkuwBKnHxvntgoAT3+a4agvSTMm9iVVuKBlHGxZkkH28/7urlnA
         2cQp7ZBD6MtKXq/6AvljSTR7wJu6WVNsDH9Jbdpi7snU8AQdairi5jR7D6oWGvT2czBG
         2+gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062244; x=1796667044;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
        b=Wi4rXBlNwryFQlB0ZRb8Ji9M5ju5Wj8ZDPajE1IaJxU4e2JGVo4X/oBNSmVCRjbefN
         pZINaEVmW9alv5MBxRhgwOv25HPFESOO/IjgKas0dqbZHTzbo8nI21W6Xy8iP9ylLUky
         k33rqz7vM1iGw+mEWNuzEBRPl9lwwv3qx/PfbhF47OFAJ3ad2BTIJNEkaHeCRGMtjFsu
         LYdmdS0VjtPusRopjq2S6rI4kil4sDHGXAHTypM4pO7+0+/CeVuM1jHbd1/TcuRLSq7D
         amVA5V3XU3JDG0EbGv8XvzASRSpJAlxoskEFi9i370EAyRNKbwEOBONwQxlEdbdjWlUa
         JlAw==
X-Forwarded-Encrypted: i=1; AL+hErGSB1QJkDnxRx25WmYgjN8s4Z3WIdl1pf0q2wlvVhK35Z7ag+hJh+9/OOkFS3ZeI01H/EwrduAxsVobp9I=@vger.kernel.org
X-Gm-Message-State: APuU4Z99UzU7dJ8kqjJx9VbEmw5fmoVVtmLf3s/Ex/pDuj+VfnXbvl6O
	Bu3dW60SaqYe07aSOY4nFZRGoJJQZ24auavcD65hhoYJHI4O23ikrCoAq7rAq2bimVI8Tab/xYH
	DkpVBKAsC4L21iCD5Hj1uTPLzy8ij4VlvCBewcVA=
X-Gm-Gg: AZFdTZckKM3aTX2n1PYTfwNY76aKpTsG69RkrehRsZbCK9yzYT+mstaR4Xgzf6KcBFG
	Vw5MUuKcppOeQmng6ahc8S1aesYY6J1FWCmIjwCe71a4Y7NyUMIYMfCOb63MTrtLVSvJumUuB9O
	QBiErqDtTRohLHZu8D408nU4uSjLzOoauVQ+xk4m9+2B+Ji0cajW6dN5GaOfs5nCYIHvZBjPP18
	wyQ2Kz826/rhD5+OaSKje69k/YXSx85coSgPhfxoLDENerBWEg3lUZusis/Ktqfu5xBypLyiDi8
	WP/Ds2PWbbQx1dHJ6hL2vkZX+0rfRNmZN+2EwQ+tRDfvB4HjUPySjkC1KzGKclfN4kcoig/QRAM
	FKOwF9Q18hdvrazKQ/43J9/efD1f6ygeeIWNiE/k7g8b8SdnQIpVl6LYFMfchuKufhZ8xcQGdB4
	lj6HVLnNNlEoNQsfSzPj7f9Gx6gG9XsjjWvUxYNeiAEeWuDK7efzerthY1xKw5ud+fdrknUke/+
	2UsQrm5VdOOVCRLo+OjhpD7SEeaIio=
X-Received: by 2002:a05:6102:548a:b0:7d0:5688:f4fd with SMTP id
 ada2fe7eead31-7d739440c46mr20910688137.17.1796062244117; Mon, 30 Nov 2026
 10:10:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121-submit-dw-dma-synchronize-v1-v12-0-f51eb635209d@gmail.com>
 <20261121-submit-dw-dma-synchronize-v1-v12-4-f51eb635209d@gmail.com> <awdI59DI_mdEk_Ec@lizhi-Precision-Tower-5810>
In-Reply-To: <awdI59DI_mdEk_Ec@lizhi-Precision-Tower-5810>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 30 Nov 2026 11:10:33 -0700
X-Gm-Features: Aa3M54p8ko_41AEEPauRtyGxW6oasa0p0O6rDDDqP7nFylRUE56GGFqP2SKHkSE
Message-ID: <CADvTj4p9+skDFc8qWWBW1LV5N6NyjPKJ4gE5eYQUTrHb3A2wFw@mail.gmail.com>
Subject: Re: [PATCH v12 4/7] dmaengine: dw: use virt-dma for descriptor and
 callback ownership
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Dan Williams <djbw@kernel.org>, 
	Serge Semin <fancer.lancer@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	dmaengine@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	Lars-Peter Clausen <lars@metafoo.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 1:45=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:
>
> On Sat, Nov 21, 2026 at 02:03:19PM -0700, James Hilliard wrote:
> > The status getter can invoke a client's completion callback while polli=
ng
> > the hardware. An 8250 RX timeout calls it with the port lock held, and =
the
> > callback takes that same lock. Termination also lacks a synchronization
> > hook to wait for callbacks already detached from the channel's queues.
> >
> > Serge Semin proposed leaving transfer completion to the controller
> > tasklet [1]. Clients such as catpt poll with the controller interrupt
> > masked, so the status getter still needs to process RAW.XFER and
> > advance software-LLP blocks.
> >
> > Use virt-dma for transaction queues, cookie completion and callback
> > delivery. Keep the active transaction and hardware state under vc.lock.
> > Run client callbacks only from the per-channel virt-dma tasklet.
> >
> > An 8250 RX timeout consumes the transfer length minus the reported
> > residue. On a bus error, source reads do not establish how many bytes
> > reached the destination. Credit only whole blocks whose completion the
> > driver observed while advancing a software-linked transfer. For a
> > hardware-linked transfer, treat the whole buffer as unconfirmed.
> >
> > Report the abort and the same residue to result callbacks and status
> > pollers, even after another transfer completes. Reserve the error recor=
d
> > during preparation, when clients can still handle allocation failure.
> > Use the normal virt-dma submission path; neither submission nor fault
> > reporting needs to allocate. Keep only failed cookies after descriptor
> > release, until the cookie is reused or the channel is released.
> >
> > Submit only the first block of each transaction to virt-dma. Its child
> > LLIs remain on the driver's hardware-chain list and are freed together
> > after the callback returns. Keep the controller tasklet for hardware
> > event processing and error recovery.
> >
> > Complete cookies under vc.lock before handing descriptors to the callba=
ck
> > tasklet. Complete terminated cookies in submission order without invoki=
ng
> > their callbacks, so a concurrent termination cannot advance the complet=
ed
> > cookie past an older completion that later moves it backwards. Newly
> > submitted transactions become eligible to start when issue_pending()
> > moves them to the issued queue.
> >
> > Implement device_synchronize with vchan_synchronize(), which drains onl=
y
> > the selected channel's callbacks. DMAengine calls it before releasing
> > channel resources. Exclude the controller tasklet while clearing channe=
l
> > configuration and powering down, and let a pending run return without
> > register access after the last channel has been released.
> >
> > Fixes: 3bfb1d20b547 ("dmaengine: Driver for the Synopsys DesignWare DMA=
 controller")
> > Fixes: 69cea5a00d31 ("dmaengine/dw_dmac: Replace spin_lock* with irqsav=
e variants and enable submission from callback")
> > Fixes: b36f09c3c441 ("dmaengine: Add transfer termination synchronizati=
on support")
> > Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> > Link: https://lore.kernel.org/r/20240911184710.4207-2-fancer.lancer@gma=
il.com [1]
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  drivers/dma/dw/Kconfig |   1 +
> >  drivers/dma/dw/core.c  | 502 +++++++++++++++++++++++++----------------=
--------
> >  drivers/dma/dw/regs.h  |  26 ++-
> >  3 files changed, 273 insertions(+), 256 deletions(-)
> >
> > diff --git a/drivers/dma/dw/Kconfig b/drivers/dma/dw/Kconfig
> > index a9828ddd6d06..444702c4a059 100644
> > --- a/drivers/dma/dw/Kconfig
> > +++ b/drivers/dma/dw/Kconfig
> > @@ -7,6 +7,7 @@
> >  config DW_DMAC_CORE
> >       tristate
> >       select DMA_ENGINE
> > +     select DMA_VIRTUAL_CHANNELS
> >
> >  config DW_DMAC
> >       tristate "Synopsys DesignWare AHB DMA platform driver"
> > diff --git a/drivers/dma/dw/core.c b/drivers/dma/dw/core.c
> > index 3df696e41ff2..d00d0d53f6ba 100644
> > --- a/drivers/dma/dw/core.c
> > +++ b/drivers/dma/dw/core.c
> > @@ -8,6 +8,7 @@
> >   */
> >
> >  #include <linux/bitops.h>
> > +#include <linux/cleanup.h>
> >  #include <linux/delay.h>
> >  #include <linux/dmaengine.h>
> >  #include <linux/dma-mapping.h>
> > @@ -41,35 +42,6 @@
> >
> >  /*--------------------------------------------------------------------=
--*/
> >
> > -static struct dw_desc *dwc_first_active(struct dw_dma_chan *dwc)
> > -{
> > -     return to_dw_desc(dwc->active_list.next);
> > -}
> > -
> > -static dma_cookie_t dwc_tx_submit(struct dma_async_tx_descriptor *tx)
> > -{
> > -     struct dw_desc          *desc =3D txd_to_dw_desc(tx);
> > -     struct dw_dma_chan      *dwc =3D to_dw_dma_chan(tx->chan);
> > -     dma_cookie_t            cookie;
> > -     unsigned long           flags;
> > -
> > -     spin_lock_irqsave(&dwc->vc.lock, flags);
> > -     cookie =3D dma_cookie_assign(tx);
> > -
> > -     /*
> > -      * REVISIT: We should attempt to chain as many descriptors as
> > -      * possible, perhaps even appending to those already submitted
> > -      * for DMA. But this is hard to do in a race-free manner.
> > -      */
> > -
> > -     list_add_tail(&desc->desc_node, &dwc->queue);
> > -     spin_unlock_irqrestore(&dwc->vc.lock, flags);
> > -     dev_vdbg(dmaengine_chan_dev(tx->chan), "%s: queued %u\n",
> > -              __func__, desc->txd.cookie);
> > -
> > -     return cookie;
> > -}
> > -
> >  static struct dw_desc *dwc_desc_get(struct dw_dma_chan *dwc)
> >  {
> >       struct dw_dma *dw =3D to_dw_dma(dwc->vc.chan.device);
> > @@ -80,12 +52,8 @@ static struct dw_desc *dwc_desc_get(struct dw_dma_ch=
an *dwc)
> >       if (!desc)
> >               return NULL;
> >
> > -     dwc->descs_allocated++;
> >       INIT_LIST_HEAD(&desc->tx_list);
> > -     dma_async_tx_descriptor_init(&desc->txd, &dwc->vc.chan);
> > -     desc->txd.tx_submit =3D dwc_tx_submit;
> > -     desc->txd.flags =3D DMA_CTRL_ACK;
> > -     desc->txd.phys =3D phys;
> > +     desc->vd.tx.phys =3D phys;
> >       return desc;
> >  }
> >
> > @@ -97,14 +65,86 @@ static void dwc_desc_put(struct dw_dma_chan *dwc, s=
truct dw_desc *desc)
> >       if (unlikely(!desc))
> >               return;
> >
> > -     list_for_each_entry_safe(child, _next, &desc->tx_list, desc_node)=
 {
> > -             list_del(&child->desc_node);
> > -             dma_pool_free(dw->desc_pool, child, child->txd.phys);
> > -             dwc->descs_allocated--;
> > +     list_for_each_entry_safe(child, _next, &desc->tx_list, vd.node) {
> > +             list_del(&child->vd.node);
> > +             dma_pool_free(dw->desc_pool, child, child->vd.tx.phys);
> >       }
> >
> > -     dma_pool_free(dw->desc_pool, desc, desc->txd.phys);
> > -     dwc->descs_allocated--;
> > +     kfree(desc->error);
> > +     dma_pool_free(dw->desc_pool, desc, desc->vd.tx.phys);
> > +}
> > +
> > +static void dwc_desc_free(struct virt_dma_desc *vd)
> > +{
> > +     struct dw_dma_chan *dwc =3D to_dw_dma_chan(vd->tx.chan);
> > +
> > +     dwc_desc_put(dwc, vd_to_dw_desc(vd));
> > +}
> > +
> > +static struct dma_async_tx_descriptor *
> > +dwc_tx_prep(struct dw_dma_chan *dwc, struct dw_desc *desc, unsigned lo=
ng flags)
> > +{
> > +     if (flags & DMA_CTRL_REUSE)
> > +             goto err;
> > +
> > +     /* Reserve a record now so neither submission nor error completio=
n can fail. */
> > +     desc->error =3D kmalloc_obj(*desc->error, GFP_ATOMIC);
> > +     if (desc->error)
> > +             return vchan_tx_prep(&dwc->vc, &desc->vd, flags);
> > +err:
> > +     dwc_desc_put(dwc, desc);
> > +     return NULL;
> > +}
> > +
> > +static int dwc_error_cmp(const void *key, const struct rb_node *node)
> > +{
> > +     const struct dw_dma_error *error =3D rb_entry(node, struct dw_dma=
_error, node);
> > +
> > +     return *(const dma_cookie_t *)key - error->cookie;
> > +}
> > +
> > +static int dwc_error_cmp_nodes(struct rb_node *a, const struct rb_node=
 *b)
> > +{
> > +     return dwc_error_cmp(&rb_entry(a, struct dw_dma_error, node)->coo=
kie, b);
> > +}
> > +
> > +static void dwc_retire_cookie(struct dw_dma_chan *dwc, struct virt_dma=
_desc *vd)
> > +{
> > +     struct dw_desc *desc =3D vd_to_dw_desc(vd);
> > +     struct dw_dma_error *error =3D desc->error;
> > +     struct rb_node *old;
> > +
> > +     lockdep_assert_held(&dwc->vc.lock);
> > +     /* A numeric cookie may still have an error from before it wrappe=
d. */
> > +     if (vd->tx_result.result =3D=3D DMA_TRANS_ABORTED) {
> > +             error->cookie =3D vd->tx.cookie;
> > +             error->residue =3D vd->tx_result.residue;
> > +             old =3D rb_find_add(&error->node, &dwc->errors, dwc_error=
_cmp_nodes);
> > +             if (!old) {
> > +                     desc->error =3D NULL;
> > +                     return;
> > +             }
> > +             rb_entry(old, struct dw_dma_error, node)->residue =3D err=
or->residue;
> > +     } else {
> > +             old =3D rb_find(&vd->tx.cookie, &dwc->errors, dwc_error_c=
mp);
> > +             if (old) {
> > +                     rb_erase(old, &dwc->errors);
> > +                     kfree(rb_entry(old, struct dw_dma_error, node));
> > +             }
> > +     }
> > +}
> > +
> > +static void dwc_free_errors(struct dw_dma_chan *dwc)
> > +{
> > +     struct dw_dma_error *error, *next;
> > +     struct rb_root errors;
> > +
> > +     scoped_guard(spinlock_irqsave, &dwc->vc.lock) {
> > +             errors =3D dwc->errors;
> > +             dwc->errors =3D RB_ROOT;
> > +     }
> > +     rbtree_postorder_for_each_entry_safe(error, next, &errors, node)
> > +             kfree(error);
> >  }
>
> I can't understand why need rb tree for errors? if error happen, whole
> desc should return error.

The whole transaction does fail. The tree does not determine whether
the descriptor failed; it retains the failed cookie and residue after
virt-dma has completed and freed that descriptor. A later tx_status()
query would otherwise see the completed cookie and report DMA_COMPLETE,
even though the transfer aborted.

More than one failed cookie can remain queryable after newer transfers
complete. The tree provides per-cookie lookup for those records; a
different per-cookie container could serve the same purpose.

>
> Frank
