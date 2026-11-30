Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796048215;
	b=zq9Kn5GIw0rx066qDZprPtmL3Wy+mQ2seyodNMN45j6iKdCY3baWM1SPYHW289zijmc6
	 kDwmQ+ztUX5JuocsBm9MDW24GYEQs8mT+TIlqFO75f0yxLPLXFglcDOwGiJvJ49CtSbZS
	 lRE+R7LhDciuKBoZn+mgVGEnah4BoC+YqjhnH1vnEytjFs/X9xixOaxZDRxwKWKt6gUAa
	 G5P6zQxldKhr5Ho1oy99SiKIl8Lb3Ecsu5e7yuTB379k7Pe9VDioL27KibM+AKJFKeH0V
	 jGf2jPP3OkFtGCoqZrJpkd/GBQD9oIFmUOzBUxMjTQYA23jbxIaIefSUottupInEczg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
	b=IeuXD8fEUNegJ3kEpkTbap8yNnkJ1b7oVkJsG/nIIeLOxPi7xQt4WVzHvhsu2Ge3oLMR
	 WYhmbf6mhOeekwszW6G02ijhWdepGyqk3+m4kNLSwSoqqSLZrq4qKMmoKs60ilaKkbsPB
	 nR/XYKwrt+bivHHHzNhZLp3/qJDbqm2vwKDGor5sJ+YBuC9EXR5vZl7qMd5hAbnXeEvka
	 viieMvck3nFg6HZzN53YAUztJgIuwSnwAAdJ/BizYySzhrDeyKfrWd751FGDGNSbHYgX4
	 63IrxPLwZkvIhYSZaNtJfIRZKs+OIH6CjKHfiyjHsGls6ZtsN+afvOSzC+IN/Mwuyfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=JH9hPZmz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F17C606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F17C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=JH9hPZmz
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ad099391dso4917013eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:16:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796048213; cv=none;
        d=google.com; s=arc-20260327;
        b=NazqZT8asJSaGuhg4jl+YSMwWV3tpOsWHQTYsDwIMinyGJlUpAwmsWS4UejzvEBAui
         Qtf+BBdg4PqW/cmTyD0H0PJOyqJlR2jBYfZcluXlA/ss2UFW0xmKjGfjAJhzx6LqTWLi
         SoPLEy9zXbe7E7xxTHi6V0UqfsRmSUKLxzVOldKXFjUwIaV61Y3WcmJrG1Ki5YJK7SQC
         NZ97shjuJCq/vUgwzBQ1T2KCPKH/8P/aUk8B24pe2XrdM7u1fXy8W4RJhbOI1rcLHimQ
         qPHDCzAuNT1Hj1fLabgm3fNZ5fT+I5Y6gL3VR/wezHZbNCxUNSVWOMgiLLIh0lbpK8Wu
         wcAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
        fh=tAkxPW1vo17zL5O0+0R5gB56g5p0va0Ig00C+UUhA94=;
        b=ew/EyRjaqI6CxFl09Chr9Vbmrhzu7x8OLbdyXEscqF1e8aFBiRrctQOykHUMSaMdus
         fQt+c3qvTYUGkCk0G9nu0kZEkHBwAnmVIoc7fDnCZk7GF9n28lEhCBAL0yP3jS7KA6Rd
         GOJGH5X5Bj/vrXf252si4Cucxkr23vAYu33H0oxaFcG4DWGSfPeRoCQYss5hpuggjp3v
         y/hbh022Rq+qUUz99cnI5fyFVfDTy1gpqoLCIsLqNlJa7zUo7GLOr4Gs/n/XHy5vgiJ6
         mPR5tufXrf50YTfQzp3FOOMD7RwHqxz6HOjXe19F9cb1FudJ3k1ZW/9FWgA6SAGhDbQV
         ey0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796048213; x=1796653013; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
        b=JH9hPZmzDX9fx4BoICT+nREDgRoRnexxSoC/u9BiK7EPA7HAvMXzmSRCBJcYQFTkNH
         a2ryyp5R7zkX1mQoppxBD/eT05zIdUX5TtjvI4VcBhlqL/adPn0aZKFyxn4G2kjlRmyn
         XhYy+fCp6j4qxwcMHmov1jNiy3PZ0ki4XNzvKa0qwLPCoVAxmwLr0G3Cpn2sTgUENht5
         oE6xzMdnJFGA2IpFp4atchOgNoBJCZgOXuwO+02FrwuiO2ufUk0jbr4ggSa0Jq/nDN+5
         Gv8xZUcx+V9lrCK2tW2s9QWGF1f6CVRvDkSNFfyjlEsRhps1qS31ec23o1Vk1uXjrX5a
         ls5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048213; x=1796653013;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
        b=m82Lpb2d4ZXYpXH+I66pBiGKljIEuC8iI7H0gVfmHUXj+10ySlUHwCeyo3A+syOpzU
         s5JcEIinXyOlc1jj0/e3Keen0BZl8jTcqpmo52Zerh58MbPwhHbKuLDQakIPaup/5Gxx
         yxsbunBwvLtclHfX0e9rklPZNNBzl8Bqnvf3mCG+AbiTj9MmAOUXIaZGjTdQJ0h/QwWf
         gsotgBy5ZpAGF5EQR7eRqEdMaWxcwoWurFG87s/4F/6z2H8twAlE40uKJwxVk62Gzzzk
         TU26ezoUd/FyydGsuSisA3x7jHhXIIgClcdPgPgultUHjcLwLPsK1KSpoUkXqg86hM/q
         j0yA==
