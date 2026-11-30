Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045196;
	b=fdg2dsrJ1m3/ZLiUvQxHw1C0izsNqdqvx7ri6Z/nJpidgNCXvJ+TjPdcfay4rtJAMvME
	 NgCmqfR2Z8iT1mlYAPjBhETXG6I6j7vWsI6bYakAR02wzVhylzBhT/sExZ5IleB7wxrNL
	 0FHAZ38Okthi1gGDB8sEaCfTa9kHbpWEXHdr4BkW06fVfVu8BN6F7Arpt2+ZcsNWl/LMX
	 yXMHOJD4pshL+Rk37y3t4Fale7FqCdDZwHIyl3AppWMmWJG/nvluTUVqxGbFGmrpjM053
	 gG6G4B8Exqg0KX2JI5/470BByUtvP3ssDFQr8hyQGlJq8LgUQ+nBoO4Fntk5Y4SgJDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=d0H3dK4oz+eZjdibr8yHB6NTlkNwsp99v8r+SuWsYuc=;
	b=giKfLh/IA0hq2ARuV3KL/B2IgHl24yqZgDZm4qUvJR5L6awebclYqsKOuvdKo3EwhBpf
	 iJIv+h2KyfTRD7pz1d9wFnfPz/ZxA5xpCoMbRHKr7NIyhiGztNlcOd0KfpuUMq0aDrxYy
	 UDzLQjMT4j0lcQGZzdklVXVJ/T2lyTQEp9kzVUZx9pdPQOduPxki+tzI7/ICt4qIV7Dp8
	 PfRMsmVT8NYsyIeV//0qcWaWxEs7XUBx3A/bEDcyec4hvayWMOnoAAxm9lUoeAT941IfI
	 DKpu2UNy3+9L60a/7kK+NuRg90IevIom04vj/ZAFGmc1OwupYfr7pZF2YpILU8T5/ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=idoh+42G;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6601606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6601606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=idoh+42G
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so323610a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796045195; x=1796649995; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0H3dK4oz+eZjdibr8yHB6NTlkNwsp99v8r+SuWsYuc=;
        b=idoh+42GVvi3HkzOleZ6aButWqRrtifxTVMH4OYHtwIxRUUULKJAb92/VcWvmsG8pa
         OCsknlU/OuOF3dwZdRW+cc8JMwhP6tZiJUfS0uh/juLEcULdsjWWnjYPk9NbdGzlMdiR
         9p9Lwj0ww/MXOlCCVYeA/8PxZgwpA6owhD/ps=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045195; x=1796649995;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d0H3dK4oz+eZjdibr8yHB6NTlkNwsp99v8r+SuWsYuc=;
        b=KyKZ61j106XWv/bCmPA/oO8rtgWox1IlszvOBHNWiSyfLiImCyoBkX8PtRz8jXvnqY
         14tYtruabQx90CSxas4cCGKkURRWwZ+LV33HqEL9wcuuxEiVf/yFqbaGD8HQFevbBZMR
         xHof4OCrbVNY4/fgUMnXwXYqFYb81jv6oP1A3ZENe+fZyg1Zbdp7mQ4YgYG0w/RC4BQr
         2U2o2nDRsBW07xfLVJO0iod5pj44dGmsLXIowh1/8IVVuXrg33B+nx6ojumI/SdFw2Pi
         iB1EuEXDJLTEWE/FTkAWbeLfn2d48hWk6zvWuL1pJ/tRrJb5DjiKGKdRhzRDjHlYQiRo
         8ZmQ==
X-Forwarded-Encrypted: i=1; AL+hErEw53ZAW7UIuZAdN4Xt4R7XfGW5463FDo3qGIiNw0tHpOZcu75Dk3EaM/oF5npe/nqqJhTtzHOMx5oRwk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7PirXHTwxmTOjedY6zKsIfl6wGNYEf0ISzaXcjmHZ7drGNX0p
	RkWKgORISLAh1pTz6QHtAWrEXhQQGJnquK7qMBo8fQ3F3PrGRDyklxqt7unlP3HQAJe5X0sp2H7
	CB2WUnA==
