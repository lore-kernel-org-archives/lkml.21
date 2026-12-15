Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317231;
	b=2Ki4/07MoiwTsmPVQg3uasp77JMqxTniiW70Vv0LBNR3dBOxMoC7/vNYoH0q3w2FK7lD
	 Ymo1Bun7RkhYXQ5r/PqY4nPLChpq1lynvAVxfG2pK9xMlqWI/vdYMAVh62gwIvDyiaPri
	 tSbp5SSlTE1bBZeCY/UdKXXPwwVWgCMU6CLQO9o8KO2phjr0PcCUxdCYIwU4HJpKAPKlu
	 woL3hCBbvAAygMnd0x44zm6rqQqeI18Ew4U6kliew7HRHQVjdO9MTulzhRGpFpIAytq17
	 liu9LMIsI+FzTnnA0qmzTXc+QK/fV9vY0P1+FtfDpCpZTe1DoNQCnC43uAnVWtsXA2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uY8/E6f7dWF4Yostb93ziA55me+BB28x+6IjNj593VA=;
	b=Qle3zwoKWkVFpQjya5cLmNgSTMFnhz2rK7QmIvfSVqsM8btrMOixQ2dMADSv28hUltO8
	 EurANSqAktXeqN3EoHHvUcxm+c8Q/7OFDTiVcXIbFN3vZ3vFhGKNOY4PSB5H8k6BjQx9a
	 Tf7YBNTqPfu+DP+oM4B75FP2C1JB9RITRi0kc3FUAkFjTZO/KsfseU3RtAc8oBQalZhYB
	 T58liGozj/ykWnMTkQ91s938QQKTpU2R4uYxV8l7KLzLkZnfjh6lXS6hiPOdLgI6dg7Cp
	 uRky7/CCRvXF1AlEikcwZEKqppF84gv9wB7xjceM4PsM0QKNuU76hBMuM8VUKogaY2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="auydA42/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A08606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=auydA42/
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-6804a308d57so470807d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:47:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797317229; cv=none;
        d=google.com; s=arc-20260327;
        b=PoXev3f3JHuV1I3oPUXC4RGWRJn8QyfGzbp4n2rdmV9l561dLWfeF6dFRxV6Rmev44
         z+qNNABvoPEuFX/uVToI5NDscknn/RSbLGPKY6QKn0OOgD3wMf0X3sw7LXth1DqOogms
         6KXCZBNwoKwDnT52w/MM7Q+dMsjG4Ez3eKHOWuwisJBYCXxlQo8T49MdWbMKC0QiQ9G/
         c6ZJRHriQ2DzHlBSfKV0brandSsKHasjggvhbhx4QHqcy+AfZlwyGxQoRfsaBgU3tGTi
         J3kHGH4RoQ6WM5Lx+r/xKiok9r99jV4LEKbKw8krQ1KdfHSj/qcc8kPP7yqeltodueR8
         oe2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uY8/E6f7dWF4Yostb93ziA55me+BB28x+6IjNj593VA=;
        fh=vwb4XM+8nHGudxAKFg7Ebn9mObsgtHLq97VEEbAYNwE=;
        b=oDrGbqER1MNMZZoWf9X8CJjnaWv30rIL8iImpQ9afNWSxAK9FGv35fZmOv4NvVLZWM
         yFhMGu3fm0evsRUx3XoVlnm4+fei+IZgcLX17RTJo5o+5JFKqA30Dk1AcqabCjVyvMxW
         Z3bVdJsxhbf+TALz7kvyEDSoHNauyMUUzptF1D3DRnMMGgoPYBPgJD80r8W3/8zgfd7u
         15Xw3c2wOzkbJcI+GIO0KJhqUSvG60CNp0WNwFW/SYwF9MDSdeuvQudxaFM01qLNcJ8/
         9fNZjWj6cAaxk3seTewTjL4nrq/0arI1MgWtcO8TbaQhv1PZ3uarfKzyOultgjSXpqLX
         4D4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797317229; x=1797922029; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uY8/E6f7dWF4Yostb93ziA55me+BB28x+6IjNj593VA=;
        b=auydA42/dYawWykJuaa9PnyrNveMY79dJPzcob0d2IiNTnG3vFoDb9LJ6YgvMPl/ek
         bRef3NbJkQiE3Shbup4vme4NtfouWlflHQZAYNqFacfaqZ9q28JWNC9/C6knqRgJvQQS
         2jlulhmkswhNEsxoYxEzIocz/DdPptTQuCpgc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317229; x=1797922029;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uY8/E6f7dWF4Yostb93ziA55me+BB28x+6IjNj593VA=;
        b=up7A1fMs24ZspUOpiK1nQ9tm0nQG0pRfZXd0of8/2DSsg+cyu5oTgt7PZwJ8xZJRbf
         7OUNw4qHVos77SFYSErNqvZsZp49PnEP8HQghtx1aoz2jJ6GUcVyH8FhBv/GEurv1HXX
         gcCpoCpaBwxpk00gGp6pJAc9KlsJawIzBtlMVnWg2qtR2H5Bx+349pOtM3UHSx/+ohoH
         J0b2LM09LQErNJ/6R7Y3iV3BQV96TMltnduomPZ/w7+muLryXeR0AsVJoumqJoZHvmw7
         R4PEIk/z3anotN23WYY5bMTjd4Wjl4YGZazWFPfdfFbD7UfHBeBnZO13qrYN5zQHe6ID
         elNw==
