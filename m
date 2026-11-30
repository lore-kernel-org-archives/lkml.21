Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077171;
	b=vp8VwXWz86P1MHV0xc9a+tqtMP2QiPHjVdgZNA+k3N9bQQlddGSVOZzmtAXxkPbkp1Xo
	 ZDjZAlYf84G/4fnF6MDcn1DKhaUZdQPKEBEtJTgw8eulK3VdiC8LROwD01r3OSx2U5VvO
	 EUYx9lzzJnUo/5cZ2igld+CMPboviPmehSoEr5H0m+qLjPIggGn2XgffiZSznItYaw8g7
	 gFPhEORP45TQ2kakJlOVedX3JzCkYikFPPtEstMsuXMKEl19SzJ7+hKeOP42BxKWnBqBk
	 8TbsQoa6GRW+UNF646cD9UkBIyNf36p23ygu21snjsFgjCnT+sCVuXPktT+jJhW0R9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wTd5f3r26FTWB/mMxboPGaAGJF+mYFccplt1hMP9x8c=;
	b=aeCXCF9vJeJ8yR84znxaHBf7jxM+n0kg5pAHiTxsDs4f/fqzju6sFTRia7AExPyDYbee
	 D4d9AYIhW5jXHtHwSh74VQlYbBKWV8WnFomxDdjjn6re/j3Y+zQ+gSb/CTcbcTz+AKbl+
	 mmLkeaWLUMFlhiR5rPKo/S3gXL8M1MCMkv/VkoXHfP3wLcrd+izY6kqxdV1tyya7FG9Pu
	 mrddW/g1xslfbHociBE/xJFAxZ1wXS4bcR5q1XyHmONEJT6foXOWCtv7RP78xkKhpu/hh
	 AQ4xE2WwK88UEc7cRZqtmYuhD86xfEjZ5Rkpf7v4/3qBRgL3zX9y1MuB66uQwRjyJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SNko5wZt;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCAE606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SNko5wZt
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso9138441e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796077169; x=1796681969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wTd5f3r26FTWB/mMxboPGaAGJF+mYFccplt1hMP9x8c=;
        b=SNko5wZtzs3eKdu+axPgKBHe1TWZHSBJFjbcUBkvx8Yf1qhIaHV4YavVSy0tln3/D6
         k4b8dOL4RHy611HZKa4t3E1KxeQb2szOgUyhyZ/35VYWLJq5subC+J3+zNS7qDo16Edv
         NlR+xtUpRnHR24sCXnA6EZi7iA59lS6Y81qyA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077169; x=1796681969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wTd5f3r26FTWB/mMxboPGaAGJF+mYFccplt1hMP9x8c=;
        b=cqDyXg0bkuuhbm4apKvlWGM0NNMEbZsFjcaUjr1Z6VPfMppEbN0yyuJBlDqE3Q/2aG
         bPVCt0YouZAWFr2+yNEqsZcE5nfBRrtdOaOxpJ1fiCKxNWSBD2em8DkMxBUfvSsxP7Oc
         2Ox7Y9Phev2VUhK2qVNZbQ9IC8VxpdAyaTFT0RwdhOz1M0XktromIGhs7GkPh8M0liHV
         QwpWDwqvPycIm3hFdMh378E/HYO1p3YhXGeHF9J7vGjtcG8cY59lM2hanwW4uUDS6zOZ
         u6fJDwQmdaYeGdI37QiQhGR9H45jnxEkedDRlvq3xATC7EYifVnaL2eQbBT6fEgLuqEd
         Mrfg==
X-Forwarded-Encrypted: i=1; AL+hErGlJVi586tPWlxKDct7+xYSkR0Xos2aD3RD1B9lsWuT0j7ksYjz1fwPo+58EpurN7qRhNQsaA09z9LpnLc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gKOPU+MEs2HHXNh+/LZVrrTvPA/1K4dCnFc8cwa/ZbPlo4B2u
	VdXWxNAIZURkQEE6Nzwa4336PP0vbtYlL2TxWnAAwi2jv3EjHsGWcp7GtYCQ/dmT0kyB/uhPvsA
	BflhFzOGI
