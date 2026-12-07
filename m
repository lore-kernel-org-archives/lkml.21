Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680323;
	b=I6MSku56wqw5LhNXhOCHZxraqtp04Ol0bxW40eeVWgVbt+47k1rytSWXNND0KVeluUk6
	 FWyEDPQDT0+A7ZF5BfKG8ZKU/myLYF6B0IEGuX03JtHhp0eI7MCAbjgmrgU72fkzGNtfh
	 ectp9h0c+3ZL+GnQUJafRHwRarjRP+o00cEV/N9M87brb79vejAtae9r84grnRSzQDyeE
	 oDtjpzh1jPKC7JbWlTnJwowd7Y6eSzV07pE8uDeJn25N2/djdZhJKP3NeIqYYu/GpZKSv
	 iP43wSQk6TNueIpS1GuU6JJNrOcErWZlkghqLjZd0B7LXHYPkBVK5E9djop06Xsiofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XZa+vEPWQfVzSwQmrivH7eZ22ZAsHfqYsEtHXo2Tu30=;
	b=uaS3a+Hf5tGqoDZVswCZCpcJfL5lIEiWx2+uPdBjfsBxol/wWnrTHMpWQ/1+9MBomBQV
	 aTqTYerJhSkBctYXSqc/6qIK7wU2Ai+7l8gy5zAur4uA4UDO/z8DcWbwKdrvV/HVd+d70
	 mtSsPx/Xa9rzYKVWpPCuo+pbD4zEc38AxRkcTRP+8GWgvBNxdx7DNROi9/t8iVlnvEbgi
	 fWX34y2USA1QFsCd0nbCZSf0eNw8+bwzdK0y9ynmOrduZ/cHe0xUZceZ5xQQV6/EEICE2
	 6e02BGQCYeOBo8rRNjKPlGRx2HCNaCv2qZJ64vqlZ6WGqSQq6uA6bb6QECnpJdAnsDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WYcxeFvZ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C877606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C877606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WYcxeFvZ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5545be03b2so322740066b.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796680321; x=1797285121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XZa+vEPWQfVzSwQmrivH7eZ22ZAsHfqYsEtHXo2Tu30=;
        b=WYcxeFvZu7ipUQJr4RQWHhcNh1CzmCbtjJTaNbVCR6YgLL6of/rDsrlfQrRv1zdFvl
         NJtsU0cwxYJpVFsoQ7OZ6ae7w3cLqc6I3NMoqVztaARnHWXPeCM/ae37gygddNVhPzNM
         xWUZh6//S7lI0LC8Bt3gKPqurlbTXEsuLpmr4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680321; x=1797285121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZa+vEPWQfVzSwQmrivH7eZ22ZAsHfqYsEtHXo2Tu30=;
        b=dNinDioTDC7sC2ZlO1F5PXwtdqWdFxc6Uddh10fooJAvYXIz8yejh2kBFAW4sTdj/l
         iIM4Ez9gw3EkUiUY9ZJ1VHCAQFZ4wly6xS8tN87g1AS/HkVDFVvSMienCs5CTsEMfEV+
         Bg3Eywvr5uAd0OZVkdlsxzlWFAHWQPu1mfa6H3oOIPCwOPG1PThR4AKMmrhxTm8oeqsQ
         GySzhFgl+mYFRgy0M7ZkUJ0WMa/1Sb87yD/E4SSK/ZtFyj/8zRetr146a8baByzj6E6q
         /3PgKW2OQfK+TkAA4gC/cGlYWIT45uYfKO1xeYlDXnaVgBu4CK44THIH6TbEoCWKTVCW
         3izA==
X-Forwarded-Encrypted: i=1; AL+hErGgTIQVSvY/8rhnxulgmnAY4Eg/TumF8V1uF7KO1FXMSg3TTB7BTFR0rNewnFwCaswvUlFDlrXp7XhaNfw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fa+ploWxORhzPKv3kDZW42AhfZcdPzaQuQa5YZ/xJCGgtvMi5
	zLFGrx7Fct4yKu3XqZv1LYczcVRLgyGgagB9jQ/vBHJjr40HFXVHprkLl/WOP5qDos5igt/bssr
	5V59oFA==
