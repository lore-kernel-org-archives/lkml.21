Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354279;
	b=Up7wBqVI6C2r0oLyYndJDdVqSb9tZoWa774KLTzUBAn6l26UsprSXoWMb/fNWJQQVa3f
	 zmm9ftsFQPl17ti//XGNDVdC3P/japnBSE4vOy9e/rbVa2jsi2xHdEQ+3p0lU0Evq4GFI
	 ml78P5oNxDDzBKtdT4wLOkKYIRv34AxHDaN+uyEQ+UIrZ9/+jVArVNLCCCKTZUZLV0oxq
	 o7zHnKXDTm8EH1r0t2v4JKIQTI274V3LtszbIsTS+6thBsdK3e/vPEq8ZTkaRswQGWfV0
	 LmxhdrncnXwN4Sq+kLzjwZ8uecJQu2j6R8rSsaGugWp7dSAXY48i36i97cd6e4rlouw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
	b=v5L/3OGDrTqLXZ7pk+L2yM/OxewOF30gOfSe8KXZ16rpHauEhUeL2Bv3c5+8eBzlq8Fo
	 4coKQ4tbsn4Y5mXRWkYK3tu+Gl8ee9g2g+FFDShoiGTB1cGnqAFLFKH2UKz1jvKxwenYT
	 vL1fc2CEqecEONurkMDqq6JTOlV+Xm1K+zVQJKDp9716YdCS5jmwGEQN+5TilxHjYOuPy
	 KtxPfUWwxOSiZtiIawOolYTdRyPtczb/7LAsIfENadnr2zEHuBbttUqsd31ysotuYfDjI
	 spwD6G9wHzB1uk7erENirG+mzs824dmns7yOldvrTshXUK3D5ucXw9kCOYZ/mvx9TDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B5D606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B5D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4efdc8c20so8226067b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:04:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354278; cv=none;
        d=google.com; s=arc-20260327;
        b=coE9t1pBrSKzz3pG3X7b2NOVaMV/7T92b9S0aBN/OiFIk38FDqLX3+ctCS1lwhDCYU
         z/YcVSe/0TnwM32OtbvJwI2GNDY0vwa9DSZhkplEfaE3LYmw6Ekf7fPcPh02lJi2TMd/
         Kj2b9gVZ9Tfpw/pKzK8DnnQ16wW8i8caJVYgZRtw4fvQJfoUNj9ZZy3Nm10WsE9KHWeb
         30Mi+VcW3OnP7S3RnbazQfT4ChVLCmfe0H2/IFyR1boVCoWJbz1GUlcrq19BDV3Uxpek
         ZvQSeld63tMSQC+aIy/p3nWAgVfEswDJbUFj4q5U943DYWhTg/7vVcNnGAeCLtYP2vSz
         Grfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        fh=TRznR0zsSVtLvUWEv0ui35mc0XWOIG/H9y750SqJSl0=;
        b=MUQkVoQQDrCWKYEXmI3Y9MBms7Rbr5eEKheHlUT5LOKk8pKZm+Zbc1efZUrSZdPloL
         rIt3sKV/gzBy+ZGLWYOLx5zcD/INqmom9jmytPWYjXndZAuKm3P7qUe9IhZj6P+tB4cL
         3SKQ437DNSIQ11NOKYkiUOYJs8hrvDwnlfxreGpWKWn7AKqUWjHdr/0m/3a33PLKL/Vc
         ZjOSyYAhhae74eXeAr+6QWdWp7dhkZjpBu/Qg2m6m9kHA04uWzBghoq/ctUr4NAQCUhT
         O6WhI5KOLtWN8cUbmiofsxz0ZOsG/LyhMyTEJH/7rK5C1ny4WnBawtGsXZzM9edNICVJ
         u23Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354278; x=1797959078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=sclNsfLTGWcWAzy5On1oUZhSucUaSrd7DEoE/TFXSZTwPqE2dwhz9bvjjKuLeVGAL1
         TPPrl3d1w5B8o0xVxcg90qzE3iDGeH5YtNAFzNO1xv5vQd9WxWTqYipVfzygz48TGE+u
         adY0jfRXf4f+0ZVtAdjIky9j83opudRLJSzquUzh3m/NNjTfcDCHF5Ch9S4PMFq9JTYF
         CEqrV2nOMv81FC5/DLnzt9/6TPo/AZVeojLG58aczOm871j89eltY5ABddt5pF8RVt26
         +JMLdI3QXtxid0+PfO+jzDJkJkcASmAtWVnbQAKC2vn/NyTtjnYMCO/I5RqPynjMrm4u
         Rtvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354278; x=1797959078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=fzc4DhU3bNsXYN/JnqV6J/iSuriYkoYNDdgXAI9D9AD7LHMP9rR+iB/Q9M39M3dsLb
         9NfL5wBa1pS3lpVscRlfKQa2HOcwyKcDaxgqHjZ7pbmd9fMo6JVPoLhvcCCDCoRRq28Y
         7iV/j7jqKnMfSDQnH0yL+O6T5ATnM9hSgerIaBSGZpFcIrs2XJVMmsNbOvbmlpr2Gta4
         zlAlSmCqqs+/IvWAXRmfcZ9iC0XY7B0ztXaUDnZTdQBC6zl3g632Hufl9G6m15yw6Ezv
         KnVdfeC5QsBainWrUugf1yUjfQQjdTeZRx3NHAHydqvi17LhoY6xHgJmyDYZkrmKk7m2
         NhXg==
