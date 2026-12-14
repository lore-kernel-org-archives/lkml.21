Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265505;
	b=g88ElfMJMH2ufGDGsJ8BrwkVDeBhW26oHbpBtIIgfa0mtT7oZtkM3CbvCWvflTR2lK75
	 x75qUp3PPpemrp/IGgbTxEg58ePbGLQeO0UR53+/c2XAPubwwLR+Rq9VVhuaF5SmivHfS
	 8mJQtdh9bPNBSI1pZwfBBK39h1pc3D0MqLEU6dm6xckEbMIP+XCNbyLaVWb8mgHSWp2Kk
	 BNxOZzDn1qh/Oi5uDlWbNvsoncg40YTJ70H2zWY+mDxpSAYUyCFvbvVynl2TCZtHYb8hg
	 8jxbS2LaZ1KSUi3pqjFBtxXGjBQ4tOoIM6R5879xqx6YDwkxUNeLHB+OP+bi3CLXIqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AQIjPlifSrCr3ZV1SOD6vkP6V4vrBoXIp2Q6FV89inQ=;
	b=ItQHEtWpBFFPPK0j0EEqbkLdIQAsUMH/GRyo9/69+gSg64wLN0CIiGpOGuf2tQfc5cID
	 lU8q2cBpjwp5OILA5i92/bPIMRNVtr5F6cKtZUltXd2t5B0ZWqvdnkKzL/N4lKYtq3y7x
	 rhAldOoyoaHQHlfwfeLP9WGaOOvd5LoPzA/6Vd8seP/zP3qBcoVzio1CPCxz09b5e/zQE
	 iA+olgYBkrQKCdloiuWGe80GgueVD6w2PYL3n+JbBN/YyId7/fyqTBmhmF6646TlqfKqh
	 eBTupSt8YoGVoa8Um0JhO6r+9z9pK2bpSfRFWKLfOVA/DwWVNgGAvvNWLJSPuVSkdzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaNSWGtP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFAA606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFAA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaNSWGtP
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c521de65d01so600387666b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:25:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265503; cv=none;
        d=google.com; s=arc-20260327;
        b=SVtVQE96aQvXvaYlwJNqzrUpZqEf7JsOTw2OgMb9MEw7fl/jKsfdl+dnCT/RY6NO37
         7EQDoub6EhzuH59Hr0gkGjsj9ncY9qqJlOdlC4g3KDEUzfrzId7bLQoSJMb9H7QRn2Ik
         YEQtXMhhfpIUsy8pAVNNOWgZAZHjDEphxnnfdl4uBNVBSgaDD8DtodsCPWeNtzT++jJw
         hvU2LuF3Dwuv3/aRUzcxuH9x8U4Nn8jBfxn5hjicfueiRKbBunfr/dWHzysoIMWgnVUY
         BgmMBMVV2RqgH4iLa3Knvb1vuAlZyha2N8D8pk/D4fKQDBohInp1VbnT9RgDYgaktUex
         dDYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AQIjPlifSrCr3ZV1SOD6vkP6V4vrBoXIp2Q6FV89inQ=;
        fh=9EMzJjF04+U55OkO42d1YB7R2kQMw0o18p4lB//t79s=;
        b=MgKRd3uGdwVBizFENbCzLQd6puzz0WmSN7s6IBrEA5CF4Ee8aJ9B58byixobyAUQj4
         t1txHLrtgthoxSAdYQlgO+OYUlvJhXE1HPnufOza7rStcr4XqJYszdamRDciHv98F8GN
         kMIkZtWSnHgHofbUxEgeCMBZPsZXVnNOd8GbFnW7m6e+tUhx95xq0OMqgKMoG8zF9wNs
         wB6OrSDrLMF4BUanBbulXa2F3IygyjOXL6dn8eN9MAnVuoM8hyAhHtsPRpvAVYiPVp2A
         FiHSjBw1gB44CCLNFwJDm3CzM0v0q09479vW+Z96XipxSD74lEroqiiKOAzu/WXmZKzb
         hbwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265503; x=1797870303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AQIjPlifSrCr3ZV1SOD6vkP6V4vrBoXIp2Q6FV89inQ=;
        b=VaNSWGtPB/UyKj6+bOFPqsjDUG6vemZTmwIh/WKO3AE8VZbz5R30Raqfa7rfqYUUQK
         6r4RpoYZsrKXiXuhm79TawP2SsfF0zp+W6MR702oU4b0JKN+gI2cvyRL7aIPcaOUX52S
         NEI1f75yoHaoXtl2+Qv/tXQzScIjEiyp8IMFRNmM8lQ4wVyCOPfGUbFYi7eCAVEF7pY1
         xSQcSF24bM7gqiU+zQI5eWEH0ujobB3wkJgCSuVXC7kXDUTlTYkNDV/pYzKuE6f3rNGT
         kLH69iePsD18aYWPFsH8Y32wrtidSBYxHrfkUn9S0WuHDT1vkEnUDBUcLrwNla40wem/
         +mQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265503; x=1797870303;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQIjPlifSrCr3ZV1SOD6vkP6V4vrBoXIp2Q6FV89inQ=;
        b=GDleN0Zl3K15SxQE5l4q9ebktPFQaaT415rpmZ8S35DLniQJYAJxM6gN0UP9KyeW+F
         qDsN2wAjEYWyJjrMMHQwILGgOoSUgrM2nzdsyRZK4x3bw7zfleoNNQn/xxNBeqQC9Jk8
         qxH00sGdQ8ibHJqg/PbUOQqqiVPKr37JxySJyycQ0Xt43YX83t63cvHvLeH4MEr4Mt3d
         To6wM9v7QAOkOlQXPRlUgIGBGwuLjlGCiV8daALCA4vMgqnKmxtzuVnvXswsL108b/Iy
         smyzSrllx+P1HMqnvpSQ4+qzfBslH8ebow4Bpgny6fkXU5rdEMh+YqohZTBphco0e1PA
         h80w==
