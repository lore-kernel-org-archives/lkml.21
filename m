Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229451;
	b=BATfTVmeq2ffJCse8q77uog8Uw+a4GDu4pUtQ/OEny7pBdjpRPjwEKfhL4oZidbYR45O
	 o2WuiQ/Fh0G4zroX5SFjE94INkzPEcr4yNzVOuReLIpDvD+0rC/3YyhOASQw1eB1Ad4ON
	 1dDqJ47UYU//X0HMzYlgyHvq9FdNmZTz1hdKwWMI/Jt21kMuAZxD1mW2EjZxon9RN+dF+
	 q6jQDV9YWNbLLD4UUXtzX6G14JP7IjPgHUA6bbaGhXaakLjjFyT9Y+NGERI9ljnILPuEk
	 NPi8d6cIRvol2d2SlMI79JVqA9Gkzhyql3bZFpqlc1wYpWnT4brqgtOJpNIuHIeeVnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=afjLcHZkY2BVxKRm1KbLmPQNZOHlDAe4D6g2JkE+zwM=;
	b=BUCbjZhjWB3DJ6rqfZwno/rARUvMeIlFEMawHDJsXi301dugUiCY7BVR7bTAqpNaYq2M
	 xbyC0KIwZccOboN0f9lnEn02F3DSfVChwED/uywQqxmup/cOKZCFY6FiPmXObkErbATEW
	 SzITRZXEN2AHtgtip0SENWYRM0yeWGYEKYdBx3tpUgZH/UqCFPyP76bEMzdlmanzwuEkO
	 /yy+oTMhrGves0Vw8VqEkLxoonXhT94kKMmbFvuQWHln6vGNO9wS6pOOB6vi7aPUZIBh7
	 XCsGZyCkgoRznZEXggG7+oN0eickkeixpOQkhZfycmuwjnXdQQcBUigeVGhY2SZBduw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeKrJcI3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A28E606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A28E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeKrJcI3
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so24614286eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:37:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229450; cv=none;
        d=google.com; s=arc-20260327;
        b=gC58gqpWtCQVvJxnJDC6pO8Axt+Ks4KveHxUQ9CKRGjtCEO2MFX17LvGEWAGUDZMfg
         zB0VnnYXMdisw4VdznsU2sJr49tD38koXESzI2TDsBErB62BDaz8f5FaTttUEtxEmqqU
         eQp713qQW+StVC1lX4esbdvUQDOF4JQs8m1n7VJYh49kG2V3vHnhxBjz+vOuQ9k0bo0t
         MgSpRfuFVumrfiai+ogt5EZk+lUXvQvrNhNf2esRy0P8NpfgTYhuE2c7wgSwuAh/kqHe
         Qb2F8kVihIbld7dmkt7Odo66DsfxVbQVvlq64mw5giOX0k1YdiRV4iplKmqDcFlB6Hx9
         +F0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=afjLcHZkY2BVxKRm1KbLmPQNZOHlDAe4D6g2JkE+zwM=;
        fh=OpR9s7UKTpwUGXlM5zsGs3E3LBDhR0nNUB1eYdP2SC8=;
        b=JUUoZmp08TapBMnl4O9tOIT7Njd++xG0ZDHXMG1/ydqY2Ah20OEgPPLuBh6y8O68yI
         JjTX9GaAY7fQ1pWDJMYRzlnEY5Rl499dtLJKogSepu5NlM/jPVciTtNp+lX7oDugWkrj
         +ipDUFEfKkmgpZf3tG/YTSvMXh053GIQmrzgGzD1weYj92jIxm/MIEZ7wcmxQUj9mh0P
         bVG8msUhNGvfyIrIYHFy2CFGFhdCCznrfUpK61QRG3A6X3ncbijiuRiHlsf1eOVHmMS5
         uIPPAMktyYnAe+R3BlUUopRKWWTM0cLmQODAtId3foM3pmn6EV1rpR7TxcmNal1RLtHM
         Y3OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229450; x=1796834250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=afjLcHZkY2BVxKRm1KbLmPQNZOHlDAe4D6g2JkE+zwM=;
        b=TeKrJcI3BoGOvoByajEX0GmJf3ewhsVtpNReF557DgaAgx77Wk2ezCENSzaMeb712K
         Eex0Tl/9ot/bIc4+Tf3rCjb0gTtTdi7Bhuc8ayFcQGo6buf7xfBJGAkkuyXt2QvgLqXo
         DO13MXSLkS5VnugprTht0N2o521bn/1VAY1ndrE8wOWx1x4il5c4G15AWCp5NV1Czw4d
         oQ4H3FQ5XUhkdcPFKAuKf2s3/Z1EU142inSOeV+ZeoIzg1mCnLpAh3OzNj3mPnj7FYY6
         7Mp2laVwtcYY/lCPVtoLF0N5pqp4tgRmdR4UCHFc2KdnfjPR2f9HNxkYdVVKMQRx6Lp6
         Wuqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229450; x=1796834250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=afjLcHZkY2BVxKRm1KbLmPQNZOHlDAe4D6g2JkE+zwM=;
        b=B2jceZXVu5NWLo3J6Ohjh+/QIf+OMSo2E0iagdRjfC1c/HtkE4htj8hvNYQz+kpFmA
         XtUQPZdeV63OTuLIZJj0h60pXfXO9FeX31Z6xjQTlv2vrYSEsQjGBjy5why6hBy+R/me
         pcxlks+AFvXeJDtYoZXiTw6dhY+XBdREKWCxhP+tCxpmI/IeFtau2NSeAv68hezXn8O9
         aY436z7seA03aYTBOfiqyQ8IrkHkX7tzpz7FpXYAH+DYAmgduBBlTyLx7evNUQO+hypt
         AgcV4dekkrfHxT6+cBh1EOJtk8snT9zC3taUqEYCU2ZAXWz3uUR6QZ+0N7v1o5xx0WGE
         QZWw==