X-Gm-Gg: AZFdTZecML+8DfrgCcFdUSbmfw1xlBIEVH4B9QvIddU31AIkHc1kXru/4HC9zB8jYrP
	sKRJPCZ6Ej7n+kP7I6wTr7KQoiAgUUd+3ZoLTzsthExnc7LS7VAsloQComzLr2fa3IpwXbVelLw
	9u5tykDCmJon8ulr274vyYUw8NIVvzyPkloVjlyU5RZubZxNNZmmprBCmLSGUBZRw/+VBTOGZlc
	Eff7vEPOC0G6Rx0iNYY+DbvPTih1WWHXrN76JmZFoMNz5IiyWCumKPQmajKLnaRaV0ArDoxoTkD
	z5Ap7D/cdvbO8ApZDhpan84zqqjeL7MBEepN9YVGXV8ZV43/h9cdobxsxdecO8oaVJ0Eb6euL0U
	9XzJlRk5Wi6PhUXPlhaGUKBwREybDU3jbblo534HYue3VqEc7Py5kLLknEkYjJo1WvJ1FtZ/DAA
	6+G2+/pb2TnqhLg3U9twYqqdME3liWvz5v4m7qmxllbpSoAli6TbVeJZxgKPPBOWoq4Tbk+BFb9
	jb/hE8wilLNJ3/nPPlCyFxBL8IE4VDPzPVWfhhO4jcOcR0TaFmQPtUrxJc0A4Y088V436DZgPbA
	ahYMAaQKlGBpfmgAquVdICgtAnocS5rsscizzWpFOaFSbfPxqCpAKrPj2pWX+eHk3Q==
