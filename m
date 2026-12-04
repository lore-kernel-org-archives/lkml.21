Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353370;
	b=mFKrBeL4eXMnHysF/tkhayZUq3xkMQzcaTBV4JOPXSxoyir+m5NQzNCQiHMHLmm7El9k
	 v1cZwTQORwKwM6HlSuAzl54fH6NNjqHXtylPDL7+xM/q+JNvkB2CQGokfFmKKVJooV/gf
	 8Ve/umcVJevA1cvTiutnshTA+T347aB+C6ud3pKr3wLWuJVcwneZ+MXPMIVV0GzrkniBk
	 DTENvL62hT8aUxu1XDy+k2qr7OzZMRzdp24Q+ILFIYqlDKs8mOn/02TAItOpeb1LMui0Z
	 1wg4mI0j4AoqMNob7DCuIO7gayMxFhCr4/h1hBDux6MnZu958JHIGwxS0D/K83s6bJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
	b=Wj7TbsfCVQfRzVu6IrN/ApHcQYMJAV3tehIo/XlbIANpJJLcbkOy3K1XznPcrRSKWLIw
	 2PwpwHrN0kca1ul6zvDSZYbZurQuErW97EfV6bi4XSp8yWQom0mGIGSpgvsu87ahl9jIC
	 gYPjPiVh6Dby+JSh51d7EBTSidKett8uOaa2HL0j+AdF5JGYKg/ql+GTzvwzTybpnnAEw
	 rEUNk9jbkvRqZ3CHI3Btd+xyS1NtTOYm62KOsvHItpLstu8vG8SPQY0obJaxyezuYbJyg
	 ol8pyGeLxeR4Yy0+QslosNLdAdIFX50V6aLIaBU+BvlgJR04sruaAt0LC5e2xbwEe7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dnJxSi4S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5182606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5182606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dnJxSi4S
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c7445cf85so89571cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:02:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796353369; cv=none;
        d=google.com; s=arc-20260327;
        b=icGeZ8OUWhW4Kej1OBWR0z7V7/2c3jhsDFKUYkFK1a+raUkYq+Be4RthS1K3zDgxej
         wHf6tS+77wNZB/arXsEK6LsGhyyIKTh8DDW2tohjHKxv8jAIcS/uKcIF4BQ+mhB2Loc2
         uKJe9fa6JTeSpWgPri7FlgZzNQSrIUemSObbjURYiMV4o6ydSYaiJcLsWqEgPNRkeG20
         9o1cEq9fu0OfGVg4cv1uQZtC7M3sPRPtiQUjjVuKRjlKY4znEAQG0ojEcV2FFGlcaU9k
         3Jg6nhMt8C0CcKI0CK9AOhwfXmWnJOgReShtBNPumpucKlwLAAPEUdvwQUXqEIurJo2b
         hfKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
        fh=pcceHcSt+uB8Ekqk/F8gHgZE4IGxEuTXrzIPXVmnx+I=;
        b=JhXt7B8Ly/CJaqnAKcOcjTKMVifcRV+pJzYNeSbYTAoWiF5RN87UYxuYg30DuA4KJo
         wyceQ/LEmYqtAlFY4LRW0HOD3+QlLcL/F+gPnsU2dRohMOwuB13KuLHXoPVin2pUfFl0
         Kq9O2MhRZnSP4X0dvdL0C+gaY/7eHPRYayOCsHNl4+3aKbFWSlTlTOVuqJAgearoWsVz
         qL/iZd314xLrauAEAQoAhyXj5jDglDrJyxSdWgUzmV8V6V0l/XeEkC/4Ulu/A3pTEfVG
         +VwXqqH6PYJzwalB2K5KjMpgFrHW18H3sr+LNaAAaQEcXsrNXjvFxkSVg0LnUCDPFLDv
         1T2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796353369; x=1796958169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
        b=dnJxSi4Symxt0ThU2wA4LN30u1jpVAHccVtrqD085h4PBm4uCMfFdGsaM5BtZI4NBv
         My8Dq12B/+BCUnbCuh1yFLwLZwYFQQB3ebQIHLga/PvMtgKc26l5A1JxJu3JF/1IwH6B
         vDw45SzSASJHF5C2O+YUOdXMGHXyKJd725WlkvKZTvZm99YCh1YLWeEjatexkCDH4E8b
         F7MDsifjy9GthWtKnNfXz72h6vg2XlxCg+icn/rehp7We22MEWPxDVScBUMi6+TFjC/E
         JBd32rq94dcnpg3plkN9tmK2Cx+BBP9SWk9oaJ2HsytGpnWYseYpb+j9Xb4hE8lfJZRn
         4s7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796353369; x=1796958169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7KRxPxwInq5hURpku15heHU0C59/3RTignzgM2oGys=;
        b=GQgAGuzpRi+k2L1+q965c9T/W8RxUi2EXgPq95Xzyq03Fi3ATpuk6bm95PlU4f5fcJ
         1uCW8Zuk0fYIcVsmgNJI8jz7smsGAngzRU67xy03KIpwkcVNpeQE6Ysh1m/tOln4PkOx
         CfRpIwsGUBhKC8D9Dtm4LqYkiw5qwV8+njMg55FtkcI+YQUc2varTaybJgYy2RYRuR1F
         nNBzarYQXah2egDxSCDM2GAbXlwRPVgLot3wWH4thqQQrmYYY0BUyfyY8iecjd8LX5Bc
         PAbDQPrwn6J0WTiAu2y5iYQLtbu+h5G2zSPGhKrfz9q1t2nwcfsnw1fu9ncnrLo3Ioga
         udww==
