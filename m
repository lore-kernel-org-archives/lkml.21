Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939448;
	b=bpby1+/cVtwxGD4KXRdkpRpz/3Gq1MJKgBkJ079vC3nuoMm98BpHaX4NkdbOjQ1qlAQL
	 3PhzS8FJcVhJ6m0H8MMSk+J9yc+uzxTPCyrORgoCS4zrEXQFOPRuZo6LLaxdilQoMLXRP
	 RkLD+ZJ8gB+hY0Elo9S6BSQttE7yKigNE9EXHEwkJXhr/3FG7XKANZVqSlArjWDl4drHw
	 0Q7/r6wxo9HHKpo2hfU5HYkftGbkTrXVR1ny8Ky14IkLkOzd06uUi9E3Ix6ohsIHzv0BZ
	 XtUAeUZ8VOz1tMPupxu3r6bKV0iIcxl2T42MsO+ozLcRAg7VbdGsAXDDkPLl1fJ8r1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Iakmu8iJvEeKK6mjZ14ViEOO+AYQyEHW+RYXYtPL2f0=;
	b=jNVkLGR0XEtz2HaJVQQkg3qEs/qm/e0FMCtT51dpLO2k5qggEm9zPuxwBwbDoBPlO/vV
	 MehFYHw0OzMp6aaQnilFfwk85Bi4g7YMbqTp9dFw3qQGNlZ6G0yVERPtdwsgUw8FY2xo4
	 JcJel0riJZNYCfuaSHzoDlQVKbibYs3zebFYTlwl1h8E6McpgUFK8rFMtUWJbeLWVj8NA
	 FJrJ8cINQecQS7DYY0umXsvi0h18MtXrPpxbOHAvjBIcqGlS7pahF5hB0N7kQAbHeNmq2
	 4V77dnN+o3/iNDqt6tr4iffH4Lf6zIR2JblEZ+oecq+MIC2S2PdaPm5zUCKvuvzZWZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CL0poLki;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB08606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CL0poLki
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so816930c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:50:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939447; cv=none;
        d=google.com; s=arc-20260327;
        b=rxsjNInDQ6egDPWvdvOGZEl2Kghhy1SUZ4xIblijO0Xw4aUAc6pT0Cqx1XP6iffIr5
         xjRjK2o9CPo7lwL0krb2IYzYa4k+T8NznxUHgjxN3nKtdMBMmqpXAOy3Dr1AIwjbNB6y
         AXbc5H18PlOAO60EQm9ZExrZq39y/YCmmTkznSRy+/huX94QL1bvA2I7bX937Jg5chxm
         XTycxXgS7O83g64wR2JTx+JQ7uQGAwuS4zTggNtkBtODNp67f8+WVu+xit3PxlM6FFT5
         wSVIbRz0nLyWikO4vwiunNvo/W6GotzQlljvGEW43ctDqB1QYAE457PY3fIpadzCjkcI
         SmJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Iakmu8iJvEeKK6mjZ14ViEOO+AYQyEHW+RYXYtPL2f0=;
        fh=qz00yBMAKUCgTqW9r+uRtlVnaFR/5kBv6P5QsAPmBkE=;
        b=KUt3TmlYDSwx2Pjx3MWN2MACbNe6G74hTEciHy56RfCdraSglH+Dd/88Z48Lc3QzK1
         R7IlfCjGrlauiXl1vTrTMIx8ISChR9sxCpltkYWpNg3dRLYxrxQeez8k+wVFoBu1LF7i
         RyJo25ZRTybZ/wkbGnTmtDYLNdJ5gaBFkIOWs1VYnK689rFlA6lIhfOm/aFy/3mBXrow
         ztENts8kE2jbqeS+2MFpMRExBpU0rcDNeNnwL4AFy7hY7DbmajCTMjtNyX+OADyZ60fa
         jokYrDOFKypdFv1xDW4vq8spQ5yMIUB5xwJk/UFqrxjK4uIso0pmiWIvWgiJ+GZXfY9e
         Koqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939447; x=1797544247; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iakmu8iJvEeKK6mjZ14ViEOO+AYQyEHW+RYXYtPL2f0=;
        b=CL0poLkil5MDOkvRZNjA4HDVQt61w+Y1OVt8aB8mnol350DHQO7VFswW0v8DkF6QVj
         9qFyy8aKCF8EsP0VJFsuS3wc1G23rr9axG+fefbqJftxe3GkTlb+QZ/nr9hq25h0BX2K
         x4FE4C17s2qxnVtUvUYbehw9IVLeFj9Ko8M6t/CbIsFA1IZCFAbXh5kbmahhwGGJVg96
         7cLac09k3IveVyHgl3YrzbNdhLGa+tdHXYaRvPxSzoRSQijrAXYxDqe80ssZGkjfymNF
         treeVrDHMSo2no1bqkG6LhEvi4441R4UVoluKhsO90dL2t2dyVylzgxv6oJRkcX4LSNi
         Z98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939447; x=1797544247;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iakmu8iJvEeKK6mjZ14ViEOO+AYQyEHW+RYXYtPL2f0=;
        b=0bw/weNV7wZa4sybVMVzcx/BhHqTsvyleb+BHpNQdY0yGKViXBXeSSHwpsCcl5b9FI
         V6rxokO+3mY6mpTniEszPUBRd0D6dgUMAg6fAEWsq91SxZol/E1lTRAeNEjNJ0TvXnnM
         5uoWFTzqFhqzve3S9encaIWr6JKehto/ZQDMXTmUhn9TZ9YN0iXUqF5ZsyOUKEIQbEcq
         xop9R2wq8i1kUZY1fYjZvhOQPN0ENAEuK8PgmoPap0awNSH+nbRnXWkHCvy+s+TQ76Fz
         zTrPYHdpu6RDIYph07Oggt8TJtueenY9pilUHFrEo0Gc1x/+/qa+iK6bAr2BxREW9XCv
         c1+A==
