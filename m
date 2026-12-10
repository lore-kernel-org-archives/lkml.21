Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796860982;
	b=kPlrX1l+bI45exLXT7c1wtidgyh0IPaBSgtz6sHCs/kW5mUWhh1NA+ifBX2FLdSW6bJy
	 m/eolLbmqhkqOeBxnHMaIIFIQjeWlBMSN5AElYJB1QKlauyFOXqBDXRks1Qf0XDDYasl7
	 ouSNIPENBxvXOhJmGHT0uxxWO1OrAw/+K2K2m+iNTkumz8D0a3CxnAZ906qcmJdy+50gk
	 EylGvG4lR8cziwGL5aamgP5yeYf1wbSVYRdXGHfWwPr/B7r5o/GOXEkWxN/k2wxqsFPa6
	 26uR5QR9aGxKqp8OCmrfZ3FffddxHqCJ4gxQwUxWN++iD/+c9U22cyhvmxsJy9VzwCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0UM7fmKNuVk5NOlkFAcrwHNjHvcqeWEzsRllnd+wtfo=;
	b=yJmbwFRtNPLTnckKdDZEQGtUFYItIjXSePwlzgsNuR1qMnQW20BCf61xbj4nfaap5Si3
	 PzQc1BeOtl0aEugcRkuSkyNDla6MTtYRWyz4DOrSTqQQo9DFe8AL9w3buitD0Lv6FL53U
	 Pc55ooWkbPmfq7yujoDY7xsnnQXWwomCjUpEy7LvP1YXe0nM9YTucFpQmQQW9884rqnEB
	 r/GuAj/zv32b8K8hA8wVc51i6DsC9HR3S5Kg/hMa/xtIxwunPUNoo9O1SXl+d/6CNnAl0
	 X4bFSxSpz29s5yrdTt4OgSr8bwkJMlELRQ/K0owQimQ1Zj3Fgt1RzHbFTN+IXeonHsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6hAedBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CFD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6hAedBw
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b023d545d6so10725321fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:03:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796860980; cv=none;
        d=google.com; s=arc-20260327;
        b=jOiIZm+0bT7qXYmRLRAGIP/AwQKZYjdhjOwZGQXtFYlxkfS1lEQRZU+QxN5gwibjyQ
         2DF78iyY7SwYsxv5sC/bVA0iGC/g0r6NkbopzcFUh/eul6O2Wh1qYgQyn6fJ19X/WQkd
         Ma2UOTPXW3Ngq5xP0QD/rBObwIl8Q64D0LtZeQBb5Qwdvf+3skg0EHn/fuklQag3BenR
         XVfaWdr7uijyeJHLQd3FyNmiGk39eabkwNB0e6s15swy+8QDGSHWxr4Y4ewZXHxXg+B0
         RobeR/Y1L18cZUfiQPVBjebR72/STrcFglr8W74wiw0UCA3+Bbb+rG5fRgOuuzdQtbc6
         CAzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0UM7fmKNuVk5NOlkFAcrwHNjHvcqeWEzsRllnd+wtfo=;
        fh=IrfWmFHDCyZeRHoe4YDzeaTW1n8miJFcT4QUF08LAMY=;
        b=G67cgi5Z5Txy+y6nk1vLc77pIM2uPGzdve58UtUFHpS1mP+mg09dzDkqluOm0WLZXH
         xncfKEXGHs9ETbOCWlf5Zv6eUWp/ShuVMQ6EKQ4HyXlpkmi20E+obKqB5MMtf1kzx/xF
         U24jVV+r1fIXjjMXP77HxC26tn+acTP89xxXktV607HeeDdXwR3KdmesHrAlivCYzviy
         A27dBlQXkZAWjmFRrz1yv5I4hGxBuGwkKOqrKdmLg3zuGyIaBfUgPHKVhWFAuvXkRYuR
         F/exIAHsGBhucveLYylnKZtizv+BSrvSKl0QBl1Fcs5Kuw/hgGDzV/yg63zex7FUuAI4
         im5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796860980; x=1797465780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0UM7fmKNuVk5NOlkFAcrwHNjHvcqeWEzsRllnd+wtfo=;
        b=S6hAedBwDiLqZ2KAOEOWPwUrRwLPq/UthUgaF8XFeDjO6MNfhSzf6xyEEvdD9fM0X+
         CWiDIyHcBzFvEPoKXx12CnzJr7jlbH8+RgUGChxrF3kobXMWQWX+cilKmkoCPZMCCLY3
         xWX5GyJFLhsh03pNrNr9ZzjO9uOijnRODXlqLt0vayrjF7/Nayd6mzKMSW4yWC6hGCVq
         v6msnAmI04L6bpIIH8ge75Wo5c9rpK9WGbxeALJPCbl+9EOLt8ksLj3BgXrfgZ/bXVMO
         /r9LWLmDN7VXt81IJi1lYg2i4Qi45HkiuGHV/T0/o2YxgqrsPld0Fec13WKIeWAj7uz9
         i/ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860980; x=1797465780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0UM7fmKNuVk5NOlkFAcrwHNjHvcqeWEzsRllnd+wtfo=;
        b=oSJz6S0qssiQNFbISTIsifdrLRbObnBjL9n7GUK5wI2LZ8COcPnoimGnjbTaU0MZ7h
         TuHxQrts4r6o9pRCCVe8GQr7rsrOghvkqpPG/5XBDzMOj9N73IIibz4D3UccvebF9ovw
         DFlYHiENVteZ0LCY2WatII81MesL80b0tmIsTMThjP/U3E6AeEYH9VrqJS+Ei/dBdp+c
         yz6Gom2cGImPwlBjGp68x4tXNUvdtpiG40pSupeQPjwRnP+7GBrsOOcnfjxeVBXj2kP3
         at/uXJT66/ltI8SHY2G0z5ShZmmrCqpYNZpha508+gw7ltJHCc0M4ETrIpynsMGCKGnt
         JwQA==
