Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058551;
	b=FwCReHwt25XjlNccpOyQQ2nNov1D96Gn7KkS2ODGEIIIdA+esI5qE9PeLB+JdRWF/L/n
	 clXZ4V/UD14QFXk7NtTzYf3c5mRnV09PyE0xpbTp3ZUZkRUO+6diTziwGyIK9furytxQv
	 KOOz4HILtCd6fz6FBDhI9PfBM+4OWRGZVlEJdQeBv8bYCKR/MQITbftYotNV5QW3CDD0o
	 zFiQjQvqryPPeQUqRqC1V3LKrgMQir17tuo7j3Ty4HXTaCiLsYgMBFpBLTk1l7PTj2XAx
	 CjN7ep8ZD65Xo3QyjJ4MLE9TpnHE9aiqmRo0CEOd20enznc5HX+jvHaikM0xcRlzizg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
	b=Ag7e9qc46CBnGVKq1dHNyFj1TF+D47KpRFmOCIkX2a9nsyMvVoaAvEgEHJ/JdoyOEy6H
	 qA1QRqK5oqYHFCudrYewskFa5+J3IK1y32jDmZG2+8nDDnV/dexZhcqLXXpkEs6o9iOnf
	 9vpOPhJDeYl4sE+O7t+kYM/cpfUj6J82GGiJgzE6MH5M72sTo/MeANw6/CGLFvqAqW/Mk
	 GSda07bloJj+4ShZZpUDL5krVdlZmNTcWaGTYu+zQq443/fqz3T2awNdXjWBBIwDtJvqc
	 Tr9dbb6ULaUkKvMesnFiDecV3+Gk5CPyyMotzOkSjZG8uFXr3/gsdrXbdhwVculsItA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=petrkr.net;
	spf=pass smtp.mailfrom=petrkr.net;
	dkim=pass header.d=petrkr-net.20260707.gappssmtp.com header.i=@petrkr-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sC9eg8Ni;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6B6606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=petrkr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=petrkr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=petrkr-net.20260707.gappssmtp.com header.i=@petrkr-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sC9eg8Ni
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3adf87fc0c6so92432431fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:09:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058549; cv=none;
        d=google.com; s=arc-20260327;
        b=AYJQVrxyDfaKL54bTzWnuggn3ZNilpM52j2EbJlrPMkqlyiv+mnpKOjsdEOfoKkJ94
         pBNd+cVnAeozHEPNr8OFM61d8z+bbOgl1VmzSn9xJ//qhUjjLsXkw9hGWdVxNd4ZIl+x
         gICSHRRMz7PCyCJUSr4XVar9rbBtGs5didI1ItNyLA9MdNK+gUvxuxphPowDU9LsfVAJ
         Ck4ovtZTAW6D2pU3aoo3M1W228/aRp6ZJrCbz5GWuC1vS3bj3ZEwuYjLPXHetD/m5Jlp
         pa9OcCEdrsPeTQ2VxlQPLjU5VtMCMUfNqLkPrOI1FFcxI5Q1/AIYBk+5B/JI8rlMFstY
         mDjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
        fh=r9LAybIZPtajRJ4iigRg7tJVn3z4BP9yoxJq7sEr1C4=;
        b=EUGGpYmh9k1dEoqbJ4/tSkx6AtgTnvubxWzndq0pW2cMtKUnXAtTQEV2TABSSj7MB+
         luEuMwmcU43N+k0Bl6LuIoPmULySd7mAX7/+SdyOs7+LH/2TOgTtR1UbREkcl46Z7SR4
         dt8ZRxsXKqxlCsm1mUbAT9k6IlvSH1/hUChjirWn9C1BxCpt2sk5Nn7BYner8cV0p7f/
         xTMoA+jEZEDdUUd86l5/gEU1USLAamRQjjcigmaRKnxUSB0rDO8qSF+L/XenkJmVA00l
         3vkyn/FspJUtMgMukfkAgLKAU26iTY/dv4WqbipWB562n2TWpHws3iY8U7o1mV/P4715
         GzqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=petrkr-net.20260707.gappssmtp.com; s=20260707; t=1796058549; x=1796663349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
        b=sC9eg8Nie/esgx/WlVd3lVL9dXPM2VKCHjdxRqfGzMw1Xpjsuq4a6XiC+Y8doynAht
         WvXYCQ8zR075de0Dxeau/7S89Pc57dFWgEN90cRkRwZ/ylq/Zg8bAzii5j0kUHQlXeUu
         bBZd6sjTCggIurVrEhQv2AsdEPyXc+tXBV8eWA8emNNK7SsyguKJs/QcZJcDTo8614Rl
         JJciDTRkqq1hAbA6ZuNSFbfV5d8dltQO/u5ATsnRGOxlSHvuZU0V4vWSHtUQV8JAXh+I
         rptUrO8JddnlXFTPpFpD60N2PWDc59E/o5+MkaZh8A1g6FixSsNxtp30OfL32AGB69eq
         bHAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058549; x=1796663349;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
        b=qnnA6D6CUDByhJ0Vo9t8FpqYD/QnPtu3JmeM1QNX9AGRmDf/i09KMVCIm+v0wplghC
         jp/yt7jqyDXHU1NBsvYhSRCrqfTTw5o7voNvlOG3SwWyD2VwDW/4pm5DEic/hhAO+txN
         m3qBHiROCVOqSUFQJrSliBbq1yB/Y5aJrGWZN5q6gbYPyA6j/CT3Nf7CAa9+BFdaYHa/
         +ZUvrLsCHSfjiYhiA7GGjVPWOaN+QU3bcb546yUF6UQkZWLB0+88RYq7M3EQaKJxbtem
         jd6IXOI5pzxGZ8i3BoLLJHKXBLfzTGijPEX+zqKmvQhBSkH7n8caUrfCnNc299UVhTap
         60YQ==