X-Forwarded-Encrypted: i=1; AL+hErH1FFQkxbMCLmbv0sY98BCD5jVDmXKSbA4ZoXtYTEeJz85GLtje/SVSlPOZB10hStgrmUj1kB2e8c00jV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw/0bbHzlNRM8oPk1BtuGrRZ+LLxVblOMdP/Azij0jQXntUPql
	x+ww5BeSzg+hml/Ci+VMHbmvQUfWsLI3fDKhMiO6CtTLML1tXY/4OORUNqygUyfAZuNtnWcPwhU
	1TbCT+lwDE0z5MiiVKPebnq3i8zndmyM=
X-Gm-Gg: AZFdTZfXAp5lzbHEXXTvhw6GkvWEm2iwkgDLGeWWaw4X6CVKgUA6vpL07LyBowo2Iyi
	DZ2qkibPPxazDlqbVG0+71jGVZnI4u3ms6O5FKmyOIjOMFIRD4iRt+avv9y3YO+YOVSNOQlEM3U
	ZvATsUOiVvYgTm7Ml/T+1UKdkgtmXZmaRjtD6RS1mDRQNqXU1fUzEra+umIaRb8DqLfC/kD0xix
	mGuXFRFPWij6Nv6UTs84LHFj8n6og2H+l2R3VoyyN+b7AiVkNqIfdBbcgPEramGsKcVJ3re80cD
	5qGC1DOwolKp7b5Pb6HuQWjWulLtuwTK9iLkOxCMFxBSNGXLh/q6Dte3aSvba4LD9CMjnhiY2ZS
	XwqjGcDErmCuVS0OSY9d6KZLpOCBKKe3Kmg12l8wa1jHjwWU24afDuUTm3NLK7LkETY/ZAQ==