X-Forwarded-Encrypted: i=1; AL+hErEJSIyUjZwPoUEMl42wKSgrx88av7pF2S4gB5XyWYEmOX1B8sE+ySwiJ9zM4LSG/zTiCWcKLc4xyP2RtfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDWyuuIYoIHxXSNfymhkbKeSc5hEbSnoVvI1ihVXZAq78ELxgI
	pV1q874r5ZKZ8emQ3tXaYrA5Ck26DJORgozgEuBOODpnYYMODcbS9zCqNzEw7nZNNEh3Pj1aErN
	WxxGXFzLt27R01Z5Pk52kfyokWjVSWDcakpjXXiYq
X-Gm-Gg: AZFdTZeCrEiTx4UvIFF2woHSy1Fi79mXYqcgLg7rxTkdt0HWv8AYKD6mWLR8XTk+3DV
	u7GNqMKUnKM5Y/F438nUfv0h6sXwf/LwS0bTz1LA1McjghYYO7HUlGOOfZghXQ63TsOkBWm53Iy
	WT+RcoZRVSqCocEF32Oe04dwJHSbZixbIvjIvndcHWuWGCV6J9A886vg7D2QRUoTIL1AdhK+uYo
	Pb9KqlC+jUfgq4usEMn39DYnDz6dBWURDLxi9yfQLikVlhcc+mmUyfOMt7P/KwUxfygoHQoVIYG
	OURUN73EeW4sKDnV664ClOcMrkEksnuwo2Wd+039XS6YrAQYQq9m9L7yjIRN4AfqUmy52rnpl6i
	eN5ZGFOjrM+YO5dhLRXDFsqLoCgkaBQTBcZJIrw==
X-Received: by 2002:a05:690c:e20d:20b0:8b4:f757:6ff1 with SMTP id
 00721157ae682-8b777889942mr23832267b3.40.1797317229205; Mon, 14 Dec 2026
 22:47:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-fix-hs400-clock-v3-1-7ea08df40078@chromium.org>
In-Reply-To: <20261201-fix-hs400-clock-v3-1-7ea08df40078@chromium.org>
From: Athira Palliprath <palliprath@chromium.org>
Date: Tue, 15 Dec 2026 12:16:57 +0530
X-Gm-Features: Aa3M54oFFpSP3g0dycduQ1fUFJjr3SniaaK1iLTOabcD8kvBMgrPZXgWnp51dAw
Message-ID: <CAMdUbCOgmzd9nLtu-0KCDk6Xkz-xRHnZGjtOkfG+fz709aXswg@mail.gmail.com>
Subject: Re: [PATCH v3] mmc: core: poll busy at HS clock if CMD6 errors in mmc_select_hs400
To: Ulf Hansson <ulfh@kernel.org>, Ziyuan Xu <xzy.xu@rock-chips.com>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	palliprath@google.com
Content-Type: text/plain; charset="UTF-8"

Hi ,
Gentle ping on v3 of this patch when you have a chance to take a look.
v3 adds the EXT_CSD_HS_TIMING readback check via mmc_get_ext_csd() on
the fallback path to confirm the card entered HS mode before switching
to EXT_CSD_DDR_BUS_WIDTH_8.
Please let me know if any further changes are needed.
Thanks,
Athira