X-Forwarded-Encrypted: i=1; AL+hErGF6Kbk5No/djcpG3OcaB1SzfBR14qsA9j0J5aAVWGiZi/xLgx+FyaTENcroqU3vX7Cj/2jSLXKx27PtlE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Kg3q8y1hDookGrY6inbGCzLcGi5XlSlXw6cDMPW93GMrs/o3x
	Hs/beG0aPC+A/lpoS/QnTN4LmfbI4vuWrIOeMR9qNRdjTN2IKjX+jmMPARcjV0chULiv6PXer3H
	Bb4DlQEaiWXi+yBjh+UgXxmpwHxd/uQs7pY05IZd2XQ==
X-Gm-Gg: AZFdTZfRczXySBKEDwHJKz/DHTDU5uE+u+oTJ8KmPk8dazmzXkhF0Qgr7A3NJKYgl2Q
	OV5CwGPv8BoLniO8x4fWbGqVf341PBrdVPRhOMRbFbOnldq3uAz8KymdaRDV+U6ptBD4RRJ8SXw
	iNNWZPCz/6VR0iN2NeEBLvEACIrySBMeodTdveBe3MoxyEMqNHauhFaa0ODs/vK2A7jAI+4kzk2
	MIinwA9UttKbogWKnvfoH9X8DfPwRM/u5H+DJWJH/6X1N9jlMRjv6y1nRUWEYknZC26JXp2TYGA
	Da/RxpfbIlfk2NhgmkwaKOVMDsQSZxcmsc2066Lt3d1ij0ETfVcCf9riDRCz2dFSB5hDswfVqcc
	nP7qrdYzwtv9LCUDVd0Ny0Ah2lVWoknLZDhDeW20iWTTYcNtCR0Ch3SwylmkZu852dAzGBapcYL
	ZyCOa8u7TZG0rTlOASrfQRSNnG+tjOlppm90MxDqEczJe4MlCCguasl/xOFO/7r9RsrwSAmEoEO
	dmxJlZwIzMOLkg=
X-Received: by 2002:a2e:bcc3:0:b0:3ac:f164:4449 with SMTP id
 38308e7fff4ca-3ae7fa96e1emr113008371fa.29.1796058548211; Mon, 30 Nov 2026
 09:09:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-imx415-vblank-fix-v1-1-0878e9928fd6@petrkr.net> <5edd0889-401f-4ce8-935e-582f269e9d3a@collabora.com>
