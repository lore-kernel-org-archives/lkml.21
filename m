Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416759;
	b=xmcGUOHS5SYs+5OOm/9lvoyYfOnyvU3IE/UANIV0ShpmbfcPolCmcW54TSU0fJdNNJit
	 XmFDUT8O1304oTsqPR1wulT6XfUWpkvHCeZoEpL4wI3zP+2IHkYZbFPnTaNwXo6REa9Xr
	 YjcYyarmEcn3B+4pcQ537LEzFz4t4LZSTgdV8MvS2AKRNC1usv7XY8dAOgj5xdyIWxW+b
	 vsgoQQRRwQAEiHWErdjlG8rKyGWXyfK2C3Ana9yaChKn7OJZqhYnRgx5WXX4LeAJBxsi5
	 x7xlaXWad8Y2CFr++iX2/NDqKLTrHa+NAfE2DaacT23zAElqPg4k2OHAJo0zCooiHwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RR6vuUGDSzT2YkKtndrwnaHuWHnWza8e4fID3SpsNkw=;
	b=AXpz3CeYQ8OYJMf34l2GfNSpxBgLMjR9CijkU8Vc38xSlr9ajkk/nvPkUoAN6i/oPNCN
	 v4YfyqPkF06k8KzsQB1V2WMel/Wn7ZOPrNxVBit6lp3m1ozkUKi5vjon8uYJeRLRltx7n
	 eOugIY49hZR1sDR1XBHYH+kiyfktDGBBk38oJQViPN7dLxnwyBRe+2rzFX/Z8q0LBsIQx
	 8RkMdZjmhKbkjVg1TJixfRJCtisTcsxXjP253A3OCZLvfAP4VUI9HcQKWbLw+Hnx3PTA3
	 6Bw47/43k30Dh6z/iF864ZzINz3nSuPpGBYq12kf1Rv/XBjFWVz3tcF5qO4tplX/DKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1chl0mE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F97606A6AE
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F97606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1chl0mE
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so4164128c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:25:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797416758; cv=none;
        d=google.com; s=arc-20260327;
        b=Eqy38ZblFNyds073vWdzpG3pjCQF4Hz24dp68dv4j6K/inifKJHnQ1K/1fkDDmiWnC
         Sqg/wcQSjDVSzTPTaUjh7wWVZknqW2Pdgzn1cg6WWOgIBR9E2pmtAS7zUhKSLBIsf/uJ
         IGeaKv2Sztyjfpzccmb0GYc8khxBbKDaLnSEg01wmRl7IXj2JbF0dm1qDMc3KM/zCOnG
         QyACWrwEmLlhra48plkEbh0zkJBv+AFo35r26CwJHlXfOOJkNI5tTu0b/9jJ4BAe0EI9
         SHuQvdKSUeHKQyEqsRbk3W0K5eSg9magkk1orRcrlP2szLME0QWiOI4fSqVbZMeLDIdp
         L6JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RR6vuUGDSzT2YkKtndrwnaHuWHnWza8e4fID3SpsNkw=;
        fh=19clsovNor2eabxbgAYVR9pD8FahF1bGngcwV3TW8rY=;
        b=SuOfzs+ob1WXMG7gMhSIupEJsqkHjvbd2+OuE/hdc9zB+fcJfrsswrnWU8hWROEab3
         fvf/w70CL7TyuCg++YpG1af2t/82UbZkiP90wlbxuheOGa+Oydss1zBOfM0G6x2PPvpd
         BK3iYoinoooYbJRqUl+QrVBntbwFaBUomUq7/p7fst1bvewZpxS6ZeEjlOCGMP414QzP
         eD6kZpXAKPRLfj4vgHCsQtUKr/5hHhtHDG3W7dude1AKQnlx6XOiJQRUr/upmQk3aeVC
         l4IhXMRc6Bfy1pequbel+WRJ1d0AjJs9eEaYSi6cSfoIhcODgRWls1SW69JGzYLAW0gv
         eNCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416758; x=1798021558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RR6vuUGDSzT2YkKtndrwnaHuWHnWza8e4fID3SpsNkw=;
        b=u1chl0mEMf68j+bGeKF9qVZT8Pz3zKfS7GToPE608MWI/v+fHHoB+KIlMUAzZXiwvm
         XBRJMYApqgAfz0z5IptXN/uXRRqSmcbbEL1gnodGTEvZFpge77i8kz7c9avhIwUKuQGS
         wKn0zNPaEVjFbwMOKu1XX8ugoFd7q1w0G6cuADrc83YdkXken7oBBQXPn2fhNvT3r0BL
         V8CO3UAVv5keRKu+JgLT7K2fnTF7QVqFgp770BUXFfgFlOeCoSbKYkVEqlYGmbEczs7j
         MqIA/Cy8h+NYlagHKRZish9WZQvV688LgYbo/NejtFO3LLxn6Q03qPzpzh4swqgkBpIM
         5E5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416758; x=1798021558;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RR6vuUGDSzT2YkKtndrwnaHuWHnWza8e4fID3SpsNkw=;
        b=P51lWjO2sdQWLZudHgAp8bexX8Xgo6l0jMi8C6B5BKkxm5Pl4bbkMvS0qWqg4LEJyp
         Tejzw/2njAFj1t5XbaISY7Sj/WYK6JEIa6y6aJFf+L79W1fy+wKnMv2wfbnUax9QIQ2L
         s0VP+Jvpr9lzvsoQrdnxYDg4dFTT4Aqp2La0XC6QFiNB4V6Mf0d0SfQCflI4j0K16BrP
         pqVFmljCuFpcutr4ylwWk0ioX6t8jgBKNbTwaH52jMb93iGvEJXx9F7KApL6M/fSZbuO
         uYD1qUOfGxCTjDZOcUWX6My2FPzWtxjTJe//EOADvER2vLscYQCMX3hdVQtz4iN7nUfn
         K6nw==
