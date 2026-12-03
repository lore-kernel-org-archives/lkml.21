Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796267085;
	b=nZxTSBa3awGb2Iv8xESWsbeO0tZVzuukVZQwUdPy1PKyY2D7g0GSjzuKxKNyAt6BB3nX
	 higXMN/DuRA9t7H0bNdqoCw/fL8zpdBsYbuWmJdGgL1h1X9nPhwM1+cotXJ/wM8mOaota
	 ykmvcjXfpR6eVOEyaK5JVVVcKmfqEaXkn/azs9Q6baLS9mNJi1WegnP2lB9e0an+026jP
	 kP9ytSpRIdUY7p5KgcANfLDIfVq2j3k4f/yDGTaxGAOZQ9lnabIUtD+0Q/UZsJXbflzxB
	 13IMr5u4RjL9N58uZFzMOL2x4FvLQX4dwDHSck9FlWnki9AY31N3XLW31PQC7x6zGng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
	b=PrnHdnXuKyCpymaWMO3JKholsdzDs539+kTkshwjwTbfuKCQKr/k/CzCsinOqamBASoE
	 AsAXx3wERo2ER3KJVvaLTW+xBxrE2sdI/Oko1kyMscJTzYgCPtsn+4RjtzoOXP8IXslfs
	 JjV4nQnlKzNUwpKaYfjuLVJHsfdxMH965MxEIH3nNmLHNQzUUUcJ/cgQMG1nMqmkhyU7Q
	 gs2YjA5/Xr8XuBWuHbNpL04KVZ66ewYHXHalRL9yOTxKNIlZJRZxHAr7vaBrvPVFCYicG
	 DQ6/Nayr3XhgQUmIFvmTXA2c78Ey7xeO2uuf4tavpNLj27aVkskeC6cN3qC0ZeUXfXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0axMUKF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC777606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC777606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0axMUKF
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0481b35c9so83661225ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:04:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796267084; cv=none;
        d=google.com; s=arc-20260327;
        b=KFjo9tSVwLhuGeLg+JNiDtzwHtJcPnxZcvma9t8S23W3msKCU6htEl+qGfKBd4lKkE
         E+OUXnaPg2qYCIB2iPkGFXmATJfuiv2BTPmhXlrrYUhjoMGlUMuDO9XSkMDiYEvxrQTK
         Z9GZ0wPd85FN71FN9kXBIpXS366bd7KzM+R0abW2eD2yP7Nl5LoNbSnTR4MIeJnS/IpC
         1uof31M/NAU59wQs9Acv9xtADB5GTSnglyXnowihAXuA2M5pdTScjnChi/Z5Bh+Y60HJ
         fKxHW2qCiC3tipT/bFHk3dZgl8bq6pVxQtC2T/cluzc+r1omtrbATou8uJBt8Tl7WNkX
         Ubiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
        fh=3WCcYp7N8Q+gnwnu/KvoxYv8dHinQubJgC3bblMwVYE=;
        b=dX1Inm3faYXjp+4jrjrPNcLIIUs6PKK6XiJs/hL7XE/c4UezaxkHtvvgQE6ryr/+1j
         nOBcqWcbC76VJGsznIvWVDYNvPM75tPKgxa4bM1BPa/8uN/hIL40QvtVtW1Y2uDac4OX
         LD62Dmo9WuKGcZOJg9DdrecggiEKGho3UYi0RR5uFgpS0dx+haFtfjgABChO0xPDC0u3
         HERaw7/bXn3zWHlFhgkU/6Qdu0sK43jG0La77tIwVi+fJdYrMGMg5DhQZ4/U0P92Qi5t
         cG5veZI8zDN67IF5gHQQglldb16sequJoyIyrx5Fx0Mu80WAbcfzSa4/FhwPKRQ822SO
         xlgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267084; x=1796871884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
        b=k0axMUKFyUFP+nTSndaocUTwKj20G9ELRZgnosEoX1aTqc13Dt3ElyZ0yDjY5dFZ/z
         zPic7MeqkUiaGTwtiNFKVEKtB1KFoYpkNAc0pPQZpd9MBAfQw+ry3zQ57SflH4+kUKUP
         a2Wn3N9vG7d3IGgvVuJ9I+jvcf0r7qxzpFLsmrF5HWe7cXnwlth7tBQvXHzHzLbsN6Q9
         0Xrbp8AoFSDtJ1fiMp15rvr8Gj1oOJRK8JW7f9wRJDm3wlV+jUyB2w9HF/UnvaNJXUoK
         YrFPLbSnIScefDaJPL1NwSicBuN2FLqNeWWXsXndB+NXsk0XRZRGrWgsHKMh3m7q9Fzi
         kY/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267084; x=1796871884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AvHtlxKvbgUBNqn9fd9RXXuRyyANBsX4ZSzUxApe04w=;
        b=2KY77YVn6/J06sLTxYHH3JCnm+TfVOR+QZfJqEqviiP1kbDijN09VHU4Pt+Bz7CYSC
         jLDSChiytZD3xSmz+KcKab2XUkJXhVGAOcV4bvPipEZwjVlKep0V7SYlbrmLsgDsYWDp
         VG45v61NocEYK8z2jiPcSB3rJZL1eI68U/Md7SZSs09hDy5nwkKIS1TlPOFRoNguXE4L
         fjmm3C6zYusQaRYQj9KOux2yoLR5psFTXvKNzORTmd2uerIm8pM4KBsNbXhR6z2vkpe1
         f07UH5jY3ZARa0Eop5/+AsjUAcvQgQMErxPBpPPiOpcGWxWk2KUtMLIakwFvJPgxUkV3
         Wpeg==