X-Forwarded-Encrypted: i=1; AL+hErFFi2lhsVlUwTy+mk8UtEufehVsMjxqvnr4VxfVZ9NRhrI+m4oFI2r9sWcU1nL/LDz0L8TU5wNfHP9vbQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lKbrRvBBo/guiKazsKdyxZdH89QhYkgrVRvHt2gLJwRQd/TxX
	ipqtHv0Z/qv3OswZpHPK0i9vLp4q8Kda78QOVDPHHez6Wd3EL3z8CkjUS4zf0Ui/1QAAmhYGnn5
	WSl1gIYTCF2ovEvDwxH9w/paS8GireBIKr60j
X-Gm-Gg: AZFdTZdKoqOPMAtC5jv32LND4BhOrLK7GNIwAzyj8n3ytNeIkLVvPslmodMPYbJ4ffD
	fUwlojW4MxJ3oNwCtnSV/wmakMKm9jo0JMBi2AZSTtMjRqwZCKCE5aRQMN1TOJYEtY3OS9sXhcp
	K/PbA4B2xnUnx55+3f5EdsqDJdQTHDRotizkJjghyB+S3x2Joo02ODE4TNtD6gWdMRIf1+deMS8
	SIyXqqLqssWiWMQhKTFyhUhLkRc+fkl5L8OaN+DE7m97gIf/Yh4mUG8f5IVLkfbqvslbB95doZ4
	uaaBJM7faV9cR7PiNH/r2CSpiZLXAteu7TeNLfhTi0YvMSjfcQ3KWTpz7BQh+l4l6yS2by0hgfz
	nTy+ANJ3gBtm2JWx0MmLldkG0cjsdZeB+YJkBOwBKHiC7ZvNyYDcDazWShT2DFXEtGX1BM5sYtk
	cPBH+ADKYcguhgxw1SWcg8zergfhV5DA==
X-Received: by 2002:a05:693c:880e:20b0:386:b54a:7f6e with SMTP id
 5a478bee46e88-386b54a8032mr31082996eec.6.1796229449911; Wed, 02 Dec 2026
 08:37:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115084347.70592-1-clamor95@gmail.com> <20261115084347.70592-3-clamor95@gmail.com>
 <179510281165.63755.6096974058338821986@kernel.org> <CAPVz0n3abYU7BfjcXPb-tZOpw0UbsKS2WTVYqCZhrm_4biH3UA@mail.gmail.com>
 <20261202150348.GE43081@kernel.org>