X-Forwarded-Encrypted: i=1; AL+hErHkB2Sj+NLq5cYWjO/2lcTS/7Zp7YU+eUUFgEVb1+N3N3HnthzxSUtLUhHsVqSVe9Gbgu9oNdMJxzqWf7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH05r0/PENdExYU3r8rlmK0ZLFKoqckmwcvwFz3tTPMuck3kQ76
	lrLjvumHcb8d5Zrn27ra0Ovy6Eaa9sKm34AuwiFm5DsoBudvNDO1aaiJ3l/io75qbfYqgYJmxof
	zL1KTNe6PM005lddFO/852DSzx/Gga00=
X-Gm-Gg: AZFdTZeuZjZXQIFllJjtYbycpkfJAoYXiBsWzhGZ0vXQoANhlrrphnCxjjUAwJrEWrM
	E98qCB98mum9cBnMKNjkWsvLytP/HBRL9W8z4AsXyCbeabeiCLngynvmJd4nO5BWPiPNhMVd8Q/
	znE89P388M/j+SDGRUNY/jNI4fetihjVJ2aVUUyrnbABSrD09uMnlIeuKReCv+zrN/ivjF9RZoA
	OZVdquPwhkJ/EjtcSK1WLFYhnf6UH+qz3jNsBErAT8ha8jtMNzZvKs0xX4hHWUcYQo9HvIUqeTi
	4kCZJ72+hYUT/Fc7a1gnjBN9wKFNgHwgqLUXmi85eFGc6oaCqABzSgF5Gmfryhjf9nx7CX1QpVv
	pCPnfHquMcCrw63ZEYI/VrV2VlGmdSyMLxXD2y6LWozsXwiUssaD0b/nNAb3BJ3ZJQJpsQhNYqC
	lVb12zyKA7vD/Npf7c6Qd87e87LMd+7KslIj4WEkAgKWgw3zVieAqObK3HQP6U2vpcnw0O/uzu
