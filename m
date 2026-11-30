Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056724;
	b=UuZZ3ob1Bvyv219qzvc6VeXi31Xdm/+UzSoBImmRTz0B9pff0JwfCkQTojr/o0mK6UOc
	 l8tYjsbRxm40ArMWIu+a2fKqaz2AlkKvg/IRL3O3fcLIOAXi9qO1Xnu6BjiH1samdXmhr
	 ihoH9s2WPftEz1Qr41snDIX6ooWZFLpmlhQi9tSC6gGhYqpiDnFrilihyFoHAxBtjyyY0
	 QzcCCR4SYgm/uvLuyMmndkpPqQXjwSa4ctLnO97h/ZdycXEcJqpw/yQk5hzHnRRS4Orp/
	 8rveyaTKwgFdqi3HKMCdbF2wFsP0jWPKK9hIksb9wj2nq9GWlGaniGZXYPylfm4VDPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
	b=3KvM/MLkSbuGRnwpAy+vv7YINGwRZvBo750SCxfT1/PfsbD56YzArvmUjT1ZevesmZWY
	 TKYpu7fI2Ji37unGErjq7A4nCMOHSEz99TQwtc6b/r9pJPp1VRcJC8lRFWigwW7Ec6UJj
	 1AN3DJMdzzfY29GgnQrVXTgv/05yvnhNI/Z6VYUJYOIJ8H8PamYEswMyAFiTQXcCc14it
	 1uHcf9KrjAtH34jFTq79ecig//WLtMH6DWob3y+H9hpZgSQnxQVfpeczt9muoug0fTb1B
	 imD+tJXRsdPB1dJHMERooOzrtIK1ycLSVq8lBBeD/mKR8VjLfKCcMc9vVJloTTNT7GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=MNUUMdgf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A8D606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A8D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=MNUUMdgf
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-499f20c7054so5598394fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796056722; cv=none;
        d=google.com; s=arc-20260327;
        b=Lvsv7wtk9sdS2yhJsLmIgfp2Wf3JAE0sXae8HZoeN5WboWfbrx02ZtHS840jST5l2S
         BNcm15MFUHN7n+Bxo91Vfp3izkKQTASl3cMDsSFK7rYi5zJ+It4jL367luRLaBdDvMhR
         hTW5n5cJibl0puJ+Behd8gW/347ydrNsiBTBdPLzHqOVXIvVNEsK98Ff1ySFoqiY2Vx5
         4cJ4K+RNrdlgbZvFxu5tEr3Cty+4XYp3ie5KGZ8TRYkXjZhK6SsmIAa1cow6jrZiPmgK
         kJjmARWCjMNxplO8vanaKTq64nn1dxypg/06Eq2K5J7pRA3XfIAopwtOPjLoTnzMV8lr
         jkvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
        fh=b+D69xK+QiIDO3H/BvODJJQGPnMJAs4xwbh8Rku0kW4=;
        b=dYGANl8zz3BMxYHXwevQCeQ6kOecuBstlCs6du8aJVY0axxk+Eo/6IUMNCgXcAEvLW
         34ei8O/shtQIbPqO4zHLaNlA+psLq54msCeXGvdp+yKM482TGYeVIuLGLXBDqRMo4U6f
         iQ86tnvSKRo9M150OKN249rRqPnsEHgWDZYxjdWrobB+Ujbhdr+7sCHD2kqQVMIpgKZu
         kn9RwuSo7giaP3Nv482EF3Gc5GXnX5mgKHdRdSsRT1SAZhB/kownlFm8noDxBIYs1KXV
         aDeyAgr13iECmCtIAm3HnkedSbX9Asr380e7tmFJfvErcqxHY6OixGRqkoGLIikmEhj1
         8yCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796056722; x=1796661522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
        b=MNUUMdgfpdbOccUowi+g6SdliMEQHiaye4Kmo6rcmdXanrbZ8+vQuXyU8zYI3/gdIo
         8E1SVh/lpujODovRHTlQ8SNE7JAhYAh9ixf8GTj4mDkYCup+FBGxM+0go/lKONechG9j
         IWu5exhUoAJ2yF6v5OaJ+j9m6pdwyRPDjm6fx0HiMter+KNqG4WEyBMRJH6bYgk7VDqF
         7+X8/HM2KW/YKx7vziwibN2YQBxDm9SHooFzB5XD3qAO1Axe9rfLQSZ7g2OY3wlQ6xuL
         +n1/9IP/EI2oNHOE5tDI5RwGdaOnq/bwXDIghd+xdaZKfFxurMKgZqoc4QuBylmYepQv
         DUxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056722; x=1796661522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
        b=qqAlU9mQqEKZF7UxGpB3XPTZsr0GUdLFnGb4MC7LZcw3Y9FzSz5HW6QP+pqrWuBAcE
         qJNwMnZQkfKbn5A8U8KpRIP1HVVVXQcbgm624PUm/7niN49LPIyNYX2Z7+DpaL8/pRo/
         wWz1xdZQlHwdaK41wgo+mLBgQdTnLfcK2Vv1fguJSZEypC/cIHOAjSvZ4nZOmuj7jHbE
         P6iSKHw1JJYp3uH6kTXFGlvgGxcUO40EUfRgk9qIvnKki4slQmnO3VMt/BEuhNdF0Li2
         Q5aKvVqq0qDo9i5CZ92WHq65bI01jqhP7+myo0QH79+L5wnKICHVm/CSntAUS2Dt7m2s
         DTaA==