X-Gm-Gg: AZFdTZddtqxQWqO6tLs7Hbjt57ODE2bt51hyJ9t00Xclob4sENtrVyu4y73LKKVurrz
	0mPqfBkIo+N1Or5QvzuAY/EeldJndGqn5zb6FqFzOTEYoA+Q2f/9Sz+MIHPKtCjdMfTNN8FNGhi
	3I4zQ8gXlNKLFBhxcg6i7OovUq7zrV6nMUQYCJLvHjdNNjWn+Bb+gjLB05fZex741WXPjiLEoz2
	FqHfLjctBt4DwMi3kVMaZOSzoVhlWur6vs1IrX7HYGwPSVLx98NrPPjFPYzwPSBjr+C9UVB5gRX
	quujMtSnJLvcQXc+OSr1bDGPBI6DGsx+Zvo+Gxd93lPjXN6mFXUH5MotiPDNaHXN26eRAO1Kunq
	e21ny2ntOSk0AoV6LwNEoSAuSo+qrdCWYmmeA7X0dRtM6DU5zRsblEXH5gxbXlDGG/93rZLVejQ
	xWUgpy3BAI1gaDaOgStlIf4Xe0uU8y38lD3+hNJx70T2bzOPM75YtGIiUjPxAm6rB2WyT+pKWzI
	z3dogNEuJlVI0Li3RU4kmKl0ED0OCxZX5jUehaF04qgCantABi05AhwHcrLOaNH9rpl91gBj/wY
	hyIFTqtZlDtbagiwJH4g6M46TewS9RogA1A1h9EAkjRyPls4yxjYSPQav60AH+qTu3I=
X-Received: by 2002:a17:907:d29:b0:c4c:eb16:4014 with SMTP id a640c23a62f3a-c52619f7e8fmr826306866b.1.1796680321447;
        Mon, 07 Dec 2026 13:52:01 -0800 (PST)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com. [209.85.221.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm465540266b.30.2026.12.07.13.51.59
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:52:00 -0800 (PST)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2130222f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:51:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF5BH/vzr+vBQ2lnEanUNiZHFXZZlCNnuENsAuCmXKNk6hSrHsQXjXOu19OxhKyeF1vdDWZ5N2CyRcvYDU=@vger.kernel.org
X-Received: by 2002:a05:6000:29d6:b0:4a6:5a2a:f5a3 with SMTP id
 ffacd0b85a97d-4d1e2b07835mr16096540f8f.3.1796680318696; Mon, 07 Dec 2026
 13:51:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130124711.75164-1-hppiscas@163.com> <CAD=FV=Wr4nT5Md8Tz_DSCwJRB7cK7XDr0937ivDDxBvMWdK3Tw@mail.gmail.com>
In-Reply-To: <CAD=FV=Wr4nT5Md8Tz_DSCwJRB7cK7XDr0937ivDDxBvMWdK3Tw@mail.gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 7 Dec 2026 13:51:47 -0800
X-Gmail-Original-Message-ID: <CAD=FV=W55FV6iPdTmY5unTpmki3VToLcNqcDsEZPi0zE43KF6A@mail.gmail.com>
X-Gm-Features: Aa3M54qUU-g1O8mi2J-FsEK_eK_oqaDNYJVyTsMKKXT3FZLEFP-q6M_6RLuCLUE
Message-ID: <CAD=FV=W55FV6iPdTmY5unTpmki3VToLcNqcDsEZPi0zE43KF6A@mail.gmail.com>
Subject: Re: [PATCH] drm/bridge: parade-ps8640: select REGMAP_I2C
To: Pengpeng Hou <hppiscas@163.com>
Cc: neil.armstrong@linaro.org, lumag@kernel.org, rfoss@kernel.org, 
	Laurent.pinchart@ideasonboard.com, jernej.skrabec@gmail.com, 
	luca.ceresoli@bootlin.com, maarten.lankhorst@linux.intel.com, 
	mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Nov 30, 2026 at 2:19=E2=80=AFPM Doug Anderson <dianders@chromium.or=
g> wrote:
>
> Hi,
>
> On Mon, Nov 30, 2026 at 4:47=E2=80=AFAM Pengpeng Hou <hppiscas@163.com> w=
rote:
> >
> > parade-ps8640.c initializes an I2C regmap using
> > devm_regmap_init_i2c(), but DRM_PARADE_PS8640 does not select
> > REGMAP_I2C. The driver can therefore be enabled without the required
> > register-transport implementation and fail to build.
> >
> > Select REGMAP_I2C so the backend is enabled at the linkage level
> > required by this consumer, rather than relying on another driver to
> > pull it in.
> >
> > The issue was found by our static-analysis tool and manually reviewed.
> >
> > Fixes: 692d8db0a5ca ("drm/bridge: parade-ps8640: Use regmap APIs")
> > Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> > ---
> > AI assistance: gpt 5 (patch preparation and review).
> >
> >  drivers/gpu/drm/bridge/Kconfig | 1 +
> >  1 file changed, 1 insertion(+)
>
> Reviewed-by: Douglas Anderson <dianders@chromium.org>
>
> Unless something else comes up (or someone else feels like landing it
> sooner), I'll plan to apply this to drm-misc-next next week. This
> doesn't feel important enough to land in drm-misc-fixes.

Pushed to drm-misc-next:

[1/1] drm/bridge: parade-ps8640: select REGMAP_I2C
      commit: 992dbbb0ad85ccc1e86df6d9e34955c93e65b367