X-Received: by 2002:a05:693c:69c3:b0:386:da66:671f with SMTP id
 5a478bee46e88-38a577f2cd5mr1687452eec.28.1797416758032; Wed, 16 Dec 2026
 02:25:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261006153619.304520-1-clamor95@gmail.com> <20261006153619.304520-2-clamor95@gmail.com>
 <20261120213147.GA2510168@killaraus.ideasonboard.com> <CAPVz0n3-+m6ke=RmjWtTtDChBi6n695ndYsyQ7XN4WwNQtQUtw@mail.gmail.com>
In-Reply-To: <CAPVz0n3-+m6ke=RmjWtTtDChBi6n695ndYsyQ7XN4WwNQtQUtw@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 16 Dec 2026 12:25:46 +0200
X-Gm-Features: Aa3M54oaC1cqRFcewmq7nu7-oQjMAm0ugN9Xu2LIf66IA2eBMRZVsJexQtZyoYo
Message-ID: <CAPVz0n3OaCKzgkARyE8GnC5eMCu4BohWhsePhFKQc2LX9JWwJQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/1] media: i2c: mt9m114: Add get_fwnode_pad operation
 for IFP
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 21 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 08:0=
1 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> =D0=BF=D1=82, 20 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 23=
:31 Laurent Pinchart
> <laurent.pinchart@ideasonboard.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > On Tue, Oct 06, 2026 at 06:36:19PM +0300, Svyatoslav Ryhel wrote:
> > > Currently, the driver's binding exposes only one endpoint, which maps=
 to
