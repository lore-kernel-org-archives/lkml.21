Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093764;
	b=zIcbGuxV3CXeUyuFhtIuZJYyp4BGRBPLV5py8xKooR7JzWt7FugEyR8ZDe0y7QCQVaF6
	 CAZ0Mmq+zM1dKLv0r8FnltwjyGkMHFQqaf8nBhdobxm5MFGjdAEXqfAFOt2GmL5tptOqf
	 HAh3b1ZM/Alp2/n34Sgc6OxWdXLDxkmdpcnhmG5XCc8sDRGcJO7Moj8wwPAT9gkxpWoI6
	 jX7+BZr5thZfezMT1q3D6thN5fr/eObojt0266Kv2MDfrkz7IlxELvTjAgAr9cbJj3fhT
	 ZLHZWzYYcHcDCtcmV8Eu6LpZAlrKkohew9H799+aWAdf4VL1ZOAcz0ULBuu7RgSiQ/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s8moiIkHhgB+lxfXuL8+eP9hTCDXQc2ekhqg2dj9O6k=;
	b=d7WQCT7of/q2M6FscqSys2lGhr2Zp/yL4O5adtMjqqqPhU2Y7HLoY/jUFNaZRoyeiPWF
	 dIoHqgXgZ86x+d6dbcj93HuunVclbNoOB6XLXsRaDtAEcut+2jyZEprfF65F7MX5nvX3D
	 srb/mX+72U11BAxskVNomGdbTVbWU43xBLbtzGgNq6b3IoqknRpC25n9bZ+sBaEMTwtyE
	 ofz6q+xhVLPiR5kCK3ijchF5EDFiqMArdCpF0pgaG1PAlzuNebDgcTWNmfHeUVhXnKtxg
	 NthkQoFPOxWDhKIanHPRBb8wFQA4W67a4q02Ihh9693qtDKgMa/HMN/tao64zn747rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIqK9+Zh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33AF606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33AF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIqK9+Zh
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso11129215e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:56:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093762; cv=none;
        d=google.com; s=arc-20260327;
        b=E/EKBvUmvZhgADfNxX8bSXIpFZOEpnfOd9hW3iSXCQZkipI/0LkyOkhT5jsa2Us0z0
         7n331GdbOP2bErQ7BnvIRg5UH8WdIfxN9tSDwJe9WgWxGbj1xyuW0ZnAbiZU0Uo0FmP/
         uUBw/7niY84ZMFAqHZV8WZ7nkC9/eU4pS1pnESxvu9++SvQlmgLHiK/88fONN3v1Fdox
         3mwjVOGWDNRyL30H766r2fklBlVem/V2ckN/HjcvOQ+BepiPx1F6uAOqhwcfFuhWPaE1
         kKs/Y6KONGL3XV9wi20PaX6ukfwttmmV1y7jGIA9Bf+4eM/Xg2oKaZvy0jySoAfBCZ+R
         9glg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s8moiIkHhgB+lxfXuL8+eP9hTCDXQc2ekhqg2dj9O6k=;
        fh=bagqaeTYOG4OGQYlsgYdqRENOZ6E7X0/ApZNfvY5PHU=;
        b=demyvjJuc1I1gOyer/WKbpYiEMYy8UPiKjvFOJ7hvjx3QISKxrZNLvttNhrFLJAw0B
         qZOGTiRzJDMqUg2BzCZCMlVsYirQpn5RpzapQPhm2yFfEb/IpBKm7VJ8ZOQzKqm/aC2U
         3q6p0CXTMB2KQL7fAd6uPOqD7M8C430t4MOjeI5aLNOhmz9Z655JjelnQM58zpuzyWNU
         p3ow5nt0jUHU8E/J4qrC5E6VwDGbkDkA2gY+AkkZxvp1s8wosAO/Vv0ATM3zW0I79PLF
         MW148DanXLORqE65k/+7GSNk4/d0DHNHWK8gj7UIt8c4KZP0YB+oIMRSrBYSFtUSiJyl
         cDOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093762; x=1796698562; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s8moiIkHhgB+lxfXuL8+eP9hTCDXQc2ekhqg2dj9O6k=;
        b=PIqK9+Zhy73tW+2KKEUyVyeCBy86hajBIa/oMn2+2fLIOhDkvUhp3ZM62sd8XC3qSh
         Fco19ZsliUOGD3w48QPPXWgNwfPFWFoeU0tZ8WKdgzP+YtZm2GtqURftgtL0256aTPO4
         hOJIy3aiFXRxlSTNJp+xQbS4Hvsf7CI5GeIME5lGmtZi4FY1Hq21KZJO5dFz1G2cZ9G6
         0wV6KLp/faR+sFHL06Is2K82xU9rjwiPXMY1rkBA3tXDlzyps0cIqXR9Pi7v6GtmRNw1
         Sy3OkhxdYL7t/xiid19cnk13hQhRul3sB9HQwsBRb+Lb0EoZIScClYM50iihH9dIjFDL
         oxtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093762; x=1796698562;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s8moiIkHhgB+lxfXuL8+eP9hTCDXQc2ekhqg2dj9O6k=;
        b=lTq6j0KlvtdqvYbmPUnF+XrtudAdWykrvGu7KF1yxFMuW2C15y3KkNdkQwyHZ3qcvP
         vXgZYwi+Y3D+Sy6blBNUJpK8DBZ8MekP3NY2LrwSL5EMashMdoreedNw/Cbhcv3jrAhR
         eZM9NUyHJKwZfdAFS4SksZfpf3ar8suxFfco7+llvqiL2VtIW14893ShMLCMdiB8Oj0z
         rMeexzFdIUlaS5cnVqPV1sQT5dy76hTuwuLnE2uWejx6urWQNmdfkmiLL7tC1sOLpcmF
         aisnE8HNppCJNdXVf5t3u6fw2t3VDLhdg1R476UYCoj3OP0PapRZl6auBz5DdOim7pZ6
         ehJg==