In-Reply-To: <20261202150348.GE43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:37:17 +0200
X-Gm-Features: Aa3M54oCIl_BT9dS6-7zX25KCwf_S3LMtWTKpS1Y1teiBQxRDic9aOjHfnWXDQc
Message-ID: <CAPVz0n1g_=rvEH3ERF9DuT4A5vsXdyDDPuJqSHdp3h8801Tdug@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] leds: lm3533: Support getting LED sources from DT
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:03=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> > =D1=87=D1=82, 26 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
13:43 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> > >
> > > > Add support for the standard `led-sources` device tree property to
> > > > configure the mapping between control banks and physical low-voltag=
e LED
> > > > (LVLED) outputs.
> > > >
> > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > ---
> > > >  drivers/leds/leds-lm3533.c | 57 ++++++++++++++++++++++++++++++++++=
++++
> > > >  1 file changed, 57 insertions(+)
> > > >
> > > > diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.=
c
> > > > index 7db1105bee5c2..ad8bc3751e3e5 100644
> > > > --- a/drivers/leds/leds-lm3533.c
> > > > +++ b/drivers/leds/leds-lm3533.c
> > > > @@ -26,6 +26,14 @@
> > > >  #define LM3533_ALS_CHANNEL_LV_MIN    1
> > > >  #define LM3533_ALS_CHANNEL_LV_MAX    2
> > > >
> > > > +#define LM3533_REG_OUTPUT_CONF1                      0x10
> > > > +#define   OUTPUT_CONF1_SHIFT                 2
> > > > +#define   OUTPUT_LVLED_MASK                  0x3
> > > > +#define   OUTPUT_CONF1_PREP(x)                       (((x) << OUTP=
UT_CONF1_SHIFT) & 0xff)
> > > > +#define LM3533_REG_OUTPUT_CONF2                      0x11
> > > > +#define   OUTPUT_CONF2_SHIFT                 6
> > > > +#define   OUTPUT_CONF2_PREP(x)                       (((x) >> OUTP=
UT_CONF2_SHIFT) & 0xff)
> > > > +
> > > >  #define LM3533_REG_CTRLBANK_BCONF_BASE               0x1b
> > > >  #define LM3533_REG_PATTERN_ENABLE            0x28
> > > >  #define LM3533_REG_PATTERN_LOW_TIME_BASE     0x71
> > > > @@ -54,6 +62,9 @@ struct lm3533_led {
> > > >       u32 max_current;
> > > >       u32 pwm;
> > > >
> > > > +     int num_leds;
> > > > +     u32 leds[LM3533_LVCTRLBANK_MAX];
> > >
> > > Since LM3533_LVCTRLBANK_MAX is 5 (matching the maximum control bank I=
D)
> > > and there are 4 low-voltage LEDs, shouldn't this array size and the
> > > bounds checks below use LM3533_LVCTRLBANK_COUNT (4) instead?
> > >
> >
> > No, leds are referring to number of LVLED, and there are 5 of those.
>
> Right, there are 5 LVLED outputs and 4 low-voltage control banks (C, D, E=
, F =3D=3D
> IDs 2..5).  Using LM3533_LVCTRLBANK_MAX here is a bit misleading though s=
ince
> that constant represents the highest control bank ID (5), not the LVLED o=
utput
> count.  Could we define a dedicated LM3533_LVLED_COUNT (or similar) so th=
e
> distinction between control banks and physical LVLED outputs is clear?
>

Sure

> > > Also, are 'num_leds' and 'leds' used anywhere after probe()?  If they
> > > are only consumed by lm3533_led_setup(), could they live on the stack
> > > instead of here?
> > >
> >
> > and in lm3533_led_setup() which means that I have to pass there leds,
> > num_leds and lm3533_led itself
>
> Why doesn't the 'led-sources' parsing live inside lm3533_led_setup() (or =
a small
> helper called from probe()) where the stack array is directly consumed?  =
There
> is no need to keep probe-only configuration data around in 'struct lm3533=
_led'
> for the lifetime of the device.
>

If you are fine with parsing `led-sources` inside lm3533_led_setup(),
I have no objections