X-Forwarded-Encrypted: i=1; AL+hErH523vr2uCoUI9WrK/ZWuJ6yjtGlNr1GykdVRChjCwrHk023Exonv7lYh7KLqyPHkKajxlyqhhxzdu81ks=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6/3UUuBOFRw6L6Xg6N/GDqSuCjum0yRXhiTJv078CmbplrXBx
	ADUcu/ghAzMy9jMd1ZGbded42Lm1MCZyb3NlaRntbfI0flOpV+5EKEnrPGn1YFmNvfxX3C4g9rT
	UO8u59xfd2UN8YuMfeIz/z19HkuJgspY=
X-Gm-Gg: AZFdTZcOSHxR+mrAD5yH7vHgV/+pext2sNQUwbOhsTmJOHJIZGlc0T5K59btg7pEhNH
	kg0kzUsvMlba77apAmQtwyujGl6o4CIBEQsmxiASDC5t8JtfpYPdtMP97F7FzXBpJxTXBkf4z4v
	IetgPL/zO21WIF2aIiUbB4enLMl/jgeZ/JqvszDbxAXzB2roAM8rXImUVtT2DDQmeSkmss/FAeO
	KPzJd7d9nJjny7HYIv7I4O86baxg7VsMH7KL0665ajznLb2WavfZ0mG0BMXzk29rZ/oKOovvj5D
	s10ZRqkXDlU42xCUzdkBqKcCt0j+C2gPcLcHDZPPsuZcIB8i10Q2j7uKcHTXK4LOLULwMJmwa/C
	kUEceK0qqjqvfWsVaWMZHFQ8XGBvjM0v6gHx642zaVpBvZ0pQ10z7xQQtCx/5NWNlINQU3Nkmbk
	lCs21a9N+NB1a4cTlgjNlDAQ==
