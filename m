Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290021;
	b=PVpCr45jGZc4V5btwfEuQ+hogzP8bo7wqlRJr96hAFo2C7xlrxnCuKRXFX/+Boz3EHZv
	 SyLlYwuUolET4Q6omPv+B3JGME1kBgOcU0W4mJzoGlXfQn4U05Ji8B4tgOAGSSMbrfybq
	 V2d/j8Y+LhrGpOJzT2imfm9vXZf18f2+MX0nN7tmXbgnaUcxep57EkxPh5aSU7RLZKJBV
	 2OanDcCv9V9WMf/95q+Dq5bIeZxTta53J08syww52E6qip3F/IQ5iK6iMTFWGMdeZEfBn
	 993T/qGukgXWitgU5HmXhNJrdJuYqUqzk8tDxUL5mi0ZaltZLbRap1JcBEQG5t7nCig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YodXR63cVU66ElhGplNc3gWs+ySIlGQ3VPIl9gLdx+Q=;
	b=dmKxe+/Fl3mlJbcWEQgLYLyqjq0hMH5tGj0XuWPD/yMVKhXVAyXp9p7Q+Hei2a4hrgbZ
	 njoij9bRM5BbhrYuTVTc41swz9eJ1koDxh6Qme5RqqGeGPUAl7GRsBtMNeIHqtmOjoltZ
	 c4UkOHe8PBpAI1A4HvAl7h1Z/njxg7w8peXfura5lOZW49H7PlW0I73PoC6QICwgWpnh7
	 CWEEBGKFrBfpyw0ChBmeC7F9IlfjVVmIP6hV6N+zUxwKYQdbMHPRBktM4iPjtGY5Xo//r
	 9IG7kh/qcvSL6qUq5Za/Dhe1Kd8zUuyy9rJO5OL9jSBS7zpRdk9TAEOTlfoyqNE5FIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6Kp1z3f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE98B606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE98B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6Kp1z3f
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38747f42472so372710eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:27:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796290020; cv=none;
        d=google.com; s=arc-20260327;
        b=GXjEydoLGyBEnwMb4yJ/qVT6Pi7439HVGf+0MDtubUEx4PLc9FKy9jf2qqprE0+BCN
         3qYLfhdDFrCgxFr4m3gRd3jBXwea/lrrvnxTWQVQrXJvXQBqbnnZpWXMEBq5XBXGgHxE
         GxujXKReSNwOvgMHdE1PsxdM5sMiHmYZnRtRWDzFCLkK99ptneiQR1eZwO6VNbwBnuU/
         PbSwvCKgmmHgTydEzeo9Xo7dQ4Sj5sowgvhIiQODmAnFNycFSbIcMYVb/Fsj7ChGnFZQ
         xsJ0E7Ya33lD97PySFw6+W45RtXOeZZ2Tf4gPSKJKtOOwY6WTg590xCXVA2VF2T5F0SK
         A/vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YodXR63cVU66ElhGplNc3gWs+ySIlGQ3VPIl9gLdx+Q=;
        fh=Peavk87xY5DfWHSoywgsqw5C8pfcGCF8Hw2sb2/fbLc=;
        b=qfRkPXvFvsWsfTlIlM+/MI4S45nuA3hXvvYmQ+Khjw4LZ0v1hJvuzZNME6T3Q6bTW4
         SnhEwCOj4DV56hf6Wb918lT5CZjJbing2imFGKAORUouyjKPgCLblUxW4NLJMUgO/SdF
         wvTvQJAaeV9xtk4xpeEKGEqzFOFY3uR+z/Kq0iEkfmKAqvw0OjcedXUk+opKHpnpyQqK
         1IH9JP6kX4qO4uB10rvLIaj9T70TDhm2mnW2z9pteibCAT+JccxFVrX/26IAdzPhodDT
         FkzPA1ASdNkuSjw2L8DhG/i+mNT5A2Lm/FJJzqjcMeJy3AKV8m7jLCXvvg0KxAB0gVxR
         +3pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796290020; x=1796894820; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YodXR63cVU66ElhGplNc3gWs+ySIlGQ3VPIl9gLdx+Q=;
        b=G6Kp1z3f9OdMxbu1IaXCGqyuBxI40esoGmtKzB3D6D/i0luoMFmtybTzvl8XHLaW+9
         a+AOuYH2B0cfp6O7nhrJqB0FiAJsdF3gJMejGcgNX5VvHc9w1DsX5fMOWRMNrOrgGqRV
         dpBBVQbDR9gX1LWaHVCYTbWYMaL7WUF8cI4CgjWZKZA2bM+HPoqRmjcCRlC9zNjdp9l8
         pHN/vP8YB6ZNsUFbKDsKdflF7zs6cqd0RJwB6G947TdBV+NcOY09sl5IQ8TyM5p8jQh/
         6laYQ9UyQQl40A01bgt0Co82IMcFXAliuDq03jgPgzMUSpwTfGC8+QVQuGHN2lP3Nysj
         c/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290020; x=1796894820;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YodXR63cVU66ElhGplNc3gWs+ySIlGQ3VPIl9gLdx+Q=;
        b=zjj+lG+avpZDX3SN+bikXImgep+epwK9XG0GkEVGnMW/UNohj30EJi+iHFWuXzeMHk
         o5HsmoXLcaTKZsrWaLiNvFzmYTCpoKzRUwsJw1zHRO79gnvUVItR/iiAnUgEhfnFZb/2
         4QpZQsGoFnw1eSnTB2B1AwYBjrkFugRZ7susYzL7GCJK1lJpJJyTpagMOqOICUqFVwmx
         qq72u3F9+knZgk9B1x7veZqH8Klzz0gPpK+2z3iHMCx/lb7lseF2PY/D8++YQJeS8nAc
         N0pzIhpqcBrvQwVF8IcOSQjRFPFnGAxEGTIuvKkzt4kzAhIzms/x5pm0MUiDpPXxJrlC
         L7/A==