X-Forwarded-Encrypted: i=1; AL+hErHbmuxPBefeIzEC9FaS4Hti/sG1jqN7bpVfyl5TDUvNyIyZ+4+hcx42lfSjd+ZJFXAYm7kFgYCWqRUCMsI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LPqE4MlHpZMPCTX3xsQt7HN3TV46iNFMeCjk33ZHMkAcWOjeW
	9mAHtHT+3ca4jfG7DxFgw5iLeueFXWQss5YVhQt2/j2Fz0jpohyuxmZ6sFBuGce0iD5Vqth3mOe
	Oeq/8WTQ7zrUxmqGKzGNGlOd4iFn6CxU=
X-Gm-Gg: AZFdTZcCtpJlEa1GLgi0yIXkBVeqae6SZ8zkkorBDhl/EhrSPZr+V7s0LbS9WEFtJFM
	ICAYaH74t48vI+Ynds6BzFhuvdNw1ScKToIQXgnTh+/9gHfEKQldoa1eKEyRM22w8BtI1ft8jW5
	SzoffbsuDOb2NpH4iLAveGKzhk2dfUjHm+ttXpzTYXOQDywZZypy5e2bXdMoD6ANYrlpsH2kVE5
	9yjnwY/715k+V53K0uj3y/r4b3PAx/+fgUxi6wDUAS9deXNHUn+vFgg764NC8FkspJxb+CqASzT
	wLCUGn45xVIojBiOU2hd2dQ3zYCp2SSQDtUbr5LiCoK/SjpaemKahLa+8qrtspvDDUE6h8fCYOk
	6SD+yUkbkm0YMdOJF6pSJmGRzaQxGXQ0P16SZ
X-Received: by 2002:a17:902:e847:b0:2ed:294c:2b9c with SMTP id
 d9443c01a7336-2f03f242559mr370488905ad.51.1796267083686; Wed, 02 Dec 2026
 19:04:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201143357.2034973-1-sammiee5311@gmail.com>
In-Reply-To: <20261201143357.2034973-1-sammiee5311@gmail.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Thu, 3 Dec 2026 11:04:21 +0800
X-Gm-Features: Aa3M54pRVVMINyjjlDzzqtJv65bLnS80K3TSmIoKCKFjTK7f7PUpbsZVXSibTEE
Message-ID: <CAA+D8APW5qY6z3tNw35xxJasrYnsOH8LJfWoUmTBT54_M2HinQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: Set firmware_loaded only after a
 successful resume
To: HyeongJun An <sammiee5311@gmail.com>
Cc: broonie@kernel.org, Xiubo.Lee@gmail.com, festevam@gmail.com, 
	nicoleotsuka@gmail.com, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
	linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:34=E2=80=AFPM HyeongJun An <sammiee5311@gmail.com=
> wrote:
>
> The fsl_easrc_runtime_resume() sets firmware_loaded before it requests
> the firmware, and leaves it set when the request fails. The next resume
> then returns early without the firmware, and a down-sampling hw_params
> reads the NULL firmware_hdr.
>
> A failed resume is retried since commit eef1d74bf88f ("PM: runtime:
> Only set runtime_error on suspend callback failures"), so this now
> happens on an i.MX8MP board without the firmware file. The KernelCI
> kselftest-alsa runs on imx8mp-evk hit it in pcm-test:
>
>   Internal error: Oops: 0000000096000004 [#1]  SMP
>   pc : fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc]
>   Call trace:
>    fsl_easrc_config_context+0x6ac/0xa70 [snd_soc_fsl_easrc] (P)
>    fsl_easrc_hw_params+0xdc/0x1e0 [snd_soc_fsl_easrc]
>
> Set the flag only once the firmware is loaded and the coefficients are
> written, so a failed resume is tried again in full.
>
> Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
> Signed-off-by: HyeongJun An <sammiee5311@gmail.com>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Shengjiu Wang
> ---
> The crash shows in four kselftest-alsa runs on imx8mp-evk in the LAVA
> lab, for example https://lava.sirena.org.uk/scheduler/job/300907
> Each time one open of the EASRC PCM fails with -ENOENT and the next
> one crashes in hw_params. With this patch every open fails instead.
>
> Built for arm64. Not tested on hardware.
>
> Prepared with Claude Code (Claude Opus 5.5).
>
>  sound/soc/fsl/fsl_easrc.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
> index b7a429170794f..1765e46ba5a47 100644
> --- a/sound/soc/fsl/fsl_easrc.c
> +++ b/sound/soc/fsl/fsl_easrc.c
> @@ -2386,7 +2386,6 @@ static int fsl_easrc_runtime_resume(struct device *=
dev)
>         scoped_guard(spinlock_irqsave, &easrc->lock) {
>                 if (easrc_priv->firmware_loaded)
>                         return 0;
> -               easrc_priv->firmware_loaded =3D 1;
>         }
>
>         ret =3D fsl_easrc_get_firmware(easrc);
> @@ -2435,6 +2434,9 @@ static int fsl_easrc_runtime_resume(struct device *=
dev)
>                         goto disable_mem_clk;
>         }
>
> +       scoped_guard(spinlock_irqsave, &easrc->lock)
> +               easrc_priv->firmware_loaded =3D 1;
> +
>         return 0;
>  disable_mem_clk:
>         clk_disable_unprepare(easrc->mem_clk);
> --
> 2.43.0
>