X-Received: by 2002:a05:651c:509:b0:3b0:2bbb:e811 with SMTP id
 38308e7fff4ca-3b044597600mr10498781fa.1.1796860979821; Wed, 09 Dec 2026
 16:02:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-icna35xx-pps-v2-1-6353f7f478c7@gmail.com>
In-Reply-To: <20261209-icna35xx-pps-v2-1-6353f7f478c7@gmail.com>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Wed, 9 Dec 2026 18:02:47 -0600
X-Gm-Features: Aa3M54pyDkBlpIJXotNlYBymUKgm7LZmtFNxZLlMvq7irOWuczkUl28qLn5bZ5E
Message-ID: <CALHNRZ-5hnun4eKjd2SoaN9EkrKOMyVh7+Pwo9H5bwVHWogRHg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/panel: chipone-icna35xx: Fix picture parameter set
To: webgeek1234@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Teguh Sobirin <teguh@sobir.in>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:01=E2=80=AFPM Aaron Kling via B4 Relay
<devnull+webgeek1234.gmail.com@kernel.org> wrote:
>
> From: Aaron Kling <webgeek1234@gmail.com>
>
> These ddic's do not handle the standard mipi dsi command for pps.
> Instead, there are per chip vendor commands to write the packed struct
> directly to manufacturer registers.
>
> Fixes: f747473a838ec ("drm/panel: Add panel driver for Chipone ICNA35XX b=
ased panels")
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---
> This patch results in no change at runtime because the ddic defaults to
> the config being set by the existing mode. The issue was found while
> doing testing running the panel in a 10-bit mode. But since it is a real
> problem, better to fix it early.
> ---
> Changes in v2:
> - Rebase on current linux-next
> - Link to v1: https://lore.kernel.org/r/20260727-icna35xx-pps-v1-1-691d79=
d13ee4@gmail.com
> ---
>  drivers/gpu/drm/panel/panel-chipone-icna35xx.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c b/drivers/gpu=
/drm/panel/panel-chipone-icna35xx.c
> index 2cc16494a4cef..b2422ffc1d1c5 100644
> --- a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
> +++ b/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
> @@ -69,6 +69,7 @@ static int icna3512_init_sequence(struct panel_info *pi=
nfo)
>  {
>         struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D pinfo->dsi }=
;
>         struct drm_dsc_picture_parameter_set pps;
> +       u8 *pps_ptr =3D (u8 *)&pps;
>
>         pinfo->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
>
> @@ -91,7 +92,14 @@ static int icna3512_init_sequence(struct panel_info *p=
info)
>         mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x48, 0x20);
>
>         drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
> -       mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC6, 0x11, 0x88);
> +
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC7, pps_ptr, 32);
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC8, pps_ptr + 32, 32);
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC9, pps_ptr + 64, 24);
> +
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
>
>         mipi_dsi_msleep(&dsi_ctx, 20);
>
> @@ -104,6 +112,7 @@ static int icna3520_init_sequence(struct panel_info *=
pinfo)
>  {
>         struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D pinfo->dsi }=
;
>         struct drm_dsc_picture_parameter_set pps;
> +       u8 *pps_ptr =3D (u8 *)&pps;
>
>         pinfo->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
>
> @@ -133,7 +142,14 @@ static int icna3520_init_sequence(struct panel_info =
*pinfo)
>         mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xB2, 0x24);
>
>         drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
> -       mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC0, 0x1A, 0x71);
> +
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC1, pps_ptr, 32);
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC2, pps_ptr + 32, 32);
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC3, pps_ptr + 64, 24);
> +
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
>
>         mipi_dsi_msleep(&dsi_ctx, 20);
>
>
> ---
> base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
> change-id: 20261209-icna35xx-pps-b0bd6f008e75
>
> Best regards,
> --
> Aaron Kling <webgeek1234@gmail.com>

The previous revision of this patch has been sitting for almost five
months without a response. Sending a new revision with no changes
except a rebase and picking up trailers in hopes of getting it moving.

Aaron
