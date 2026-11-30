Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046650;
	b=rSqMxgEVE2iiqBSMbcprwm348JYmYpJsziMKKg9p6nqKv6ziSxCC9g8I8UiQv1wKffxx
	 zPk4wh5qMyJMMEVf4azGigsjtxH22eq9QnUlXtOUF2InDUirBnQOkAGLIsGMWqWzoeaXx
	 p+HkQKWODTGHzH8i0Lc9Ada0c+LhPxZ1ETGEOjxX3+8NXVXqQlux+jaVtAt9/460JWZbS
	 8v1rSSTTFnuI8WKa3uabpOST4qdetkZO2mKKBKh9PaRZJKQx+zEI1c87Vy3eWEf4oMTC4
	 H8RuJHoIf2EvyqtvsrfIlDH2p+ULkLhz/lorQ0lIiwbVPDClEkqu6vI4h4u6JqCF03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bwdEVy3w6h64P3SEVAQpjKpClMiBwjwNJmRRCHbvm0A=;
	b=3CtxhjIVt8V8hu1RR885VK1gL4tm/QkWanKWurEZfGRPYJUF63UTQTX3LpkONDYSNOM4
	 +T/Vq5bfOLk/4eDKe8+Bo9lctKolYZ6ZxqLRuOeJFgzABO1oBLkNmoqNlNiRpxpa4Q47u
	 dtDWsfL8ZXm2SemGYyTSmL5BDZKVPXYVFU+ClRX0mrnGhcxqMWd14RNWncUoHkIjL+zx7
	 oZcGdYdK8STf0WDRPwKSNocSExZ7B//BvutSnZSJwESG0YXezOZg21vIi5PpNBn6kbhZT
	 s64F84yfffSyVKlriwikGAKC8QCAFN9ujYCqu0F78iYr0PhP43Gias6UYKVW9YWd95Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dcrWFlqT;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699CB606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699CB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dcrWFlqT
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so7639845b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796046650; x=1796651450; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bwdEVy3w6h64P3SEVAQpjKpClMiBwjwNJmRRCHbvm0A=;
        b=dcrWFlqT2hKMFbNwVJcrwsq8WA83e+JaXoYOWIkUY/ttdOa7HLvxzqnRNGz/RL1S0+
         fjUA5BCwVNIlyoItoLmnRHKjtcJyDgiG5My+u/aAL9otVOCntdCvbonVUOxDh848Fd/m
         JNvyfmLqtQItMckwSx3T+WDkt/QAXjE+P1YDM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046650; x=1796651450;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bwdEVy3w6h64P3SEVAQpjKpClMiBwjwNJmRRCHbvm0A=;
        b=Fem37zvjb3SeSiR6qTP9klZ+eNsG+m/VCSbd4Fj86i9S1XsTyEwAChGmsRhx5Mum68
         KnJ9LPq1CeRwuAxBxfS3HMtCSa3UoFxAZIaLT8q8RXAIqhjfpJGaKPeWWN0Hx/bg+j3s
         kYbRGjcSjYOwubPl/aEqeTaK/VmSimI8FfmN6Y8VFcrKcHqy9FrsVPrvUQmUYZ5DyOu6
         pJtwbTt4WrrQ6DPlckuPdfphvZaeByTn/6gnTHibYTh+6hPve+azsmSBoY9mlVoZ5a0i
         kKUDVd6NfX2eVy26QocP/WExHepUcXZ4ER2rDD6xoRu+NT0368Ceohk3byjteta1hKFx
         SvCg==
X-Forwarded-Encrypted: i=1; AL+hErH9X2w1y70+ebkLpdS4Jm41n/xJDOlBCUozSmWh4JJsg78CO/XiC/b71kzDxme8jfdDK/5mqAOaGF6aaOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZTju02zsWNcbGlkf8PwZZpXpVjOS/GQSOHx2p2Sztphr9d+1/
	hKZwSV1XcRc5PmEeupQ/CD2p2WmjAjpN8MEK+KSKzBjA7GVron1Sbqvq6YSUnT0tBEWW3BZIbft
	Z2DLR8w==
X-Gm-Gg: AZFdTZdlYYrNFBhrvP1v16X5Xk13vYzV0CNMMu19tc2TzjrX7flZ+HqXungqut6B7ME
	KiJHDVZFbrSbgf813am7uA4Uu2AKxUNiLt4t6nV245Q+ZdT1BincpV29PqQB47sM3mVpx4tBqKN
	KYWRLb0SMfNIxDD8uT3wOi+MyVLdT23NFjR1lnoNyTinBSwqf6MRNUeiaGVK13PrdB7DYa6+1T8
	XOyPdtkdhBXEQQw8HE0Teml+T5cf3COIXu+NgeE0C4bZhViIw6JUj5ycShkRWH9gSSgnHr7c1RC
	q1pYjlzO7Kp2PcqCkSdBArANw3A3G6PckYRKaofaJUOC1NhbFKf+Wcdqiz7u5/xw8EPwfNFTEzd
	n1yUlIfVlaCcGwySBpKcFfBtFNKdsjIfIh6RCdUcggPAvI2t8py4pyWNhQ9OR0B3YnVs5F1h4jk
	QcV1P/qR2JqLn/fB7B5D6IvghRl4as1bgytQBEOKdTaUKFFos7a/7yKUffc1BG+zHVqcv0RmXsU
	MKYFRfgvoQIudYcpTU5dBnPaMbjsk3cEThkNk34zx9qX9FZMPhNU2b2Rq0PEqhJwHY+pIk+zyT3
	CURUqFc85uNIaEZHJx/iFe7te//4cnpqskYgTriGll1We0USDQxLzNkuDrM4vVfkLg==
