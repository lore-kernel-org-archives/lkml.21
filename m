Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514132;
	b=x2VRq/5RWySOgUEBZKb3PiqqNoXgZdR0EhE9jXKluP+nvdVRICU9j8Ku/AtWBBAOIP4h
	 XiRGTQ+T0zqTCzFVGOkBm47VJkM9ofy+8cxct5ZdPj1K25B0ZUkWlrWVVWdAGpSbIZiSh
	 A5phR7o/bD+bfckel1VwClUUavFIUxbrb196/1MuZsrxqnpArCqmiTkWKV/BSdut0WiQI
	 0C95awG5NotAgmjOXx5RReM5UbzixATDI3CyF00r127/DHfHeGxEAWy2t9w1mIr8ErgjN
	 JjS5B2TdrZ6HNLK6adkttXWLhJXude4fo22/VHp4mmfoihGipPczYj3X3qb0zO371Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
	b=mL8DZnw0Z/NGmlZXcS10oQ0/G+d279Akqh5j+Jl7tAaaUwW/S5/hLPyRJvMHOYfH219n
	 oIEkGjeRxhAm2o0QbRmi/SHr043Dw7LizwaS4t1Za/AnAmhpQsfgarCOkgeu0dwmUjZWO
	 Khh0T03s4fBhviv9jiABpuoiDl+3sNEMmbzZWRyGxhMLfEacgg836Rq4++7a+oeZK6fl/
	 KHUV7rQzgUlKPlSQHgXXunQL7Hqs+Au1Pehubtyhhlds+IcsNyt+KG69DbVsGRde3t3An
	 OsqkUbV03vQinSy7uml64jrhpd2M7tf9pAdrlVESkvpl0PSRUp6FZygVjdHnpTQciMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egaGyf9Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96E8606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egaGyf9Y
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f53ed6a424so4983955ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514131; cv=none;
        d=google.com; s=arc-20260327;
        b=TvQPnqkd4b8v8sNGYb+zo1oSLoI+LINyXNWiwYFHaRRsxMarEPBkGYnmAcshYdoL9j
         ymmxkJlFC5fg8q1Wbg4JKtXv+s5s5GWlXRqGUWbvcT482hwrBfMsOD68HjFq6ybV6F4W
         /BfSsJZBqAq4V73USaCZUSUlJ/6QZ2tTSSuxjXUontj7IutEZTAjdBn0RHkZTrfwLXvW
         f2VaztNL6nLsZxk1gqY2TMv/JNlAUGXUrsWeHqCudU5moFYl7AIWX3wl5HnjTYovC///
         lbTtj592qy6Gv5a7nqUQGa6SM6KrXDoz3mUaYdT/ZS99y2JYq5HEtjW+Z8dJWr5myy8b
         IDGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        fh=rYygo7qxPbe9TDmg9Y5MPUOrFblMshNiewKdqTrWC4I=;
        b=ag4w0UiALZHLJsw093aHcmrU3GSaowx2Me8iGEQvOU64KXFej57vUS/KgTT2OEDOvO
         hzwGTO+gD7RFnvXCrMSoJl/OZs44Sw3l3jScTqeDgK5FldyM3tOIgLTXRvnz+G2iRMr/
         ELcFG3QtMgfNNmBWfEhwdGnXb2cL+yrFAer6HIO5BKhqjKKUrSYahCmF77z3lj/NoJZn
         TaEL3KQTVINtlmTIxKH+QVVAKXiXgDKvoxF4RCcCGliORsXUPZv7DdH08e7zPxR5cX7l
         dvScZ/+0Qb3wQHviyPrfIXpiN5RtBavSnZmuHaV4UnGFXSaJo1VeF21qpM29uMRhm2B0
         uriw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514131; x=1798118931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        b=egaGyf9YUNBeUBQlQvHAEhQKp2msdvTls9eyS6Mn1EWeH2uCWdFlHTe8UYrFldLLT8
         RDmICKe6g1M87tfWjm8hR9rtIyTijdpLEVXA1VP9YsPiZ3kYzHMcroCUO54tX7S3eYwo
         rtWVxrqOZn5jAtWYw5JWfM3pzeUEEdU5SOkCIH7XgZjo+t/6waQl54VrB3LNLyfhK5AQ
         iu5/S4uwyVx0o/KR4YFoa88Wm4KjxnmBNZ09jKcBvWfv5IhU36rmnwmLtnL8GYYeWgav
         SaRgWwxw64MoE91/mJFquc93vPDuM4iL2WPhmYQ14P/IGMLpEcqQtW42QLyn5bCBrTPX
         B8ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514131; x=1798118931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        b=mQq3bvuHeWDqH2QDajzCYZnYfJToUhaPg3zlmak/cWEJTz4c9RVMYS5wOnxHX8TJVC
         076TRcLS12l5wEN5vNz3mIaFRGhZTiFs1u7Bs0YUt591+UX2+9UrWqwq107yRi2ZhI3d
         2FBPIVK93Zz4QrnNzBIMEGcoyAiREN1UxsaNU4YMmYqDD5iJJpRzHRus4p50vfG9T2cb
         oMULxasP+WsK67VX2kypAPV3+BJDbWGeZ1bAcQRRVBfl8oR7uH70Dco9bfqibCWdnNdd
         Xt/xnYQV4in8luchB6bu6hLfS3B6g5yNPHQGrUBUn2o2V18wD3Ye/Ty6e2l7V1xMPpI8
         OnJw==