X-Gm-Gg: AZFdTZdNGEYFuX6J/umvlS7AxSr1bEYiX/vUcaaD3PWCCqW//pW3kHSH3IaaWQ6sfut
	KMlvYlRgbLmkbNNl9BYpXVge3ks1LrliVMKC25KoDj1BY3dNfI6L1jY8sBBdtWDnDmeFcUfEIEs
	MATiZX9roAbBNQ7vS+sHjz3l2zdVk8KBfnomXsv5CQ/nyWgcFcqsX8OotOd+lfpvi7X3dn3QjE3
	RSWMQdqj4rJvpaw45j8XtyR5Sv3iH+VDl1Ex6FVyWlSMZ0YJhQK8xr4RAYu2tUWzlqt2UjDM0r+
	1Hvkd8s0zoGzrsAtZtdpnjSc1p2eKaAqmQOiXCvgqaH43nikz2pUeBWIOSX9vqIFG/OnVktClZG
	6hKXMb96Q7E+d5KuPV08qC6RGtdmzQbA5j38CS/hqONRzpv5AsF4mdC6hlMImAbMhLCym2FRi0k
	+rtsce7/tvkBCDe5++ietUgLAAOoMOM2wHxMqfi3d4DLwnfNzAxXfJsG899v8gj/IQpjwk4zOVk
	lnUbAmebRO3bgOU2f/MUkhV0T3ynYZjmNy5egoAg5ivzJGO1xoi3Npm0QM8aPUbxysvDIDBYc2J
	gzp7kccCVm8m5X01XbzfLn0HQKNCl8+WYdjibIBT9mBxqN1v/QxJSIyHdk8DD8SVkW55/w==
X-Received: by 2002:a05:6512:132a:b0:5c1:acf1:337c with SMTP id 2adb3069b0e04-5c1bc884041mr8788991e87.36.1796077169566;
        Mon, 30 Nov 2026 14:19:29 -0800 (PST)
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com. [209.85.167.46])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c348444b98sm2161838e87.74.2026.11.30.14.19.27
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:19:28 -0800 (PST)
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso9138423e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFdEsJs+CAl7o9ef+6br99qKcLI/LlyHzAK/LUokLq+7iGRGBSU91NjyJOtfG/Z3r30xkfMKuzVy8O80cc=@vger.kernel.org
X-Received: by 2002:a05:6512:3056:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c1bc866c06mr10698774e87.32.1796077166840; Mon, 30 Nov 2026
 14:19:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130124711.75164-1-hppiscas@163.com>
In-Reply-To: <20261130124711.75164-1-hppiscas@163.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:19:14 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Wr4nT5Md8Tz_DSCwJRB7cK7XDr0937ivDDxBvMWdK3Tw@mail.gmail.com>
X-Gm-Features: Aa3M54oiHaWJlF6C9Ihl54MynQp-v51WyeIAWSUdj_dSq2voxpKYYSiA3r4dtR4
Message-ID: <CAD=FV=Wr4nT5Md8Tz_DSCwJRB7cK7XDr0937ivDDxBvMWdK3Tw@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 4:47=E2=80=AFAM Pengpeng Hou <hppiscas@163.com> wro=
te:
>
> parade-ps8640.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but DRM_PARADE_PS8640 does not select
> REGMAP_I2C. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
>
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 692d8db0a5ca ("drm/bridge: parade-ps8640: Use regmap APIs")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
>
>  drivers/gpu/drm/bridge/Kconfig | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Unless something else comes up (or someone else feels like landing it
sooner), I'll plan to apply this to drm-misc-next next week. This
doesn't feel important enough to land in drm-misc-fixes.

-Doug