In-Reply-To: <5edd0889-401f-4ce8-935e-582f269e9d3a@collabora.com>
From: Petr Kracik <petrkr@petrkr.net>
Date: Mon, 30 Nov 2026 18:08:57 +0100
X-Gm-Features: Aa3M54oEGb8-e1zXfoeh7yxUCxndLR07KJVELtsKJtr8QYiSnBvUvcJhhV8NnFE
Message-ID: <CAC+H8Q4Dm8dnxCS3zkVK1pyPBm-oJPQ_M8AuvvSAR=wx5oVetg@mail.gmail.com>
Subject: Re: [PATCH] media: i2c: imx415: Use the new VBLANK value for SHR0
To: Michael Riesch <michael.riesch@collabora.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michael and Sakari

Yes, it seems that patch fixes the same issue in the same way.
Please take it and drop mine.

Sorry for the duplicate, I missed it.

You can add
Tested-By: Petr Krac=C3=ADk <petrkr@petrkr.net>

Tested on a SigmaStar SSC338Q board (IMX415, 4 lanes, 891 Mbps)

Regards.

po 30. 11. 2026 v 9:29 odes=C3=ADlatel Michael Riesch
<michael.riesch@collabora.com> napsal:
>
> Hi Petr,
>
> On 11/28/26 01:31, Petr Krac=C3=ADk via B4 Relay wrote:
> > From: Petr Krac=C3=ADk <petrkr@petrkr.net>
> >
> > When V4L2_CID_VBLANK is set, imx415_s_ctrl() writes the new VMAX and th=
en
> > falls through to the exposure case to program SHR0 =3D VMAX - exposure.
> > The exposure case computes VMAX from sensor->vblank->cur.val, which sti=
ll
> > holds the old value at this point, because the control core updates
> > cur.val only after s_ctrl() has returned. SHR0 is therefore calculated
> > for the previous frame length. If the exposure control is not written
> > afterwards, SHR0 stays wrong and the actual exposure differs from the
> > requested one (for example when the frame rate is changed).
> >
> > Take the VBLANK value from the control being set instead.
>
> This patch:
> https://lore.kernel.org/linux-media/20261018-fix-imx415-vblank-exposure-s=
ync-20261018-v1-1-920383f39185@gmail.com/
> was submitted a while ago, can you check whether this fixes your issue?
>
> Best regards,
> Michael
>
> >
> > Fixes: 3bcae55ab96a ("media: i2c: imx415: Add read/write control of VBL=
ANK")
> > Cc: stable@vger.kernel.org
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Petr Krac=C3=ADk <petrkr@petrkr.net>
> > ---
> >  drivers/media/i2c/imx415.c | 9 +++++++--
> >  1 file changed, 7 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/media/i2c/imx415.c b/drivers/media/i2c/imx415.c
> > index 7bb27bdf1446..282dc0c3e021 100644
> > --- a/drivers/media/i2c/imx415.c
> > +++ b/drivers/media/i2c/imx415.c
> > @@ -697,6 +697,7 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >       struct v4l2_subdev_state *state;
> >       u32 exposure_max;
> >       unsigned int vmax;
> > +     unsigned int vblank;
> >       unsigned int flip;
> >       int ret;
> >
> > @@ -715,10 +716,14 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >       if (!pm_runtime_get_if_in_use(sensor->dev))
> >               return 0;
> >
> > +     vblank =3D sensor->vblank->cur.val;
> > +
> >       switch (ctrl->id) {
> >       case V4L2_CID_VBLANK:
> > +             /* cur.val is updated only after s_ctrl returns */
> > +             vblank =3D ctrl->val;
> >               ret =3D cci_write(sensor->regmap, IMX415_VMAX,
> > -                             format->height + ctrl->val, NULL);
> > +                             format->height + vblank, NULL);
> >               if (ret)
> >                       break;
> >               /*
> > @@ -729,7 +734,7 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >               fallthrough;
> >       case V4L2_CID_EXPOSURE:
> >               /* clamp the exposure value to VMAX. */
> > -             vmax =3D format->height + sensor->vblank->cur.val;
> > +             vmax =3D format->height + vblank;
> >               ctrl->val =3D min_t(int, ctrl->val, vmax);
> >               ret =3D cci_write(sensor->regmap, IMX415_SHR0,
> >                               vmax - ctrl->val, NULL);
> >
> > ---
> > base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> > change-id: 20261128-imx415-vblank-fix-32d83a43da46
> >
> > Best regards,
> > --
> > Petr Krac=C3=ADk <petrkr@petrkr.net>
> >
> >
>