X-Forwarded-Encrypted: i=1; AL+hErHp68ceeOhFWpteAMISKbqOcrZboprJZFiXgQmcTtBb44EbMCiCdUWBzKQZshwoV1mDGOnPyx5tqvlUexE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn/hQV+YNhpCcY3FNT8XLwLowr0fbhIB7V2mC6DbMkZNE3WUZx
	dQbGGLhO8v4TYwHBXAVWDZa9hN0Er0ym650slvV0EhxwJsAnCIXu/O3QYICZQb+HJ0Dvvv3LEIr
	oMk1fo+PLMAIAKna4hk4Xae5uI7HPhdo=
X-Gm-Gg: AZFdTZeffWUFe2Xu46FG//xpo6VyJ7BFj2jQo1vXTXiIGxKV5NNmHbCu+nBqglbfQey
	m54dbX/FB7k+5FKg7Vc3bGcncsEcxGMUma1v7/kGfo/+nFRHFULzD+UL8t/Ds6GzJgUYNsgjVJg
	pYlAvXITsJLhvXy6nL8gH4hIxpbg5PjOiT2l7cm9FdHFYkRNiNEpD+FsCYpIqo9FF3ZfDC5eiO0
	JspJoLgua1YWCZdq9cnplb6X8nNgWYAtVWke1QzhiKqnIiMNuiez1cr1uytxRK21M+jDZOrIysd
	PmJtjgV20Vcj5uVW5vYrEV+vUPIfEsYKz9qx/sSj7mi422Mca6om64AdsW9m5J4G7CJ5h0302YP
	dIWxespFmAg3Jzon35vc26W34fz90lb0QqR27Li0nJ+C4CTVdfvq+HICep+XLQobAwXbjusQbIb
	4Zm6gqyYM5a+N5C3lMBVBLRZ5xatlWQvrwph6/L6HBtn/Xcp9QtT5VSHNxRYGRlrHWBOiHwaXhF
	jU=