X-Forwarded-Encrypted: i=1; AL+hErH1TvRBA4g9yPJ6zVqHzfevV+nGQBLqVjB6duhbkb71sPzK0jOoDykqd3fZxZ6HVKgofZ2kH+rCqF6sWlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaJDCggOOdmQMoc3jThNn1d5sdRkELVnQE/Fz6mcsLr+8lZHND
	u8HSDLo08rLwNMimhtUP5hGOv6ixbV6eAdLpWyTxPMxB70z428smTalolBO69wHSSjESMHOY+ay
	4bkmlBbbPQOEB45/VZr+4jxmzYODPQkc=
X-Gm-Gg: AZFdTZeafc00a/DbCM0Hm2JOXwNeYEfmJH0FgBBv5iiCuAoxbHOzBPal82Ee8Xnszqe
	sifNT2Ax8MMyJjdaO5nQbhgoD4+UpTq04v1lSF1jwR5WzGr4IMz1JNOMigQZbnP/xzzIAK3EwkS
	LgCz2un3g2HM6I0wzm6cUP7ifmleYRH9pP9sK7qJbyEXvBTjD1C/ceqY9m/QH1RTTuo9S2SAhVM
	yNlLpsBLmrre8u/TSMKmznHsVZlrDmlTw1xapniDd4uY4kRAeWfpVWLPcMjGvApcqbyEQ82fJjw
	i8F4bPHlJM4olIgM1HcBrI4DMOb6V29++hfdedXpk+W7zWYUK5+P7sr2e3b5js2ZAcDucVtNuGq
	wtBA7PMdNWHs2KpY7/Kd+F2DynWBNaY6R8wZFuG+eyyGVuP+pP1iPiY3Mtaa8wAf02QAcyrpCA5
	CL
X-Received: by 2002:a05:690c:c511:b0:8b0:aba3:a3e2 with SMTP id
 00721157ae682-8b7778546e7mr48112107b3.37.1797354277871; Tue, 15 Dec 2026
 09:04:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
In-Reply-To: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 02:04:28 +0900
X-Gm-Features: Aa3M54rk5l6nMOUW4CJ6mig4X6vRR1xDCKpM_QUr0cxnu95fanPyG0kI2o5r1WQ
Message-ID: <CAKr_iV4fwV_4o3d1B6RKjAY8VKZ2TukDk26uFsVfpp=E_Mdkog@mail.gmail.com>
Subject: Re: [PATCH 0/6] Add raw camera capture for the MediaTek MT6983
To: venkat.yadlapati@yahoo.com
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Venkat,

On Sun, Dec 13, 2026 at 5:39=E2=80=AFPM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> Raw capture through the SENINF CSI-2 receivers and CAMSV DMA engines of
> the MT6983 (Dimensity 9000), the HI1336 rear sensor and the AW36515
> flash of the OnePlus Pad. The image signal processor isn't used.
>
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> Venkat Yadlapati (6):
>       dt-bindings: leds: Add Awinic AW36515
>       leds: flash: Add Awinic AW36515
>       dt-bindings: media: i2c: Add SK Hynix HI1336
>       media: i2c: Add SK Hynix HI1336
>       dt-bindings: media: Add the MediaTek MT6983 SENINF and CAMSV
>       media: mediatek: Add MT6983 raw camera capture
>
>  .../devicetree/bindings/leds/awinic,aw36515.yaml   |   72 ++
>  .../bindings/media/i2c/hynix,hi1336.yaml           |   73 ++
>  .../bindings/media/mediatek,mt6983-camsv.yaml      |   68 ++
>  .../bindings/media/mediatek,mt6983-seninf.yaml     |   85 ++
>  MAINTAINERS                                        |   22 +
>  drivers/leds/flash/Kconfig                         |   14 +
>  drivers/leds/flash/Makefile                        |    1 +
>  drivers/leds/flash/leds-aw36515.c                  |  392 ++++++++
>  drivers/media/i2c/Kconfig                          |   11 +
>  drivers/media/i2c/Makefile                         |    1 +
>  drivers/media/i2c/hi1336-regs.h                    | 1026 ++++++++++++++=
+++++
>  drivers/media/i2c/hi1336.c                         |  470 +++++++++
>  drivers/media/platform/mediatek/Kconfig            |    1 +
>  drivers/media/platform/mediatek/Makefile           |    1 +
>  drivers/media/platform/mediatek/isp7/Kconfig       |   14 +
>  drivers/media/platform/mediatek/isp7/Makefile      |    3 +
>  .../media/platform/mediatek/isp7/mtk-isp7-camsv.c  | 1036 ++++++++++++++=
++++++
>  .../media/platform/mediatek/isp7/mtk-isp7-seninf.c |  395 ++++++++
>  drivers/media/platform/mediatek/isp7/mtk-isp7.h    |   21 +
>  19 files changed, 3706 insertions(+)

There is already ongoing work for MediaTek SENINF and CAMSV support
(targeting ISP 3.0 / MT8365) [1].
Although MT6983 has newer ISP hardware, many parts of that series seem
useful.
Have you had a chance to look at it?

Also, AW36515 and HI1336 patches are not related to MediaTek camsys
so they should be sent in different series.

As someone working on MT6589 mainline, I am happy to see MediaTek
support in mainline kernel being expanded. However, the recent volume
of patch submissions (not only yours) is exceeding the capacity of our
busy maintainers.

[1] https://lore.kernel.org/linux-mediatek/20250122-add-mtk-isp-3-0-support=
-v8-0-a3d3731eef45@baylibre.com/

Best regards,
Akari