X-Forwarded-Encrypted: i=1; AL+hErH4fQufMObD9xKoHMwT0zNtyktc1OT03Inl0cAkl6fwYJrpkDNPlcB/Lbxp+VjDSIft3ac17LTy+slyah8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8T9k2pI6bvvsnsmBiRtbV14mPtL7/+Y3h0HNl85BgmoowcNL5f
	thRiG2Qd/b5oINrjWabt5lr9DF43hMnRdEHup9Vg4rWDDnpfLjfMGqgkyplfZRUFjKYV2ejSiNv
	XvHD1IRcDBPSDug3F8kZAHRgIptYR7GKciAqW7IH9jw==
X-Gm-Gg: AZFdTZfS0lbIWyyTk286tlZ2xIjcairrp/gROkinHsDOXVz2N5G/doOm2Tzl+o/8hiE
	9UMSlFdFjmMUpC7wax4aXGoGd2Wy7+eXmioujIQwV5oXdO29RDsXoKOqBmAAYnb+VGsexqg/O9l
	2/uNZTdJj+SncDqfKMyu/GbKW1s5lKWeJ9bdAg3ax8ibuxxt98uSuP0CqVQcv48d7xj9C24ZUr4
	MAwWuy7ypdba+7MF1u3Pf9XZdITz4VonlhOsgtFmz2a96R4z/lTr5Sq3BF5sgiyLBlULfBmG96V
	WP7UArgg+IoJMHMfPmc0JWOxtMJff0DtoqjW3Mbog3diPiVrxuWsXTf1tS7FryUD7p+4LH/MKz0
	TNRtTEFSnyonTKcCXDM0nCZ9eEpE1C9In76STlF70TSpG2FrtCsexDL8NLJvgqW6slwukzxamfb
	wlVIDYcHotPYhEa5wLazN8NJ4g3jtR1f3berm/lbrVdYvExb0C/BVSag==
X-Received: by 2002:a05:6820:c7d1:b0:716:d143:4692 with SMTP id
 006d021491bc7-71b39478890mr21665875eaf.33.1796048213281; Mon, 30 Nov 2026
 06:16:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com>
 <20261029-media-starvis2-v7-2-b33a1332fdfc@raspberrypi.com> <20261130024407.GC4286@killaraus.ideasonboard.com>