X-Forwarded-Encrypted: i=1; AL+hErH/jUfYcGRqIIw9432TMYkPiUr88tcxXRpOski57/xq9VSpVfqNnKwadtQCt8BX/UTZcBczqI6DxLb80rU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+W0PtayLyzP5LiIaMjXqrYwPILjOMEN+DKIFv9drJh92FkVD4r
	k9lHIIfPxg9kvobAVOVh2WKX0E2z+SyH07rSEbwljZ3Ny8jcojPaeaV47AYHTyG9py9mzJ7X8kQ
	6lSaT0jH5CUncMrXXm1XUI1ehfoVyUjif50pOgXK8Rg==
X-Gm-Gg: AZFdTZe+57s0Gj98pYdTc+WUpNBFGDOM1iCtXf2RJwDsnPSCU0caEdFFJCuTj7+OsA4
	MPbtTzQWPGUKcZWSwxhjYXUp9kRY7GmjJVk/5y/I+Yf24FabowRzeVJwILC9FXb5FxEImiJ43tJ
	q3EAUxkjR0EnyBF7hyqh7HC/Ij2TlqszjuY4x7qxc9m8+GSMu3g3PehitKo/hsetddcW26DUKKH
	fBkQwBfkXV3ywQ2PLLtMXm68tR2pGxCQSvwlmqRZ5cpGdQDm0IrloESggkbXQEb7cTfYo4BGPnf
	ONQachmYNa+GDoLChswEV45oNbZ5BYz57u9RaFqqCLRn7uHV86TyeQ0mYIO1yKWpmOG0ICn7nti
	AZ88GAudLD79MmG9IgPIWEfcegAb+H8/cheRiVvcyoYDrNxSiR2r1gGY+qw==
X-Received: by 2002:a05:6000:2210:b0:4aa:8fc3:28fc with SMTP id
 ffacd0b85a97d-4abad0dedc8mr71816504f8f.1.1796093761921; Mon, 30 Nov 2026
 18:56:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125113553.94215-1-ziyuzhang201@gmail.com> <19b9c24d-cc88-4e7d-a330-e98acf20503e@intel.com>
