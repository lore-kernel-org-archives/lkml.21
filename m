Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288229;
	b=xf2EZysXDUrOxGTo4lcaOXxGBwyTxTpF7JhKY77nZLE3sS3JD0UPQ1dsvCo5vD1poFlW
	 wEkgJEtVjXhnun/QRHokTWKAQPP8IFkVHIlbkkkWdOSAqcM3NEdXSR70HkI5i2GuDk/+X
	 Fd5ek0SVHwze795wYcNoJXUd4HoMd6cqFoH8vHdrlNepc29EXxfKHzbdiA4WyFWxB5t7U
	 R94+AfoLVP5i3zHMEMcqlz9NNH9EneyWkmsLEbIdXKbIj56fqTs3C2JDnVTvwCvrzbqpH
	 z3C6RErk/0XDX5fHPa7ogkPnMilVLN4glrj7wvH4WI6e3I6QioNST+kUkddQ7dRUYVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
	b=RyzgzuWt/xk8Dvq1r+v1ZUL5j3UlVm66HHqf3g9yisJDGh7/qIWYLa8lPrGhEmonKDiF
	 PmaxmAvp3w2eabgDvJo07yQniWpG1nzT9aiulYcZTFFQpPeamVDvBATp+KznpcGvnzPv4
	 ZCM7QN1MEy4HAFo8Gb1SdD1hKngLo0xKGKlo6sUR6Wm40j/zFsazNHXekFBmI8dzBWGM0
	 oRZtBjYPkWFx75bjPLVYSUs1b4jNY5gEIPFENW5ph41paw03AcGjiTBXPSj/ZiM49QADc
	 kY/mlKgVj6pYX0INnuLjt44M+z8NQASTMCKOEPuUBDfS5DpwH8pLjAObAMcoc/WI4eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gu4q/FQQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CB0606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gu4q/FQQ
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55eafee7931so457891cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:43:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288228; cv=none;
        d=google.com; s=arc-20260327;
        b=MH9qrLwUS9/v2LQqS2k+exMAxl6WNNVcOwMinx1kRWzKDVElI7YBaxzgqTdtnw3wsr
         x840BvPCyzqCflrE+OQKDPa5N5YsNVquF4xnjabkqTrT8gb3gbCoUKnpNVf3GH1nI2nn
         B/y25h6m7ZfLLsGBp0J/UPX6YOMCKlsosxje6/XJkh7GtjKIHEOZIx7UpWRQW7drSSSi
         TBK3lbQsqhpoxK9O3uH0bwCuPlLdMOjd2bdyUdMwIPh8sn9LYuSOgQQF4pn0xKw09g9V
         RO/bGI/+o9n09MpkADDJUkT0cqHXw2cNBZqKh+G0nlO5cLmUaOCdxLQ7cKHp0GfKBktm
         JMfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
        fh=atC/0rVzVVI31JG/VFfUZXiRPBRJOCjc9CZ/wiT9tIs=;
        b=ozYlxK4oYzqw5ZyQxuWPC2fkE6rj/L48FOjVFjE5sWFlCVWASri3CtW80NzCWldbMR
         Ovt6CF8LW798/MIYylpBKQ+VCRtIzB9MqS3Db3JLR2LVlpmAnYUJvNCyBvOVTSIhP7/Y
         IzlvXai/lquEMgLgl6POjUHSXFiMmF7kqEn0aBROpxG5WtxRkiQqkVSy7I0X5qz0lIRM
         iVvfjjfE9gkEprXicP3d+ilFuEkyTz7quHkwlkEiNhxwymI8aveHrgQ4um99pz2BnsB/
         POKfkfZGSC3Png9kepxEnGEZrcNDEU+bgkp5sMe0RhGzdllAkLAgtm8XslifGn/NUlr2
         mRMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797288228; x=1797893028; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
        b=gu4q/FQQ+qryCmRdpu8r+1KADy/AHJwfpdKHw8TXW4G+JZkUffrMzsUOuaorEluYSb
         DEZ+Mr6Wh4FUR1c6IJGEbgpy78blZdKwPvjJoO+BtcmS9uiNvq6JrmpB9p7zvehd0Wd8
         s8o1IOAL8lBNemZjf2YycvTUjVBtRJssHaqqGpxM2vGyziKsCGrpy+sLQ73JYY+UKuH2
         Ub0htxSGJ98T8hjGTNsFoNqnM3QQ8KffNA4wXEBI94rEj8maAZvkX9ulvr98+V5yOmUY
         53SyLHd81SsYIBbSYN+9W4DobBmjl+qktEjfZb/x1lJ/L6jsxJnbFnVxrU3ZEmmTVSqK
         KRCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288228; x=1797893028;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6yi89f+cQbTWwmf31Vq6cbrscXSAjF5iuMhGganhxHA=;
        b=lIZf1g0ychFc2pUVOSny0F7LmsdAZh8UlUX81F/mP+IpxffTIldQDeHzvqBhoS1fAQ
         yu2Os84nzaRF8jkMd8wShSWWZq1wo4FL3BTzzoUOyoWkodSf6apxbXMZYCTpLEtwkNrn
         uEzMwV1yiRw4754EgtYNuDQma/uCWixY1w0EVecaHhYbtd0xxbpbo9CBnPGEVU8dXGHx
         c1iMOzHgRo1Rgzx91qwUyhmmPfyzrKRAvsAPNhsxBXlPyrFlfyYYVHcmDPo6whEdUGOx
         ZVPAZ0T2P/8fDix5h19RNA8dDZi2rYKvfvyuKiAXlUEusVmAWCd4mi7KeEiV7sNW4HL/
         cVlA==