X-Forwarded-Encrypted: i=1; AL+hErG90NIfNjsfdWFuBTXgxSmloHE3niOeI6XTjfwzEWre4wrJx5oHNHR2QOkkD1JPb5xYaJlCjHdOJ7EuU/M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tzcMl/B9Bhj7BdXiCW20yU7tmPeMlB2oC8UKtswguaZh88pzP
	tD8N1HkFFwuvqfEXmmnoXR7/+mYkBinrwL2fkeaiKvJd/yxfLfccTaobfecPMHfpXMve7uJmOC1
	C/ndYtiE9cgUs9KNzAk8KEQ26/8+HUbk=
X-Gm-Gg: AZFdTZfMY9Cyz/XA84dw/IH4lJiqh2e1E7BBQ7SIwZ/Z8jdgQiLAxqclhhe9aUjigNW
	nhyMX9W95uXZs9rkPHVMVD5btVUWZQ44BDm5ssRjNy3B4YvQCbmnP618PFhG6rnhhteVevk92Mr
	7IUmXUOl6Gn14CEZknhMZErwTlxNRvoBL8DR6J41qDFWq1G2AKU1q5FnrWxNsj2UZ+WsBa5K6rJ
	MGgeyG4OlLkD/mpubW1YwfkelQCI+l0fxtB3cWwItZAQhYW/LWCtaAgkQrQo6CvoPS2q4APEDKM
	LK69L+SIIVPdxJAc3RjpNjz1PrqBcE5wiBA15qNkhZc3Ij7/2NUMOGqvbLMuqYRZ/JJV2UElqqb
	ah2HzRAc6q/O4em9iKI3P0tF4xHwL3n7VUFJ7+qgUwKk4mczlwjOIK7x9Pft32F5XtU5YZQ==
X-Received: by 2002:a05:7023:e41:10b0:1b5:43f6:74ee with SMTP id
 a92af1059eb24-1b5567c1250mr37965581c88.1.1796290019859; Thu, 03 Dec 2026
 01:26:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261030-etnaviv-rpm-reset-v1-1-f45761846329@baylibre.com>
In-Reply-To: <20261030-etnaviv-rpm-reset-v1-1-f45761846329@baylibre.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Thu, 3 Dec 2026 10:26:48 +0100
X-Gm-Features: Aa3M54oJ4_VVZt5tCQH7xAok5s8bPbSLgsbBsXaKlTwJTEJOq9TOhkaA5XprgWM
Message-ID: <CAH9NwWdwAtfCBwW=O4TcD8vNaOmLzHacW__ccq5CnGxdX73KwA@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: hold the core in reset while runtime suspended
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Lucas Stach <l.stach@pengutronix.de>, Russell King <linux+etnaviv@armlinux.org.uk>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Simon Lenain <simon.lenain@thalesgroup.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jerome,

Thanks for the patch!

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
> the clock running, so handle it together with the clocks. Rename the clock
> helpers accordingly, as they now handle the reset as well. This way the
> reset is properly handled whether or not CONFIG_PM is enabled.
>
> Fixes: 6bde14ba5f7e ("drm/etnaviv: add optional reset support")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
> This was found while running the MobileNetV1 demo with Teflon on the
> Khadas VIM3 (Amlogic A311D).
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 64 +++++++++++++++--------------------
>  1 file changed, 28 insertions(+), 36 deletions(-)
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> index e75dab5e407d..b372f454f676 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> @@ -175,29 +175,6 @@ int etnaviv_gpu_get_param(struct etnaviv_gpu *gpu, u32 param, u64 *value)
>         return 0;
>  }
>
> -static int etnaviv_gpu_reset_deassert(struct etnaviv_gpu *gpu)
> -{
> -       int ret;
> -
> -       /*
> -        * 32 core clock cycles (slowest clock) required before deassertion
> -        * 1 microsecond might match all implementations without computation
> -        */
> -       usleep_range(1, 2);
> -
> -       ret = reset_control_deassert(gpu->rst);
> -       if (ret)
> -               return ret;
> -
> -       /*
> -        * 128 core clock cycles (slowest clock) required before any activity on AHB
> -        * 1 microsecond might match all implementations without computation
> -        */
> -       usleep_range(1, 2);
> -
> -       return 0;
> -}
> -
>  static inline bool etnaviv_is_model_rev(struct etnaviv_gpu *gpu, u32 model, u32 revision)
>  {
>         return gpu->identity.model == model &&
> @@ -842,12 +819,6 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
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
> @@ -1649,7 +1620,7 @@ static irqreturn_t irq_handler(int irq, void *data)
>         return ret;
>  }
>
> -static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
> +static int etnaviv_gpu_clk_rst_enable(struct etnaviv_gpu *gpu)