In-Reply-To: <19b9c24d-cc88-4e7d-a330-e98acf20503e@intel.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Tue, 1 Dec 2026 10:55:50 +0800
X-Gm-Features: Aa3M54ogtRVQb8AAKCekoECPSNYaQfjr09VpcPRhgr8qEN8OB75YtILkJoHGs0c
Message-ID: <CACPoYJyGtvWAsGPJCiHr4UJzN=PRA+EcvNxGBArAXq4Q54im8g@mail.gmail.com>
Subject: Re: [PATCH] dmaengine: idxd: Fix deadlock on interrupt handle revocation
To: Dave Jiang <dave.jiang@intel.com>
Cc: vinicius.gomes@intel.com, vkoul@kernel.org, Frank.Li@kernel.org, 
	kevin.tian@intel.com, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 00:13, Dave Jiang <dave.jiang@intel.com> wrote:
>
>
>
> On 11/25/26 4:35 AM, Ziyu Zhang wrote:
> > idxd_misc_thread() is the threaded handler of the misc MSI-X vector and
> > the only context that completes idxd device commands: it calls
> > complete(idxd->cmd_done) for IDXD_INTC_CMD.  On an
> > IDXD_INTC_INT_HANDLE_REVOKED interrupt it allocated a work item with
> > GFP_ATOMIC and, if that allocation failed, called idxd_wqs_quiesce()
> > inline to fall back.  The quiesce takes wq_lock of every enabled kernel
> > work queue, so the misc thread can block there behind a command
> > submitter that holds wq_lock and waits for cmd_done, which only the
> > misc thread can complete.  Nothing bounds that wait.
> >
> > This potential deadlock was found by our experimental static analysis
> > tool, which analyzes lock usage and completion-based synchronization.
> >
> > Embed the work item in struct idxd_device and queue it unconditionally,
> > removing the allocation and its synchronous quiesce fallback.
> >
> > Revokes received while the work is pending are coalesced; the queued
> > work refreshes all valid interrupt handles. A revoke received while the
> > work is running can queue another execution to refresh handles that
> > have already been processed. Reusing the same work item on the same
> > workqueue also serialises revoke handling.
> >
> > Fixes: 56fc39f5a367 ("dmaengine: idxd: handle interrupt handle revoked event")
> > Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
>
> Looks reasonable to me. Were you able to test this?

Hi Dave,

Thanks for the review. I found the potential deadlock with our experimental
static analysis tool. I don't have access to a setup that can exercise the
interrupt handle revocation path, so I haven't run any runtime tests.

I posted v2 before your reply. It updates the revoke work initialization
and IRQ teardown handling:

https://lore.kernel.org/r/20261125133123.98687-1-ziyuzhang201@gmail.com

Thanks,
Ziyu