X-Forwarded-Encrypted: i=1; AL+hErHfQbF/2qVzFU9z5jl+Xuh+8yeHydnwT88WUx3J4fe+Tz5jiCEBOvyzlnkZbYrOPPnyvH2a55o7A66IM8o=@vger.kernel.org
X-Gm-Message-State: APuU4Z96vER0bkK8O8Bo8a7QPb7sYrEZfNwa0k8CQ01SecFkUVeA129e
	sEu4rWawxRuEROL2CCKYuQF8u9GlwQQySOIlpmP8QI3OCfvd57b7Xw2BD16gRWzOG8jPLbPa/fq
	JZmAtW+eIiPSgBV/r6/GvIJDrjmHdhWH8NfRups9x
X-Gm-Gg: AZFdTZf/Qvkoe0LrmCSvPpKTAyumymKr+GXoWYKC4nJ4mxvaJByzjb9KhsbdfEMnsUg
	/IeJjMXZSXeHBBRiAgFB+BBRQQpxD4Bdp9LUc0Y/pTYWjH/PBuOKAAKCTeupAXd5K/5vtvvFDC/
	/dvE6GYEFWsD3ELTsp3LmJIZGckgJmczlMjMKpl7vmo3WThUzFamOLVxIcyGoUWllx50fwu/MXl
	C2ZYHUbPOip2fdLtNtELsij/5U8WCqk/Vox8LC98DWeKyaVFogAhLb1jCCzPUK4fCBow3VX9v8G
	OO3l8M3T+jdYqScnZlK9JRxvMtRyDnOZ/RFu18l/NWevHywBG4Lso1HfHUo5KOl2Zj6M6IRWj5m
	LvO/LPrVh5GxjLMEBTmG7C6EXVcjulqUB7yL2yLjWrbPK/FTUcUZ77dO/FA==
X-Received: by 2002:a05:622a:4a89:b0:55e:36eb:dfb2 with SMTP id
 d75a77b69052e-55e36ebe3fcmr1814811cf.28.1796353368180; Thu, 03 Dec 2026
 19:02:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com> <20261203171549.438355-2-irogers@google.com>
 <20261204015723.GA613470@killaraus.ideasonboard.com>