In-Reply-To: <20261130024407.GC4286@killaraus.ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 14:16:37 +0000
X-Gm-Features: Aa3M54o1BHSVkDAArTleQK0XDUm2lFzKtc7Ck85Mpg8MMvDxEBAjFpu7O_9WE-E
Message-ID: <CAPY8ntC=fkPetn7DTzCt1LSwWV6ub_CA5++go3rZAxCUfM30Lg@mail.gmail.com>
Subject: Re: [PATCH v7 02/18] media: sony-starvis2: Reorder link frequencies
 to remove lookup
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexander Shiyan <eagle.alexander923@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 02:44, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Oct 29, 2026 at 02:18:23PM +0000, Dave Stevenson wrote:
> > link_freqs_reg_value is table that just reverses the order of the
> > link frequency enum.
> >
> > Reverse the order of the link frequencies so that the table is
> > redundant, and remove it.
> >
> > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > ---
> >  drivers/media/i2c/sony-starvis2.c | 31 ++++++++++---------------------
> >  1 file changed, 10 insertions(+), 21 deletions(-)
> >
> > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> > index e62cde583324..134fececac5c 100644
> > --- a/drivers/media/i2c/sony-starvis2.c
> > +++ b/drivers/media/i2c/sony-starvis2.c
> > @@ -187,25 +187,14 @@ enum starvis2_lanemode {
> >
> >  /* Link frequency setup (DDR: lane rate = 2 x link freq) */
> >  enum {
> > -     STARVIS2_LINK_FREQ_297MHZ,
> > -     STARVIS2_LINK_FREQ_360MHZ,
> > -     STARVIS2_LINK_FREQ_445MHZ,
> > -     STARVIS2_LINK_FREQ_594MHZ,
> > -     STARVIS2_LINK_FREQ_720MHZ,
> > -     STARVIS2_LINK_FREQ_891MHZ,
> > -     STARVIS2_LINK_FREQ_1039MHZ,
> > -     STARVIS2_LINK_FREQ_1188MHZ,
> > -};
> > -
> > -static const u8 link_freqs_reg_value[] = {
> > -     [STARVIS2_LINK_FREQ_297MHZ]  = 0x07,
> > -     [STARVIS2_LINK_FREQ_360MHZ]  = 0x06,
> > -     [STARVIS2_LINK_FREQ_445MHZ]  = 0x05,
> > -     [STARVIS2_LINK_FREQ_594MHZ]  = 0x04,
> > -     [STARVIS2_LINK_FREQ_720MHZ]  = 0x03,
> > -     [STARVIS2_LINK_FREQ_891MHZ]  = 0x02,
> > -     [STARVIS2_LINK_FREQ_1039MHZ] = 0x01,
> > -     [STARVIS2_LINK_FREQ_1188MHZ] = 0x00,
> > +     STARVIS2_LINK_FREQ_1188MHZ = 0x00,
> > +     STARVIS2_LINK_FREQ_1039MHZ = 0x01,
> > +     STARVIS2_LINK_FREQ_891MHZ = 0x02,
> > +     STARVIS2_LINK_FREQ_720MHZ = 0x03,
> > +     STARVIS2_LINK_FREQ_594MHZ = 0x04,
> > +     STARVIS2_LINK_FREQ_445MHZ = 0x05,
> > +     STARVIS2_LINK_FREQ_360MHZ = 0x06,
> > +     STARVIS2_LINK_FREQ_297MHZ = 0x07,
> >  };
> >
> >  static const u64 link_freqs[] = {
> > @@ -914,7 +903,7 @@ static int starvis2_write_common(struct starvis2 *starvis2)
> >       cci_write(starvis2->cci, STARVIS2_REG_INCK_SEL, starvis2->inck_sel_val,
> >                 &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_DATARATE_SEL,
> > -               link_freqs_reg_value[__ffs(starvis2->link_freq_bitmap)],
> > +               __fls(starvis2->link_freq_bitmap),
> >                 &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_LANEMODE, starvis2->lane_mode,
> >                 &ret);
> > @@ -1177,7 +1166,7 @@ static int starvis2_init_controls(struct starvis2 *starvis2)
> >  {
> >       struct v4l2_ctrl_handler *ctrl_hdlr;
> >       const u32 hmax_4lane =
> > -                     min_hmax_4lane[__ffs(starvis2->link_freq_bitmap)];
> > +                     min_hmax_4lane[__fls(starvis2->link_freq_bitmap)];
> >       const u32 lane_scale =
> >                       starvis2->lane_mode == STARVIS2_LANEMODE_2L ? 2 : 1;
> >       struct i2c_client *client = v4l2_get_subdevdata(&starvis2->sd);
>
> As far as I understand, the driver hardcodes usage of the lowest link
> frequency. The LINK_FREQ control is initialized with
>
>         link_freq = v4l2_ctrl_new_int_menu(ctrl_hdlr, &starvis2_ctrl_ops,
>                                            V4L2_CID_LINK_FREQ,
>                                            ARRAY_SIZE(link_freqs) - 1,
>                                            __ffs(starvis2->link_freq_bitmap),
>                                            link_freqs);
>
> which I think should also be updated, otherwise the control will report
> the highest frequency.

Potentially, but rendered irrelevant by patch 6 "media: sony-starvis2:
Allow runtime control of link frequency" which removes this hard
coding of which link frequency is chosen.

> A side effect of this patch is that it reverses the order of link
> frequencies exposed to userspace in the LINK_FREQ control, from highest
> to lowest. The order isn't defined in the V4L2 specification, but I
> wonder if it could cause breakages in userspace.

V4L2_CID_LINK_FREQ is defined as a read-only control at this point, so
what is userspace going to do with it at all?

The likely only consumer that is going to do anything with it is the
CSI2 receiver, and that will just read the menu entry indicated by the
current val.

  Dave

> --
> Regards,
>
> Laurent Pinchart
