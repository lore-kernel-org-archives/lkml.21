Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090686;
	b=J3Wqh9XsRON/7tuojVj6GvUBWhis31rdDNDcv57UPmZhFAv9s+VZB5GYoyJMfu8CbqiK
	 ZboRaXLQWcOB9gpqTILe0aTrR76I10+cMGlr4yLt1/NOJjJRq3xImGEDbzfiouJJfiJnS
	 9rpy2rLScD4mevyWb8UpnikNdUjN3j9yvflqN7ve8o0x6ekMHYBbjZmUr9/wcpNgsBJ/u
	 COkb24WYsGdNbmDNkL8fwYVevVWb/4b2ujsfKsjlZu5La9bp5UYuZ/B1uAnJ8EvhSH3/W
	 lMYSQzag+LC9mkN16YjmYxhDsIH3Z+dZjuClJMRaBIGwYISPoimCh7MgemgyhYMNL+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
	b=Db671dK1ZgMSDRST4ytHm94G1XybTUGwyhCHMEih1g2Zosc5iVe1Xwtdv4+hqyFd68Zt
	 GBpC00fAuCdGRmmKKLnAUJ8miE22Sw56XoM1RIJjEDvHOhYeyHpe1g4nwiVdXBOxjZST+
	 scp1bmODQYE/HoWAPkHZUngg1TgBXOwGCA89kXd+Kqs4UdLSgh4ROFaIzyWVdi11dTmaF
	 7BAwyyK01AlXW0MXpqVdULQMep9lp8ENjynnQ3C3hZvfXMC0PPloDAiZe3CFcF/iHeFVQ
	 eIGc0ASyLkTyPppBfCQ7L4wQueOCyZbkoqVPcN6y1HYrfIAD13hiTE3YVm2+fnmRVtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXXWPFoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6160D606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6160D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXXWPFoo
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0414c1062so66686205ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:04:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796090686; cv=none;
        d=google.com; s=arc-20260327;
        b=G0PRJDkip/GtarH/f6Y5fL5qui6G787xyo9IclBWs2//GZbeHIx9TP2qW9dcj8mHqW
         maRKgBU9o17vDE9w4lDA9+7oPAMtqfh651bJ/UY3rxokWRUiQUr9gFqYE4wg+zAjJSeR
         pXetCV50OD8ZBCD1/PGpvvJ4xnjNp1b13oGxNe4bnMEq7DYZKPvPFKRVcoEIm/pWXN4f
         wriepjaHVVekwe5e6zkuY2oEhj1UslE6N8orLkowBSYijOjiC7FFaLn6PI/i4TkFKYkE
         76Nuvd/L1LvJ9JwxDfYlNiTmvdtxr/S4mUmdLiiVxVTeluVMWTcML7HvVmK7zII5WoAn
         Vixw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
        fh=PxYLXiNGcthEDq1qUF99iBIQSSJzPsoJHRR3Bchgn+I=;
        b=oRU8G66exrQiA1PXB85DeR7T+QT/l2GM1PUxo5QUcr7bjYdCrBFx7ReuJmXKYmc3vg
         MDqm2Z3Cf0cLvDQnNW1vfCjL62E31fqwmuzBfOQB2BL4oSWenm8OMLAHtf5MfOhvkftp
         oIjH6FHrhBHLqPWV9XojQY4fipvnqiUt8+R1vmF5m5RHrp3CMoVAkCTcT7VA2UMWs8PK
         w9+bwbfEQD3xf8RkMXodE3i+iOSNq/JDPifwbkRh6CzN890eCUdKHGBo/Fe2tNvjI1p8
         2Jm2ItwEwbQbBiZjSQHu78uXHjJ9RkOh7e1PDrtSWWtpPptu/U33h/BQdenzogZag7HV
         1HRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090686; x=1796695486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
        b=rXXWPFooxK0v5yTIm2Ea1xn3t+J9ncvyArhbMTvPCSu0mEWlR474ELz2FSr1BVcm0Q
         22sLG2mhi7s6GZ0hTdprq4fZYQO5bz6uXXP9B2MaRw6U8sscEu+RYwwCf05+y3RyFbm5
         jMjD8I9W0kzuSH9OZ34e4m8eYcqBnggGGzynnQ19/e9J78+88+5yrD2Dllch09qtIScw
         QFOPasRtX/Ru7Nql6FAGSowXTGqyOpqW9JGpoQUM74tmZ4b6Me5aRMUA31zlMZAJ+/+d
         BTLEgs/j6UXpSCW2L7HHF0na+oi34/pNTvltjcRjc0D9JPaEvyzl1BACzc1/ZSD6BkH4
         suGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090686; x=1796695486;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46iKiPmnEG1Js32hKOf2Lc0Rqeldgd/2dL567RG0Y88=;
        b=XU8k9JQD6fNCdX++BJwaw/iAE67lW5Rso4MAv+LecMcFren1pX/Gpjqgt0Ua0djgI4
         r/XMB9F/2yjaE6wIpPKKhFMrQj++78gS9q2j++GnCFQWvLTS12xdCliaqm44ahXsvSse
         kc8ZlKPD4GxA6uffpLiWlmHZdVNGxF4sMcv/52XAhiYH3a2+FHjHtOpGSzL1SdWHIBOv
         14xLiKXnQK+ZzNrJVXAX+8KP1yoDVhN8AtjNdEFi5seoGXZwo7m6wPKUYtUjL2eCQIto
         v4Qazx5pVLd5cqK/l1YH7t++PzyOhAeffqZi2cp0JzBwvmABlZbUhxiwr2ycfAZsktVR
         OU0g==