In-Reply-To: <20261204015723.GA613470@killaraus.ideasonboard.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 3 Dec 2026 19:02:37 -0800
X-Gm-Features: Aa3M54oFGve8r3yAjjGIjszp6svKH3Z-WIySIkwl5YoXxU7yk7v7V304mur9GhI
Message-ID: <CAP-5=fVxTLHUk-DTkWZUH9nz7x85AZLS8PcbdzDzUY-M99Fsxw@mail.gmail.com>
Subject: Re: [PATCH 1/5] media: amlogic: c3-isp: Set .owner = THIS_MODULE in v4l2_file_operations
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Nathan Chancellor <nathan@kernel.org>, 
	linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Keke Li <keke.li@amlogic.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:57=E2=80=AFPM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Dec 03, 2026 at 09:15:43AM -0800, Ian Rogers wrote:
> > video_register_device() passes vdev->fops->owner to
> > __video_register_device(), which sets vdev->cdev->owner =3D owner so
> > chrdev_open() pins the V4L2 driver module while the device node is open=
.
> > When .owner is omitted in a const struct v4l2_file_operations,
> > vdev->cdev->owner is NULL and the driver module is not reference counte=
d
> > on open().
> >
> > Set .owner =3D THIS_MODULE in isp_cap_v4l2_fops, isp_params_v4l2_fops, =
and
> > isp_stats_v4l2_fops, found with Clang's require_explicit_initialization
> > attribute.
>
> This sounds like a game of whack-a-mole. A better solution would be to
> improve the API to make this error impossible in the first place. I'll
> send an RFC.

So the intent is to use __must_init an attribute that will cause
compilation with clang to fail if the given variable isn't initialized
when the struct is created. This should make the error impossible, but
before I can add the attribute I need to fix the places where
initialization is missing.

For context, I gave this presentation at LPC:
https://lpc.events/event/20/contributions/2392/
And the series adding the attribute is here, with the first user being
kobject::release:
https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/

Thanks,
Ian

>
> > Fixes: fb2e135208f3 ("media: platform: Add C3 ISP driver")
> > Signed-off-by: Ian Rogers <irogers@google.com>
> > ---
> >  drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c | 1 +
> >  drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  | 1 +
> >  drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c   | 1 +
> >  3 files changed, 3 insertions(+)
> >
> > diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c b/d=
rivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> > index 11d85f5342f0..da0506548d34 100644
> > --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> > +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
> > @@ -502,6 +502,7 @@ static const struct v4l2_file_operations isp_cap_v4=
l2_fops =3D {
> >       .poll =3D vb2_fop_poll,
> >       .unlocked_ioctl =3D video_ioctl2,
> >       .mmap =3D vb2_fop_mmap,
> > +     .owner =3D THIS_MODULE,
> >  };
> >
> >  static int c3_isp_cap_link_validate(struct media_link *link)
> > diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/dr=
ivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> > index ae0777a20bda..686f22c99d69 100644
> > --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> > +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> > @@ -764,6 +764,7 @@ static const struct v4l2_file_operations isp_params=
_v4l2_fops =3D {
> >       .poll =3D vb2_fop_poll,
> >       .unlocked_ioctl =3D video_ioctl2,
> >       .mmap =3D vb2_fop_mmap,
> > +     .owner =3D THIS_MODULE,
> >  };
> >
> >  static int c3_isp_params_vb2_queue_setup(struct vb2_queue *q,
> > diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c b/dri=
vers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> > index 8a5d7e1a30c9..888a4a6434e8 100644
> > --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> > +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
> > @@ -140,6 +140,7 @@ static const struct v4l2_file_operations isp_stats_=
v4l2_fops =3D {
> >       .poll =3D vb2_fop_poll,
> >       .unlocked_ioctl =3D video_ioctl2,
> >       .mmap =3D vb2_fop_mmap,
> > +     .owner =3D THIS_MODULE,
> >  };
> >
> >  static int c3_isp_stats_vb2_queue_setup(struct vb2_queue *q,
>
> --
> Regards,
>
> Laurent Pinchart