X-Received: by 2002:a17:906:c112:b0:c51:40e:847a with SMTP id
 a640c23a62f3a-c55ed6357ccmr465807466b.0.1797265502634; Mon, 14 Dec 2026
 08:25:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-fix-lp5860-dotonoff-register-offset-calculation-v2-1-341a53c20e6a@gmail.com>
 <20261210101646.GC12361@kernel.org> <CAN8Q1EcPAPcQWTuau7a=J2kuR0dwGAGiywHnaN3iTgJ4=Dentg@mail.gmail.com>
 <20261214110340.GI4353@kernel.org>
In-Reply-To: <20261214110340.GI4353@kernel.org>
From: Peter LaDow <pladow@gmail.com>
Date: Mon, 14 Dec 2026 08:24:51 -0800
X-Gm-Features: Aa3M54pnscnETBkTHd74ryMWRK7DgX24KWNPODn3qvwNHQFuEvDwu_5bBF-ltRE
Message-ID: <CAN8Q1EfxT_q9x7m2b+PE2v+u3A_xkWbkTHExeMvUt=PStdDY6g@mail.gmail.com>
Subject: Re: [PATCH v2] leds: rgb: lp5860: Fix DOTONOFF register offsets
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Steffen Trumtrar <s.trumtrar@pengutronix.de>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ah!  Good suggestion.  Much cleaner and all fit on one line:

        unsigned int line, bit, offset, mask;

        line =3D dot / LP5860_MAX_LED_CONSTANT;
        bit  =3D (line * LP5860_BITS_PER_LINE) + (dot % LP5860_BITS_PER_LIN=
E);
        offset =3D bit / BITS_PER_BYTE;
        offset =3D BIT(bit % BITS_PER_BYTE);

I need to test it on my hardware and I'll submit an updated patch.

Thank you for the help.

On Mon, Dec 14, 2026 at 3:03=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> On Sun, 13 Dec 2026, Peter LaDow wrote:
>
> > I'm happy to clean things up.  Just quick question on making things cle=
aner.
> >
> > Perhaps move DIV_ROUND_UP into it's own macro?  Something like:
> >
> > #define LP5860_REGS_PER_LINE DIV_ROUND_UP( LP5860_MAX_LED_CONSTANT,
> > LP5860_MAX_DOT_ONOFF_GROUP_NUM)
> >
> > Then the code becomes:
> >
> > +     unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
> > +     unsigned int channel =3D dot % LP5860_MAX_LED_CONSTANT;
> > +     unsigned int offset =3D line * LP5860_REGS_PER_LINE +
> > +                           channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > +     unsigned int mask =3D BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NU=
M);
> >
> > Or perhaps push all this calculation into a local function to
> > calculate the offset and mask?  But I don't think that makes it any
> > easier to read.
> >
> > I tried to stay in the lanes already defined with the existing macros.
> > Alternatively, I could rework the macros and get something like:
> >
> > #define LP5860_BITS_PER_LINE 24
> >
> >         unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
> >         unsigned int bit  =3D line * LP5860_BITS_PER_LINE +
> >                             dot % LP5860_BITS_PER_LINE;
> >         unsigned int offset =3D bit / BITS_PER_BYTE;
> >         unsigned int mask =3D BIT(bit % BITS_PER_BYTE);
> >
> > Is this the cleaner?
>
> A little.  What about?
>
>         unsigned int line, bit, offset, mask;
>
>         line =3D dot / LP5860_MAX_LED_CONSTANT;
>         bit  =3D line * LP5860_BITS_PER_LINE + dot % LP5860_BITS_PER_LINE=
;
>         offset =3D bit / BITS_PER_BYTE;
>         mask =3D BIT(bit % BITS_PER_BYTE);
>
> The bit part should have brackets too for human clarity.
>
> --
> Lee Jones



--=20
To love for the sake of being loved is human, but to love for the sake
of loving is angelic. -- Alphonse de Lamartine.