X-Forwarded-Encrypted: i=1; AL+hErGyey6hi9P9jz7Wkvg9C+VOSdIffPo4pHXDkNm7Guxj24w4XfAMJvwA98oDDfrrh7FbM0CIV4NSjk2RVQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+l1GawBqAKRrFHTkAzvtmPnGFBb/EOBwneTAsaFKpaU3dz8uNy
	/LwjmbuDlbblzYl51zFoeWhKirWydy8UFcDJXiIwa0pQo1PL+JVyt2OHfvUYFwgWaWIqx7odJ8O
	vsr104t1F6N934jsK5GHXb5rhsQB/HbbOQbL+su8nqQ==
X-Gm-Gg: AZFdTZe/XE4wkbnyI2PoGcl4zru3+iKmpX60xsgddh/XoS+cPtB7OwBsOBu73DIH2lJ
	8jDGvHKqYypxPnPxG50Hwb/3WBzOS3honHxg1lmW6pCo2r3v9cxgKQJkHhXk83tZxNsQhLB7/Wg
	/fmcX0cyVpXWPNRC5c3h+e+ilspUXWrgvWLFf/4PjEZrSvZ3x3/lSGiE6m6rbn+a4mUqv7rnRzV
	tqkWfFddAfYt2VH/rf2yfKS+NnMIsyvwnqN8oK3fCJdNNWqNKLYllfBcfKoKyl/8RnsTl8yTlrO
	dPaWnXFM+paxDvz0/3HCO4RAHk5CtgQqafk1t0R2YTb3Rk4SgPjrrZdCtw0xgRbLa8cyAaHowA0
	x/XSt+tpwlo05ET3+B4/dTbEqXGuTwxA50+JQ33RFnvsr9bEak8xqcfOWPnbtpE4SALdpdzxVX2
	3TjhA4+6e0600BGnkxLg20sauFjeEjqlHBOf0yrT2Z7GEt9rQS7ThLAw==
X-Received: by 2002:a05:6870:961e:b0:4a7:c737:5a13 with SMTP id
 586e51a60fabf-4bc7bea3541mr32153226fac.4.1796056722618; Mon, 30 Nov 2026
 08:38:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260922-sensors_pm-v1-1-05adf2098b5e@adishatz.org>
 <arNzDkG8JmIWedwF@kekkonen.localdomain> <179014670130.2497080.16248724869350735374@ping.linuxembedded.co.uk>
 <arZX1fhR_hvg0nfM@kekkonen.localdomain> <7e748fc5-43d1-4200-9ad4-45d43d659e47@adishatz.org>
 <awm-4sz5H2NAcXsj@kekkonen.localdomain>
In-Reply-To: <awm-4sz5H2NAcXsj@kekkonen.localdomain>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 16:38:26 +0000
X-Gm-Features: Aa3M54ptvJbT8ISvbQRX5YeQ9QSqBlgV4DCIrTPfhsE2qdh34laVxS-goJ8eBOQ
Message-ID: <CAPY8ntCb21q85iGgjemUJnHbKkjWvhMraweaUHiKzEWoxW+kAg@mail.gmail.com>
Subject: Re: [PATCH] media: v4l2-async: link ancillary device runtime PM to
 the sensor's
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: =?UTF-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Hans Verkuil <hans@jjverkuil.nl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sakari and others.