X-Gm-Message-State: APuU4Z9WAruCKkjCB7VxUlL767UtBjEgMCsopLPwsUhBWlc6y28OIiZa
	aB88qgPWX4POenm8BeoGahq0N6f4Lrx7eBcZfSPSKsTZ2ChJ8nll8gXt59hA/8fgebrYjmhykpt
	mfsdMGfWpa77OA42AZwheo28aEXJ6ucU=
X-Gm-Gg: AZFdTZfAsNbUU6eVIkkBiBsTiJCmr2dG49vDZRFW0KS9ZPArWQpQOfA6dXtXA1zgHOP
	qth8pSlmmk14NDraYM1YBwjdhbhSlNaZ1fPWCaB7drKQBYpyM/iK/3xc46qAsJMDaRmGv6571+w
	qHx0Lxr/3ou3LkUeEGz0YDZzFxQK2pgCM1zah8qNijNg3SaL5A4Y+892cEwXvssFbBq2UZRbKy9
	oHRx02q2p1tfzRRz49nalvBXPpYiw05JHCZ45nfx5rqiiXSXcXizyIAaIoksNgFrmqfHrGoTuO9
	LwGbof0GQcQ9uPVoRUnIbABW2xzn7zeDy23fElQDoV63DK4KtOkzoBnBmC/5sjA52+SWWoko9Jc
	t5yNUlFzJ+ng3snouTYd6VUYQLGBZVOqGMIpDRLuTAFhWTqQZ4C8bddycmlDAAACq9UXOX3RhXe
	KYizBokjgqzwKz4+K3d9F3pM0=
X-Received: by 2002:a05:620a:f04:b0:94c:9c60:bf42 with SMTP id
 af79cd13be357-94c9c60d207mr576542985a.16.1797288227576; Mon, 14 Dec 2026
 14:43:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com> <20261214222318.17420-3-mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261214222318.17420-3-mohamedahmedegypt2001@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 15 Dec 2026 08:43:35 +1000
X-Gm-Features: Aa3M54p89lpWgTDSPnU0T8La53nb3-s6YzHodx2f4qvyWxU5Xxkb0CVEjOz1zl4
Message-ID: <CAPM=9tyPtsXnmhHW9VqEaZJVHpSc0OqhXO+qqMOXRWEJMu+jOw@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper
 and Blackwell
To: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>, Mary Guillemard <mary@mary.zone>, 
	nouveau@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
> @@ -0,0 +1,45 @@
> +// SPDX-License-Identifier: MIT
> +#include "gf100.h"
> +
> +#include <nvhw/ref/gh100/pri_nv_xal_ep.h>
> +#include <subdev/gsp.h>
> +#include <subdev/timer.h>
> +
> +static void
> +gh100_bar_flush(struct nvkm_bar *bar)
> +{
> +       struct nvkm_device *device = bar->subdev.device;
> +       unsigned long flags;
> +       u32 token;
> +
> +       spin_lock_irqsave(&bar->lock, flags);
> +       token = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH) & 0x7fffffff;
> +       nvkm_msec(device, 2000,
> +               u32 done = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED);
> +
> +               if (!(done & BIT(31)) ||
> +                   ((token - (done & 0x7fffffff)) & 0x7fffffff) >
> +                   NV_XAL_EP_MEMOP_MAX_OUTSTANDING)
> +                       break;
> +       );
> +       spin_unlock_irqrestore(&bar->lock, flags);
> +}

I think I'd like this split out like

https://gitlab.freedesktop.org/nouvelles/kernel/-/blob/nouveau-bar-ltc-changes/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c#L44

I also don't think we need the spin lock here, the hw design is suck
that each thread can get it's own token and wait for it independently.

Dave.