X-Received: by 2002:a05:7300:4306:b0:387:7d6:a91e with SMTP id
 5a478bee46e88-389e35a7231mr500788eec.6.1796939447124; Thu, 10 Dec 2026
 13:50:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
In-Reply-To: <20261208-etnaviv-rpm-reset-v2-1-fb986c0c611a@baylibre.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 10 Dec 2026 22:50:34 +0100
X-Gm-Features: Aa3M54rWsYB2yLcruBED0p57vn88fhLzxneG4_SYYBKkDKIZrVmLxhL3Gz89v5k
Message-ID: <CAH9NwWc1o+dDsrVRHi8RyYyzJ1Dap9CxFt+tMefG6wAc9CR-Tg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/etnaviv: hold the core in reset while runtime suspended
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Lucas Stach <l.stach@pengutronix.de>, Russell King <linux+etnaviv@armlinux.org.uk>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Simon Lenain <simon.lenain@thalesgroup.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Kevin Hilman <khilman@baylibre.com>
Content-Type: text/plain; charset="UTF-8"

Hi

> The reset is asserted at probe and released once, in etnaviv_gpu_init(),
> and is never asserted again. Runtime suspend only stops the clocks, and the
> power domain may then cut power to the core. On the next runtime resume,
> the domain powers the core up again while the reset is still deasserted.
>
> On the Amlogic A311D NPU, the power domain lifts isolation on a core that
> is out of reset, which locks up the SoC on the first runtime resume after
> a runtime suspend. Toggling the reset again solves the problem.
>
> From an existing comment in the driver, the reset must be deasserted with
> the clock running, so handle it together with the clocks. This way the
> reset is properly handled whether or not CONFIG_PM is enabled.
>
> Fixes: 6bde14ba5f7e ("drm/etnaviv: add optional reset support")
> Tested-by: Kevin Hilman <khilman@baylibre.com>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
> This was found while running the MobileNetV1 demo with Teflon on the
> Khadas VIM3 (Amlogic A311D).
> ---
> Changes in v2:
> - Drop the _rst rename of the clock helpers and keep
>   etnaviv_gpu_reset_deassert() as suggested by Christian
> - rebased on drm-misc-next
> - Link to v1: https://patch.msgid.link/20261030-etnaviv-rpm-reset-v1-1-f45761846329@baylibre.com
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> index 2744a2b6e74e..9faf52889922 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -842,12 +842,6 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
>                 goto pm_put;
>         }
>
> -       ret = etnaviv_gpu_reset_deassert(gpu);
> -       if (ret) {
> -               dev_err(gpu->dev, "GPU reset deassert failed\n");
> -               goto fail;
> -       }
> -
>         etnaviv_hw_identify(gpu);
>
>         if (gpu->identity.model == 0) {
> @@ -1669,8 +1663,14 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
>         if (ret)
>                 goto disable_clk_core;
>
> +       ret = etnaviv_gpu_reset_deassert(gpu);
> +       if (ret)
> +               goto disable_clk_shader;
> +
>         return 0;
>
> +disable_clk_shader:
> +       clk_disable_unprepare(gpu->clk_shader);
>  disable_clk_core:
>         clk_disable_unprepare(gpu->clk_core);
>  disable_clk_bus:
> @@ -1683,6 +1683,9 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
>
>  static int etnaviv_gpu_clk_disable(struct etnaviv_gpu *gpu)
>  {
> +       /* The core may lose power: keep it in reset until it is clocked again */
> +       reset_control_assert(gpu->rst);
> +
>         clk_disable_unprepare(gpu->clk_shader);
>         clk_disable_unprepare(gpu->clk_core);
>         clk_disable_unprepare(gpu->clk_bus);
>
> ---
> base-commit: 1fc19b0580073a577dd996939b57365958ce7354
> base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
> change-id: 20261023-etnaviv-rpm-reset-4259b2c517c4
>
> Best regards,
> --
> Jerome
>

Pushed to drm-misc-fixes.

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