X-Received: by 2002:a17:90b:1d03:b0:3ab:7031:d962 with SMTP id 98e67ed59e1d1-3b41caecd21mr32148185a91.41.1796045194817;
        Mon, 30 Nov 2026 05:26:34 -0800 (PST)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com. [74.125.82.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm33300882a91.17.2026.11.30.05.26.34
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:26:34 -0800 (PST)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so15758811c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:26:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGWiVXb8pVBpzqyg0+bNK3q8ObRq2AxzoxRF0H2Muzw/jy+xG2aL8KxwGpACFtfsxFaQjEpND8ur6hlr6s=@vger.kernel.org
X-Received: by 2002:a05:7022:ea8d:b0:1ae:59d6:91d7 with SMTP id
 a92af1059eb24-1b5568eebafmr29735798c88.40.1796045192990; Mon, 30 Nov 2026
 05:26:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261002-uvc-sorted-v1-0-65f52e4d7e16@chromium.org>
 <20261002-uvc-sorted-v1-2-65f52e4d7e16@chromium.org> <20261130132132.GA91231@killaraus.ideasonboard.com>
In-Reply-To: <20261130132132.GA91231@killaraus.ideasonboard.com>
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Mon, 30 Nov 2026 14:26:17 +0100
X-Gmail-Original-Message-ID: <CANiDSCtD8Z4a90KvWPph90g-E67M+vFt91paetF93H-Qevvjsw@mail.gmail.com>
X-Gm-Features: Aa3M54qTgcNXdSaaX3jDPc9xd0chobtcitnALY1r0eDG2iSHehW5umkslD30IaM
Message-ID: <CANiDSCtD8Z4a90KvWPph90g-E67M+vFt91paetF93H-Qevvjsw@mail.gmail.com>
Subject: Re: [PATCH 2/3] media: uvcvideo: Convert one quirk to a per_device check
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 14:23, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Fri, Oct 02, 2026 at 03:29:06PM +0000, Ricardo Ribalda wrote:
> > It is the only quirk that does not use USB_DEVICE_AND_INTERFACE_INFO...,
> > convert it to a usb_match_one_id in uvc_status.
>
> I don't like this much, partly because it's a hack to enable 3/3, but
> more importantly because it shows that 3/3 won't work if we later have
> to add a device match that depends on bcdDevice. Can we do better ?

Do not worry too much about 3/3. We can add a couple more tags.

>
> > We could probably just use normal USB_DEVICE_AND_INTERFACE_INFO and
> > ignore the bcdDevice version, because the code already checks that
> > interval needs to be > 16, and I would expect that the newer versions
> > have fixed that.
> >
> > Since I do not have access to the hardware this is the most conservative
> > approach.
>
> I actually have that device, but I won't have access to it before I
> return from OSS Japan :/

We can reintroduce the quirk after you test it with real hardware if needed.

>
> > Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
> > ---
> >  drivers/media/usb/uvc/uvc_driver.c | 11 -----------
> >  drivers/media/usb/uvc/uvc_status.c |  7 ++++++-
> >  2 files changed, 6 insertions(+), 12 deletions(-)
> >
> > diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> > index b789bc55e02b..049566a4e5f7 100644
> > --- a/drivers/media/usb/uvc/uvc_driver.c
> > +++ b/drivers/media/usb/uvc/uvc_driver.c
> > @@ -2740,17 +2740,6 @@ static const struct usb_device_id uvc_ids[] = {
> >       /* The Imaging Source USB CCD cameras */
> >       { USB_DEVICE_AND_INTERFACE_INFO(0x199e, 0x8102, USB_CLASS_VENDOR_SPEC,
> >                                       1, 0) },
> > -     /* Bodelin ProScopeHR */
> > -     { .match_flags          = USB_DEVICE_ID_MATCH_DEVICE
> > -                             | USB_DEVICE_ID_MATCH_DEV_HI
> > -                             | USB_DEVICE_ID_MATCH_INT_INFO,
> > -       .idVendor             = 0x19ab,
> > -       .idProduct            = 0x1000,
> > -       .bcdDevice_hi         = 0x0126,
> > -       .bInterfaceClass      = USB_CLASS_VIDEO,
> > -       .bInterfaceSubClass   = 1,
> > -       .bInterfaceProtocol   = 0,
> > -       .driver_info          = UVC_INFO_QUIRK(UVC_QUIRK_STATUS_INTERVAL) },
> >       /* MSI StarCam 370i */
> >       { USB_DEVICE_AND_INTERFACE_INFO(0x1b3b, 0x2951, USB_CLASS_VIDEO, 1, 0),
> >         .driver_info          = (kernel_ulong_t)&uvc_quirk_probe_minmax },
> > diff --git a/drivers/media/usb/uvc/uvc_status.c b/drivers/media/usb/uvc/uvc_status.c
> > index 97c939206302..6f8eaecad3dc 100644
> > --- a/drivers/media/usb/uvc/uvc_status.c
> > +++ b/drivers/media/usb/uvc/uvc_status.c
> > @@ -254,6 +254,10 @@ static void uvc_status_complete(struct urb *urb)
> >
> >  int uvc_status_init(struct uvc_device *dev)
> >  {
> > +     /* Bodelin ProScopeHR */
> > +     static const struct usb_device_id bodelin_proscope = {
> > +             USB_DEVICE_VER(0x19ab, 0x1000, 0, 0x0126)
> > +     };
> >       struct usb_host_endpoint *ep = dev->int_ep;
> >       unsigned int pipe;
> >       int interval;
> > @@ -282,7 +286,8 @@ int uvc_status_init(struct uvc_device *dev)
> >        */
> >       interval = ep->desc.bInterval;
> >       if (interval > 16 && dev->udev->speed == USB_SPEED_HIGH &&
> > -         (dev->quirks & UVC_QUIRK_STATUS_INTERVAL))
> > +         ((dev->quirks & UVC_QUIRK_STATUS_INTERVAL) ||
> > +           usb_match_one_id(dev->intf, &bodelin_proscope)))
> >               interval = fls(interval) - 1;
> >
> >       usb_fill_int_urb(dev->int_urb, dev->udev, pipe,
>
> --
> Regards,
>
> Laurent Pinchart



-- 
Ricardo Ribalda