>
> DJ
>
>
> > ---
> >  drivers/dma/idxd/idxd.h |  2 ++
> >  drivers/dma/idxd/init.c |  1 +
> >  drivers/dma/idxd/irq.c  | 27 ++++-----------------------
> >  3 files changed, 7 insertions(+), 23 deletions(-)
> >
> > diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
> > index ce78b9a7c641..03a73da22596 100644
> > --- a/drivers/dma/idxd/idxd.h
> > +++ b/drivers/dma/idxd/idxd.h
> > @@ -366,6 +366,7 @@ struct idxd_device {
> >       struct idxd_dma_dev *idxd_dma;
> >       struct workqueue_struct *wq;
> >       struct work_struct work;
> > +     struct work_struct int_handle_revoke_work;
> >
> >       struct idxd_pmu *idxd_pmu;
> >
> > @@ -762,6 +763,7 @@ int idxd_load_iaa_device_defaults(struct idxd_device *idxd);
> >
> >  /* device interrupt control */
> >  irqreturn_t idxd_misc_thread(int vec, void *data);
> > +void idxd_int_handle_revoke(struct work_struct *work);
> >  irqreturn_t idxd_wq_thread(int irq, void *data);
> >  void idxd_mask_error_interrupts(struct idxd_device *idxd);
> >  void idxd_unmask_error_interrupts(struct idxd_device *idxd);
> > diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> > index 4b827a329756..f3ade8036ddb 100644
> > --- a/drivers/dma/idxd/init.c
> > +++ b/drivers/dma/idxd/init.c
> > @@ -108,6 +108,7 @@ static int idxd_setup_interrupts(struct idxd_device *idxd)
> >       }
> >       dev_dbg(dev, "Enabled %d msix vectors\n", msixcnt);
> >
> > +     INIT_WORK(&idxd->int_handle_revoke_work, idxd_int_handle_revoke);
> >
> >       ie = idxd_get_ie(idxd, 0);
> >       ie->vector = pci_irq_vector(pdev, 0);
> > diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> > index 6a25e1fd0e62..6d3355ce88f7 100644
> > --- a/drivers/dma/idxd/irq.c
> > +++ b/drivers/dma/idxd/irq.c
> > @@ -24,11 +24,6 @@ struct idxd_resubmit {
> >       struct idxd_desc *desc;
> >  };
> >
> > -struct idxd_int_handle_revoke {
> > -     struct work_struct work;
> > -     struct idxd_device *idxd;
> > -};
> > -
> >  static void idxd_device_reinit(struct work_struct *work)
> >  {
> >       struct idxd_device *idxd = container_of(work, struct idxd_device, work);
> > @@ -127,17 +122,15 @@ static void idxd_abort_invalid_int_handle_descs(struct idxd_irq_entry *ie)
> >       }
> >  }
> >
> > -static void idxd_int_handle_revoke(struct work_struct *work)
> > +void idxd_int_handle_revoke(struct work_struct *work)
> >  {
> > -     struct idxd_int_handle_revoke *revoke =
> > -             container_of(work, struct idxd_int_handle_revoke, work);
> > -     struct idxd_device *idxd = revoke->idxd;
> > +     struct idxd_device *idxd =
> > +             container_of(work, struct idxd_device, int_handle_revoke_work);
> >       struct pci_dev *pdev = idxd->pdev;
> >       struct device *dev = &pdev->dev;
> >       int i, new_handle, rc;
> >
> >       if (!idxd->request_int_handles) {
> > -             kfree(revoke);
> >               dev_warn(dev, "Unexpected int handle refresh interrupt.\n");
> >               return;
> >       }
> > @@ -216,7 +209,6 @@ static void idxd_int_handle_revoke(struct work_struct *work)
> >                       udelay(100);
> >               idxd_int_handle_revoke_drain(ie);
> >       }
> > -     kfree(revoke);
> >  }
> >
> >  static void idxd_evl_fault_work(struct work_struct *work)
> > @@ -504,20 +496,9 @@ irqreturn_t idxd_misc_thread(int vec, void *data)
> >       }
> >
> >       if (cause & IDXD_INTC_INT_HANDLE_REVOKED) {
> > -             struct idxd_int_handle_revoke *revoke;
> > -
> >               val |= IDXD_INTC_INT_HANDLE_REVOKED;
> >
> > -             revoke = kzalloc_obj(*revoke, GFP_ATOMIC);
> > -             if (revoke) {
> > -                     revoke->idxd = idxd;
> > -                     INIT_WORK(&revoke->work, idxd_int_handle_revoke);
> > -                     queue_work(idxd->wq, &revoke->work);
> > -
> > -             } else {
> > -                     dev_err(dev, "Failed to allocate work for int handle revoke\n");
> > -                     idxd_wqs_quiesce(idxd);
> > -             }
> > +             queue_work(idxd->wq, &idxd->int_handle_revoke_work);
> >       }
> >
> >       if (cause & IDXD_INTC_CMD) {
>