X-Forwarded-Encrypted: i=1; AL+hErHLAQF9oC6s7hXimnzIAdyNnL71vFNKjUUTMniS971HUEYYgyvt4USLaBODzzbTcMwn7+vwOK4Gz7uCX+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEhslubll7roN0+XXRbBlhxRf4VxM+X/g30wGvJZK5w5FJ5a2I
	1V+WlD/xGg8zBGKkf5G9u7vtpAbFQtuk2gwD6vI9HIKOD02KKCv2iuSS+h4+4Z3pB6uwa0qpHWm
	aDUU1kQ9xxlUrrOa87GpvtbIxj5Gi4KQ=
X-Gm-Gg: AZFdTZcTh4f1a0i9XoaDKseRMDrE5sOeMhasB5FycMQfA+UH0hKLYvBcTWP707L7djH
	i0yXTWvByVOVDear9tbK4G8uB1U2brhChXp/YSo8Z21o/dATzpDoJYbzURI8Z4qdU36ALVekuo5
	c8y0YP5Zx9mXQTyJmZXS6NcpbFbiFq2E7X6pAkcVXsQMh813rBpjjVrLuKrDMUcNb8PTIOT6Zy+
	aMiTgiscQc35LqCBqm+zVDruJchf2koFaX0IZhHDn49DeSLM4955QUCtT3l+hYev3rX1z3abPc7
	A6V2ech/JMfE0DvT6I2LeKL5SjlKjSz4zn61cDJdcngaXr1JTz4FQbS/0CQBHAwUo67qJreYpDy
	pvCRx7Jw+N+9KUV8Qc/aRfhHYLK5yGSxBbJEyZL9wtG+qciFzeEEng5NFoExT4X/+z5GjIHQc2L
	4Akhy5uMg08mMH5KMbDSnbJW/JFniFguvpIaeyK0RGclAiNSxVHlSCpCxXx+QHQ/HxcrA=
X-Received: by 2002:a17:902:e74d:b0:2f0:7a7d:d49e with SMTP id
 d9443c01a7336-2f548b72181mr16556445ad.35.1797514130912; Thu, 17 Dec 2026
 05:28:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
 <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
In-Reply-To: <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
Date: Thu, 17 Dec 2026 14:28:34 +0100
X-Gm-Features: Aa3M54oEy2I__H3h-QQz2z4XYcJo0csjFnEkOfSE5uNayIMXHzE0myurD9MnCZI
Message-ID: <CAK+owoiOE=gSkBc3ugDHvZSQiyDENMdXUvxqmq_F1Rqz6dfR0Q@mail.gmail.com>
Subject: Re: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Benjamin Hahn <B.Hahn@phytec.de>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Antoine Gouby <antoine.gouby@toradex.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Marek Vasut <marex@nabladev.com>, Qiu Guochang <guochang.qiu@cn.bosch.com>, 
	Shawn Guo <shawnguo@kernel.org>, Antonin Godard <antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:07=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
> <stefano.radaelli21@gmail.com> wrote:
>
> > +       lvds_panel: lvds-panel {
> > +               compatible =3D "sgd,gktw70sdae4se", "panel-lvds";
> > +               data-mapping =3D "jeida-18";
> > +               width-mm =3D <153>;
> > +               height-mm =3D <86>;
> > +
> > +               panel-timing {
> > +                       clock-frequency =3D <35000000>;
> > +                       hactive =3D <800>;
> > +                       vactive =3D <480>;
> > +                       hback-porch =3D <40>;
> > +                       hfront-porch =3D <40>;
> > +                       vback-porch =3D <29>;
> > +                       vfront-porch =3D <13>;
> > +                       hsync-len =3D <48>;
> > +                       vsync-len =3D <3>;
> > +                       hsync-active =3D <0>;
> > +                       vsync-active =3D <0>;
> > +                       de-active =3D <1>;
> > +                       pixelclk-active =3D <0>;
>
> According to the schematics:
> https://variscite.com/wp-content/uploads/2017/12/V2_VAR-MX6CustomBoard-Sc=
hematics.pdf#page=3D4
> There is an LVDS-to-parallel converter, SN75LVDS82, which should be
> represented in the DTS via the ti,sn75lvds82 compatible.

Hi Fabio,

I believe you are referring to the wrong schematic.
The linked document is for the VAR-MX6CustomBoard,
not the carrier board used in this patch.

Also, this patch does not introduce any new LVDS functionality
or hardware support.
It simply moves the existing LVDS configuration, already present
in mainline, from one DTS file to another.

No new hardware components are being introduced, and no
additional bridge needs to be added as part of this change.

Best Regards,
Stefano