I am not a big fan of this rename. etnaviv_gpu_clk_rst_enable(..)
reads now like "enable the reset",
but it does the opposite.

Can you drop the whole _rst rename thing?

>  {
>         int ret;
>
> @@ -1669,8 +1640,26 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
>         if (ret)
>                 goto disable_clk_core;
>
> +       /*
> +        * 32 core clock cycles (slowest clock) required before deassertion
> +        * 1 microsecond might match all implementations without computation
> +        */
> +       usleep_range(1, 2);
> +
> +       ret = reset_control_deassert(gpu->rst);
> +       if (ret)
> +               goto disable_clk_shader;
> +
> +       /*
> +        * 128 core clock cycles (slowest clock) required before any activity on AHB
> +        * 1 microsecond might match all implementations without computation
> +        */
> +       usleep_range(1, 2);
> +
>         return 0;
>
> +disable_clk_shader:
> +       clk_disable_unprepare(gpu->clk_shader);
>  disable_clk_core:
>         clk_disable_unprepare(gpu->clk_core);
>  disable_clk_bus:
> @@ -1681,8 +1670,11 @@ static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
>         return ret;
>  }
>
> -static int etnaviv_gpu_clk_disable(struct etnaviv_gpu *gpu)
> +static int etnaviv_gpu_clk_rst_disable(struct etnaviv_gpu *gpu)
>  {
> +       /* The core may lose power: keep it in reset until it is clocked again */
> +       reset_control_assert(gpu->rst);
> +
>         clk_disable_unprepare(gpu->clk_shader);
>         clk_disable_unprepare(gpu->clk_core);
>         clk_disable_unprepare(gpu->clk_bus);
> @@ -1817,7 +1809,7 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
>                 goto out_workqueue;
>
>         if (!IS_ENABLED(CONFIG_PM)) {
> -               ret = etnaviv_gpu_clk_enable(gpu);
> +               ret = etnaviv_gpu_clk_rst_enable(gpu);
>                 if (ret < 0)
>                         goto out_sched;
>         }
> @@ -1863,7 +1855,7 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
>                 pm_runtime_put_sync_suspend(gpu->dev);
>         } else {
>                 etnaviv_gpu_hw_suspend(gpu);
> -               etnaviv_gpu_clk_disable(gpu);
> +               etnaviv_gpu_clk_rst_disable(gpu);
>         }
>
>         if (gpu->mmu_context)
> @@ -2013,7 +2005,7 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
>
>         gpu->state = ETNA_GPU_STATE_IDENTIFIED;
>
> -       return etnaviv_gpu_clk_disable(gpu);
> +       return etnaviv_gpu_clk_rst_disable(gpu);
>  }
>
>  static int etnaviv_gpu_rpm_resume(struct device *dev)
> @@ -2021,7 +2013,7 @@ static int etnaviv_gpu_rpm_resume(struct device *dev)
>         struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
>         int ret;
>
> -       ret = etnaviv_gpu_clk_enable(gpu);
> +       ret = etnaviv_gpu_clk_rst_enable(gpu);
>         if (ret)
>                 return ret;
>
> @@ -2029,7 +2021,7 @@ static int etnaviv_gpu_rpm_resume(struct device *dev)
>         if (gpu->state == ETNA_GPU_STATE_IDENTIFIED) {
>                 ret = etnaviv_gpu_hw_resume(gpu);
>                 if (ret) {
> -                       etnaviv_gpu_clk_disable(gpu);
> +                       etnaviv_gpu_clk_rst_disable(gpu);
>                         return ret;
>                 }
>         }
>

We could also keep etnaviv_gpu_reset_deassert(..) and do the following:

static int etnaviv_gpu_clk_enable(struct etnaviv_gpu *gpu)
{
        ...
        ret = clk_prepare_enable(gpu->clk_shader);
        if (ret)
                goto disable_clk_core;

        ret = etnaviv_gpu_reset_deassert(gpu);
        if (ret) {
                dev_err(gpu->dev, "GPU reset deassert failed\n");
                goto disable_clk_shader;
        }

        return 0;

disable_clk_shader:
        clk_disable_unprepare(gpu->clk_shader);
disable_clk_core:
        ...
}

and

static int etnaviv_gpu_clk_disable(struct etnaviv_gpu *gpu)
{
        int ret;

        /* The core may lose power: keep it in reset until it is
clocked again */
        ret = reset_control_assert(gpu->rst);
        if (ret)
                dev_err(gpu->dev, "GPU reset assert failed: %d\n", ret);

        clk_disable_unprepare(gpu->clk_shader);
        ...
        return 0;
}

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