> > > >       bool have_als;
> > > >  };
> > > >
> > > > @@ -622,8 +633,36 @@ static const struct attribute_group *lm3533_le=
d_attribute_groups[] =3D {
> > > >
> > > >  static int lm3533_led_setup(struct lm3533_led *led)
> > > >  {
> > > > +     u32 output_cfg_shift =3D 0;
> > > > +     u32 output_cfg_val =3D 0;
> > > > +     u32 output_cfg_mask =3D 0;
> > > >       int ret;
> > > >
> > > > +     for (int i =3D 0; i < led->num_leds; i++) {
> > > > +             if (led->leds[i] >=3D LM3533_LVCTRLBANK_MAX)
> > > > +                     continue;
> > >
> > > If an out-of-range source index is provided in DeviceTree, shouldn't =
we
> > > fail probe() with -EINVAL rather than silently ignoring it?  Note tha=
t
> > > with LM3533_LVCTRLBANK_MAX (5), an index of 4 would pass this check a=
nd
> > > corrupt bits 4:5 (HVLED2) of LM3533_REG_OUTPUT_CONF2.
> > >
> >
> > How index 4 will corrupt bits 4:5?
>
> Ignore the bit 4:5 part - as above, I had 4 LVLEDs in mind rather than 5 =
(LVLED5
> sits at bits 3:2 of LM3533_REG_OUTPUT_CONF2, which is fine).
>
> The main point still stands though: if the DT specifies an invalid source=
 index
> (>=3D 5), shouldn't we reject it and fail probe() with -EINVAL rather tha=
n
> silently skipping it with 'continue'?
>

Ok, I don't mind.

> > > > +
> > > > +             output_cfg_shift =3D led->leds[i] * 2;
> > > > +             output_cfg_val |=3D led->id << output_cfg_shift;
> > > > +             output_cfg_mask |=3D OUTPUT_LVLED_MASK << output_cfg_=
shift;
> > > > +     }
> > > > +
> > > > +     if (led->num_leds) {
> > > > +             /* LVLED1, LVLED2 and LVLED3 */
> > > > +             ret =3D regmap_update_bits(led->regmap, LM3533_REG_OU=
TPUT_CONF1,
> > > > +                                      OUTPUT_CONF1_PREP(output_cfg=
_mask),
> > > > +                                      OUTPUT_CONF1_PREP(output_cfg=
_val));
> > > > +             if (ret)
> > > > +                     return ret;
> > > > +
> > > > +             /* LVLED4 and LVLED5 */
> > > > +             ret =3D regmap_update_bits(led->regmap, LM3533_REG_OU=
TPUT_CONF2,
> > > > +                                      OUTPUT_CONF2_PREP(output_cfg=
_mask),
> > > > +                                      OUTPUT_CONF2_PREP(output_cfg=
_val));
> > > > +             if (ret)
> > > > +                     return ret;
> > > > +     }
> > > > +
> > > >       ret =3D lm3533_ctrlbank_set_max_current(&led->cb, led->max_cu=
rrent);
> > > >       if (ret)
> > > >               return ret;
> > > > @@ -690,6 +729,24 @@ static int lm3533_led_probe(struct platform_de=
vice *pdev)
> > > >
> > > >       device_property_read_u32(dev, "ti,pwm-config-mask", &led->pwm=
);
> > > >
> > > > +     /*
> > > > +      * If led-sources property is not set then either this Contro=
l Bank uses
> > > > +      * its default LVLED or is not linked to any LVLED at all.
> > > > +      */
> > > > +     led->num_leds =3D device_property_count_u32(dev, "led-sources=
");
> > > > +     if (led->num_leds > LM3533_LVCTRLBANK_MAX)
> > > > +             return dev_err_probe(dev, -EINVAL, "Number of LED sou=
rces exceeds max %d: %d\n",
> > > > +                                  LM3533_LVCTRLBANK_MAX, led->num_=
leds);
> > > > +
> > > > +     if (led->num_leds < 0)
> > > > +             led->num_leds =3D 0;
> > > > +
> > > > +     if (led->num_leds > 0) {
> > > > +             ret =3D device_property_read_u32_array(dev, "led-sour=
ces", led->leds, led->num_leds);
> > > > +             if (ret)
> > > > +                     return dev_err_probe(dev, ret, "Failed to get=
 led-sources\n");
> > > > +     }
> > > > +
> > > >       ret =3D lm3533_led_setup(led);
> > > >       if (ret)
> > > >               return ret;
> > > > --
> > > > 2.53.0
> > > >
> > > >
> > >
> > > --
> > > Lee Jones
> >
>
> --
> Lee Jones