> > > the IFP subdevice's SOURCE pad. This configuration causes failures fo=
r
> > > many devices using this camera because both the DT binding and the
> > > one-to-one pad mapping logic map the endpoint to the wrong pad. Fix t=
his
> > > by implementing the get_fwnode_pad operation for the IFP, which corre=
ctly
> > > matches the endpoint to the corresponding IFP pad.
> >
> > The discussion in the review of v1 died out after my last reply. Let's
> > continue it there.
> >
> > https://lore.kernel.org/linux-media/20260721103845.GJ50424@killaraus.id=
easonboard.com/
> >
>
> Yes, sure. Mt9m114 has only one fw endpoint which co-responds to pad 0
> of IFP, pad 0 of IFP is sink. Implementing get_fwnode_pad() allows to
> map endpoint to source pad (pad 1), the sink pad is linked to PA
> internally.
>
> > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > ---
> > >  drivers/media/i2c/mt9m114.c | 39 +++++++++++++++++++++++++++--------=
--
> > >  1 file changed, 29 insertions(+), 10 deletions(-)
> > >
> > > diff --git a/drivers/media/i2c/mt9m114.c b/drivers/media/i2c/mt9m114.=
c
> > > index c6c950d5c8f3d..583cf47aa652e 100644
> > > --- a/drivers/media/i2c/mt9m114.c
> > > +++ b/drivers/media/i2c/mt9m114.c
> > > @@ -9,6 +9,7 @@
> > >   * itself based on work from Andrew Chew <achew@nvidia.com>.
> > >   */
> > >
> > > +#include <linux/cleanup.h>
> > >  #include <linux/clk.h>
> > >  #include <linux/delay.h>
> > >  #include <linux/errno.h>
> > > @@ -1019,14 +1020,6 @@ static int mt9m114_stop_streaming(struct mt9m1=
14 *sensor)
> > >       return ret;
> > >  }
> > >
> > > -/* -----------------------------------------------------------------=
------------
> > > - * Common Subdev Operations
> > > - */
> > > -
> > > -static const struct media_entity_operations mt9m114_entity_ops =3D {
> > > -     .link_validate =3D v4l2_subdev_link_validate,
> > > -};
> > > -
> > >  /* -----------------------------------------------------------------=
------------
> > >   * Pixel Array Control Operations
> > >   */
> > > @@ -1383,6 +1376,10 @@ static const struct v4l2_subdev_internal_ops m=
t9m114_pa_internal_ops =3D {
> > >       .init_state =3D mt9m114_pa_init_state,
> > >  };
> > >
> > > +static const struct media_entity_operations mt9m114_pa_entity_ops =
=3D {
> > > +     .link_validate =3D v4l2_subdev_link_validate,
> > > +};
> > > +
> > >  static int mt9m114_pa_init(struct mt9m114 *sensor)
> > >  {
> > >       struct v4l2_ctrl_handler *hdl =3D &sensor->pa.hdl;
> > > @@ -1405,7 +1402,7 @@ static int mt9m114_pa_init(struct mt9m114 *sens=
or)
> > >
> > >       /* Initialize the media entity. */
> > >       sd->entity.function =3D MEDIA_ENT_F_CAM_SENSOR;
> > > -     sd->entity.ops =3D &mt9m114_entity_ops;
> > > +     sd->entity.ops =3D &mt9m114_pa_entity_ops;
> > >       pads[0].flags =3D MEDIA_PAD_FL_SOURCE;
> > >       ret =3D media_entity_pads_init(&sd->entity, 1, pads);
> > >       if (ret < 0)
> > > @@ -2097,6 +2094,23 @@ static int mt9m114_ifp_registered(struct v4l2_=
subdev *sd)
> > >       return 0;
> > >  }
> > >
> > > +/*
> > > + * The IFP has only one fwnode endpoint, which corresponds to the pa=
d
> > > + * linked to the PA (PA SINK), while it should be the SOURCE for the
> > > + * next media device in the pipe.
> > > + */
> > > +static int mt9m114_ifp_get_fwnode_pad(struct media_entity *entity,
> > > +                                   struct fwnode_endpoint *endpoint)
> > > +{
> > > +     struct v4l2_subdev *sd =3D media_entity_to_v4l2_subdev(entity);
> > > +     struct mt9m114 *sensor =3D ifp_to_mt9m114(sd);
> > > +     struct fwnode_handle *fwnode =3D dev_fwnode(&sensor->client->de=
v);
> > > +     struct fwnode_handle *ifp_ep __free(fwnode_handle) =3D
> > > +             fwnode_graph_get_next_endpoint(fwnode, NULL);
> > > +
> > > +     return endpoint->local_fwnode =3D=3D ifp_ep ? 1 : -ENXIO;
> > > +}
> > > +
> > >  static const struct v4l2_subdev_video_ops mt9m114_ifp_video_ops =3D =
{
> > >       .s_stream =3D mt9m114_ifp_s_stream,
> > >  };
> > > @@ -2124,6 +2138,11 @@ static const struct v4l2_subdev_internal_ops m=
t9m114_ifp_internal_ops =3D {
> > >       .unregistered =3D mt9m114_ifp_unregistered,
> > >  };
> > >
> > > +static const struct media_entity_operations mt9m114_ifp_entity_ops =
=3D {
> > > +     .link_validate =3D v4l2_subdev_link_validate,
> > > +     .get_fwnode_pad =3D mt9m114_ifp_get_fwnode_pad,
> > > +};
> > > +
> > >  static int mt9m114_ifp_init(struct mt9m114 *sensor)
> > >  {
> > >       struct v4l2_subdev *sd =3D &sensor->ifp.sd;
> > > @@ -2141,7 +2160,7 @@ static int mt9m114_ifp_init(struct mt9m114 *sen=
sor)
> > >
> > >       /* Initialize the media entity. */
> > >       sd->entity.function =3D MEDIA_ENT_F_PROC_VIDEO_ISP;
> > > -     sd->entity.ops =3D &mt9m114_entity_ops;
> > > +     sd->entity.ops =3D &mt9m114_ifp_entity_ops;
> > >       pads[0].flags =3D MEDIA_PAD_FL_SINK;
> > >       pads[1].flags =3D MEDIA_PAD_FL_SOURCE;
> > >       ret =3D media_entity_pads_init(&sd->entity, 2, pads);
> > > --
> > > 2.53.0
> > >
> >
> > --
> > Regards,
> >
> > Laurent Pinchart

Hello there!

If everyone is fine with this change and has no comments, may it be
applied? Thank you!