X-Forwarded-Encrypted: i=1; AL+hErGdninjR22KFRd8l2FxgRUtDMzYOMhH+EvFA9hEWKx82eY9wEjk3oLTMOsaKvWG9FYuUBvWyScSWx/rlAU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l7t7CU/yfy9fBoY5IC9ZhQ5TH7S/Lnxq/upotyte+Gm+gZpha
	hige6nc1OscN0uU/3+rZzoQYSLtEmew5ZLJ8/sUTCn5XIv5zDOXta//XO4Q6bisMUlJLVDJ1fNF
	RntKQYJl2MAti0X5fO14nsZhcBai5TFc=
X-Gm-Gg: AZFdTZd/8NVobpP8XjDgmSwGS7o22Y6/r2hpzmjXWu09sNrGMyIRhZ0T5HyyXtJqOvh
	yDw+cEsyX+wHfRBgfoO5Tp6yTbtK3gffsoaTNSL29KoyAeCZJjoTZvh/Wtd3BuiV/a5T79aiL5q
	18q5927bOdwZ6WeEul1n8Igs7sChval5+h6RR5WHaDGe1WPwu3hlq2tkUpZLG627SQQP6DPUVfl
	D8OTSPU4KHTawPmfmcyxE/L2SUanWt11G/LHn8Ruj0MyzcZe7Vrg4cggABSdg3HqRshoNuolwp4
	ozrZPVhX3GariKiKvj4XHs9BcveobTmX3XXhVuSIZRYj1s13DzHh34e8oRSsOQrOdLskDifiViQ
	AzUcVWb+Bsrqzck9q+U8cuEx/6+hWevWqN/eQ4NmwgfSZcIcaAiwgO5KMFUSBF+TtE82JSqdies
	DSrhYKym93i5gogErzIs5sKr80bfuwvsWn09iP4fdpiRD8yX1c
X-Received: by 2002:a17:90b:2c84:b0:3ac:a203:e092 with SMTP id
 98e67ed59e1d1-3b41c7b6864mr32683568a91.1.1796090685528; Mon, 30 Nov 2026
 18:04:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260707093004.987846-1-phucduc.bui@gmail.com> <TYYPR01MB66037C880744AAB6F6EA875A864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
In-Reply-To: <TYYPR01MB66037C880744AAB6F6EA875A864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 1 Dec 2026 09:04:34 +0700
X-Gm-Features: Aa3M54q1gH97RKZuuTUijPawJ8qv_-OJsNlALQxC5gEjN9rHpBkJwbW9H3jUqRw
Message-ID: <CAABR9nHpsLgEE1a2UJrJBTDUDjjYjHq+pd8A3EuM9yZ6nX4_Jg@mail.gmail.com>
Subject: Re: [PATCH v4] drm: shmobile: Fix white screen after resume when LCDC
 is stopped
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: "laurent.pinchart" <laurent.pinchart@ideasonboard.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,


On Mon, Nov 30, 2026 at 7:34=E2=80=AFPM Biju Das <biju.das.jz@bp.renesas.co=
m> wrote:
>
> Hi All,
>
> > -----Original Message-----
> > From: phucduc.bui@gmail.com <phucduc.bui@gmail.com>
> > Sent: 07 July 2026 10:30
> > Subject: [PATCH v4] drm: shmobile: Fix white screen after resume when L=
CDC is stopped
> >
> > From: bui duc phuc <phucduc.bui@gmail.com>
> >
> > The LCDC on R8A7740 may show a completely white screen after resuming f=
rom suspend (s2idle or s2ram).
> >
> > After resume, both Set A and Set B registers are reset to 0. As the Fra=
me End interrupt is not
> > generated while the controller is stopped (DO=3D0), the hardware regist=
er switching mechanism is not
> > triggered.
> > Consequently, Set A remains at 0x00000000 even though a valid Start Add=
ress is written to Set B,
> > resulting in a white screen.
> >
> > This is a timing-dependent race condition. In some configurations, debu=
g options slow down the resume
> > path enough for a Frame End interrupt to occur, which can mask the issu=
e.
> >
> > Fix this by priming both register sets with the Start Address while the=
 controller is stopped,
> > ensuring a valid base address is available immediately after resume.
> >
> > Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
> > Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> > Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> > ---
> >
> > Note:
> > It was originally posted in March and has already received both Reviewe=
d-by and Tested-by tags. I'm
> > resending it to bring it back to attention in case it was overlooked.
> >
> > Changes in v4:
> >  - No functional changes.
> >  - Resend.
>
> Applied to next.
>
> Cheers,
> Biju


Yesterday, while checking my emails on my phone, I accidentally tapped the
wrong icon, which triggered a notification email to everyone.

Sorry for the confusion, and thanks for applying the patch!

Best regards,
Phuc