X-Received: by 2002:a05:6a00:4391:b0:899:5183:acdb with SMTP id d2e1a72fcca58-8c8796a7efemr29822409b3a.1.1796046649703;
        Mon, 30 Nov 2026 05:50:49 -0800 (PST)
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com. [74.125.82.42])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87344058bsm17575931b3a.41.2026.11.30.05.50.49
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:50:49 -0800 (PST)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b59e19b33bso144754c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:50:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEt+O8yHmS73txs7gn0AIzwQ15EbUQ2Wl1zR79KHXGntTmzHCwj/1Q+Rayd42UkdiVYCd6nsIA3ydESQ/A=@vger.kernel.org
X-Received: by 2002:a05:701b:280c:b0:1b5:6441:a323 with SMTP id
 a92af1059eb24-1b56441a60fmr22134102c88.9.1796046647742; Mon, 30 Nov 2026
 05:50:47 -0800 (PST)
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
 <20261002-uvc-sorted-v1-1-65f52e4d7e16@chromium.org> <20261130133458.GC91231@killaraus.ideasonboard.com>
In-Reply-To: <20261130133458.GC91231@killaraus.ideasonboard.com>
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Mon, 30 Nov 2026 14:50:34 +0100
X-Gmail-Original-Message-ID: <CANiDSCtadrjWaoB=z3DnUmKb=bgdGbB6L-x9+nM3N-fK2eMOGQ@mail.gmail.com>
X-Gm-Features: Aa3M54og54UjL8NthLDPpO-hEjmYD0J8ZWEfxHB-OQ-clqbWOdaI093RmOFuXDQ
Message-ID: <CANiDSCtadrjWaoB=z3DnUmKb=bgdGbB6L-x9+nM3N-fK2eMOGQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] media: uvcvideo: Use USB_DEVICE_AND_INTERFACE_INFO macro
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent


On Mon, 30 Nov 2026 at 14:35, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Fri, Oct 02, 2026 at 03:29:05PM +0000, Ricardo Ribalda wrote:
> > It makes the code arguably nicer and also add some structure that we can
> > later use to automate checking for the quirks ordering.
> >
> > It also introduces a new macro UVC_INFO_VERSION to make the code even
> > nicer.
> >
> > This does not introduce any change in the code:
> > $ diff <(objdump -S drivers/media/usb/uvc/uvc_driver.o) \
> >        <(objdump -S drivers/media/usb/uvc/uvc_driver.o.patched)
>
> Wow, I didn't know anyone still used non-unified diffs :-)
>
> > 2c2
> > < drivers/media/usb/uvc/uvc_driver.o:     file format elf64-x86-64
> > ---
> > > drivers/media/usb/uvc/uvc_driver.o.patched:     file format elf64-x86-64
> > $
> >
> > Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
> > ---
> >  drivers/media/usb/uvc/uvc_driver.c | 704 ++++++-------------------------------
> >  1 file changed, 107 insertions(+), 597 deletions(-)
> >
> > diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
> > index cbc14569716b..b789bc55e02b 100644
> > --- a/drivers/media/usb/uvc/uvc_driver.c
> > +++ b/drivers/media/usb/uvc/uvc_driver.c
> > @@ -2539,6 +2539,8 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
> >  #define UVC_INFO_QUIRK(q) (kernel_ulong_t)&(struct uvc_device_info){.quirks = q}
> >  #define UVC_INFO_META(m) (kernel_ulong_t)&(struct uvc_device_info) \
> >       {.meta_format = m}
> > +#define UVC_INFO_VERSION(v) (kernel_ulong_t)&(const struct uvc_device_info) \
> > +     {.uvc_version = v}
> >
> >  /*
> >   * The Logitech cameras listed below have their interface class set to
> > @@ -2549,556 +2551,195 @@ static const struct uvc_device_info uvc_quirk_force_y8 = {
> >   */
> >  static const struct usb_device_id uvc_ids[] = {
> >       /* HP Webcam HD 2300 */
> > -     { .match_flags          = USB_DEVICE_ID_MATCH_DEVICE
> > -                             | USB_DEVICE_ID_MATCH_INT_INFO,
> > -       .idVendor             = 0x03f0,
> > -       .idProduct            = 0xe207,
> > -       .bInterfaceClass      = USB_CLASS_VIDEO,
> > -       .bInterfaceSubClass   = 1,
> > -       .bInterfaceProtocol   = 0,
> > +     { USB_DEVICE_AND_INTERFACE_INFO(0x03f0, 0xe207, USB_CLASS_VIDEO, 1, 0),
>
> We could introduce a UVC_DEVICE_AND_INTERFACE_INFO() macro:
>
> #define UVC_DEVICE_AND_INTERFACE_INFO(vend, prod, pr) \
>         USB_DEVICE_AND_INTERFACE_INFO(vend, prod, USB_CLASS_VIDEO, 1, pr)
>
> to further shorten the lines. However, there are 9 entries that use
> USB_CLASS_VENDOR_SPEC. Would keeping USB_DEVICE_AND_INTERFACE_INFO()
> foor those break your sorting tool ?

Yeah, I think it will break the nice sorting rule as is, or it will
require that we use an obscure regex
https://github.com/google/keep-sorted#regular-expressions

I'd rather relax the 80 column rule for the quirks... but you probably
won't like that.

>
> >         .driver_info          = (kernel_ulong_t)&uvc_quirk_stream_no_fid },
>
> [snip]
>
> --
> Regards,
>
> Laurent Pinchart



-- 
Ricardo Ribalda