On Fri, 27 Nov 2026 at 17:33, Sakari Ailus <sakari.ailus@linux.intel.com> w=
rote:
>
> Hi C=C3=A9dric,
>
> On Thu, Nov 26, 2026 at 07:23:32AM +0100, C=C3=A9dric Bellegarde wrote:
> > Hello,
> >
> > Le 25/09/2026 =C3=A0 13:15, Sakari Ailus a =C3=A9crit :
> > > Hi Kieran,
> > >
> > > On Wed, Sep 23, 2026 at 07:58:21AM +0100, Kieran Bingham wrote:
> > > > Quoting Sakari Ailus (2026-09-23 07:34:54)
> > > > > Hi C=EF=BF=BDdric,
> > > > >
> > > > > On Tue, Sep 22, 2026 at 09:39:12PM +0200, C=EF=BF=BDdric Bellegar=
de wrote:
> > > > > > When a sensor's fwnode references an ancillary lens or flash de=
vice
> > > > > > (e.g. via the "lens-focus" or "flash-leds" properties),
> > > > > > v4l2_async_create_ancillary_links() already creates a media con=
troller
> > > > > > link between the two entities, but their runtime PM states rema=
in
> > > > > > independent.
> > > > > >
> > > > > > This is a problem for devices such as VCM lens actuators, which=
 are
> > > > > > typically spring-loaded: holding a position away from the sprin=
g's
> > > > > > rest point requires continuous power, and the position is not r=
etained
> > > > > > once power is cut. If such an actuator is allowed to runtime-su=
spend
> > > > > > independently of the sensor, the lens can drift back to its res=
t
> > > > > > position during an otherwise active capture session.
> > > > > >
> > > > > > Add V4L2_SUBDEV_FL_PM_LINK to allow an ancillary subdevice to r=
equest
> > > > > > that its runtime PM state be linked to the associated sensor.
> > > > >
> > > > > Interesting idea.
> > > > >
> > > > > The IPU bridge has created such a device link between the VCM and=
 the
> > > > > sensor as on some ACPI systems the VCM is in fact relying on the =
power
> > > > > resources of the sensor. But to do this everywhere?
> > > >
> > > > Same on any Raspberry Pi camera module. The VCM is powered by the s=
ame
> > > > enable lines as the Sensor there I think which has made things
> > > > interesting in handling VCMs for those devices.
> > >
> > > Yes, this has been an issue in DT for a long time. :-( I'm not sure i=
f this
> > > approach could extend into a solution for that though.

It was a related issue that I've cheated on downstream. I added a
regulator notifier hook so that if the shared regulator is powered up
then the lens position is restored to the programmed position, so you
can capture in-focus images without worrying about the lens driver
subdev.
If only the lens driver subdev is opened then that will power up the
sensor as well, but normally it'll sit in standby mode until told to
do otherwise over I2C.

I know it's not acceptable to mainline as I'm relying on there being a
common regulator, but it was a pragmatic solution for those not using
libcamera on the Pi.

I'd not noticed that libcamera keeps the lens node open, so I guess we
will still get hit by that issue and it'll keep the regulators powered
up but the sensor in standby.

> > > >
> > > >
> > > > > VCMs traditionally have been powered through opening their sub-de=
vice node
> > > > > and that hasn't been exactly neat API-wise. It has been practical=
 still,
> > > > > AFAIK, as in order to control the VCM, you have to have a sub-dev=
ice node
> > > > > open.
> > > >
> > > > This is an issue though, as libcamera opens the device nodes and ho=
lds
> > > > the file descriptor when it has a camera. This means that even if t=
he
> > > > camera isn't streaming, the VCM is powered on and causes power
> > > > consumption on mobile devices which people then attribute to pipewi=
re.
> > >
> > > A practical fix for that could be to set the current to 0 when stream=
ing is
> > > off.
> >
> > For the zero-current route: lens subdevs have no s_stream, so how would=
 the
> > VCM driver learn that streaming stopped? The device link gets this from
>
> libcamera would have to do that. I don't see why it couldn't.

I'm going to play devil's advocate here. This is still "Video 4 Linux
2", not "Video for Libcamera 2" (I'm waiting for the proposal of a
name change).
Mandating that the use of a VCM requires using libcamera would be quite a s=
tep.
Then again it's libcamera that is keeping the lens driver open and
causing problems in the first place, so fixing it there is likely
valid.

It's worth noting that devices like DW9817 are bidirectional driver
ICs for +/-100mA drive. So the zero current V4L2_CID_FOCUS_ABSOLUTE
value would be 512 (of 0-1023) and not 0.
Is it better to add a new control to the VCM subdev that gives
userspace a device agnostic zero current power down? The driver can
then take whatever steps to adopt a minimal current state is
appropriate for the particular driver IC (probably with ramping to
avoid "ticks" as lenses hit endstops).

  Dave

> --
> Regards,
>
> Sakari Ailus
