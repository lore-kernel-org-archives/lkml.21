Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720132;
	b=rhE1+5U6YU7mzVUKnxQhYUs9dxpzgIHnMU/YK6CNIO/VnfhuwTkItRQrVqXKEtv6GMj9
	 TT2mSSwKIcXC1hQ26t+WFsetMdyXd5abIqJKmqRmysqxdcxmEfOHPrJkfJejAAoVq/GW/
	 E39MpxReDAAB3G7XMD/Ol3pNV3T/NrA+MeDP7IfLV6PLBdpz+mFUYANWwX3sfiDA5w1oP
	 qgM6D+nSS7oIozBRvARPuoZtRAaxSYVvHIyPNtAWjICDzKTWZu2oHa1bAk0224Bq+GfOg
	 D+9uL3T1w9VneJalJweMk0MX27a+u9DJKCC+Lv0YbfQ0oC0CzfdKQ/8UPqycXDF3ddQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
	b=up3Ebt5BecO3DFsG26INXXDX7w3106L4i4Ee2LfhSjijSBurNGF0ZT5dN6P9nUyyjRO2
	 EVHWuS9nCN7bw3yR8U1/VWMztHGMk3heKb2IN0fOgNL94DA/M5qRp5I/tDJh6J1+ZZHro
	 bJko6857f+1gFJBQ2e2MoP0hrfmfgv/+FLNACd0LSVhVmUL6QhcT4UHT8gcpU+2RnXG2I
	 85T3CboSfcQXAEsQ2CkRUQKyPLaca/F2DcVhB4jiE45PQqC4kBD4Q9IrQwhzUJ4Z53A9m
	 y63nQjXv4CKueV+IVOWIuAsEpTu1lz9OppQ3l+q+y6wzPt5st4o9cny18NPRCHL4Tzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QOkISFSu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC484606A697
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC484606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QOkISFSu
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db5e13b0cso4131723d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:55:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796720131; cv=none;
        d=google.com; s=arc-20260327;
        b=hks7/bwUgqzK/AdmoY010JCraw5lYCnRWKjPiNIqsHmEZTO2d6wpSbA/iQziQH25Hk
         Dm8wsaCoJg1oPk5RDZ98mwZG1Wcti7wGdfZZt/s1GBq1LXKwRET03IZCkl1vTyZbw+MV
         aGlTwEwiSqOaYGUK54/1agbOGMCs4/1eJ1JM4RrYdBrKbZnbwoFwUJeahdFmb0a7pkj3
         EBkrhN8+v/qKVpR2yXgyPVerCSjKIU9IleTAza181c2DE2AVm8fsqdR9Cp6bAe3ctwNr
         8dmFcr25q5OgZgPDYvbiN9bAQymfWvZ0mS+RCqu0t3iDgOPGcSn1AEMg8tmvwyvIfMGd
         m+eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
        fh=aZwSsXLFmKKwmpigR9sxMd0RrV7ZgsOGoXYh1QS8RzA=;
        b=P45mEdOzNj99BRe/5gJyMy80Lvj+G4VCNsByGUW23N/m3/2u6kBBZDuDGsNK8oIqcv
         h77OOzNmUtqLT01yqvRHrKllLe0epRN5ux5UM15Nb4eH9xmO0OUAjf9ZlROkp/kmkH5J
         5+naTeXLC9KA9LajsI5oJsiOa12pT1s3Id0qgpNpNlYii7uElprrbIwPndiKM13UKRto
         NIA+bcNRpH3ASqsUYwoG+HtRwPEZn7g69FhHz6OZZ9ojVrp0UOXY2Fjqr7IyiEUtSKjF
         ud6/6u6hr2GTji1C9vNMRL0e5TX4t4iGZS0OAUoBXqilKGqEgawoKvfzyqCOG9gkuvDC
         G3cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796720131; x=1797324931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
        b=QOkISFSuD3ZgCymNG4Gub4XWo5zmzzCoajXcawk/QSC8dOvHGxoePR/M4jrLpcy3z9
         0Vrrn1f0/vaj2LU20dupwkuDzEc/9DVaILvg89UgFhLm7LAXgujjD21UskOTlQdeNr6Q
         EkEuMnUc/L5vBTD5ae72TWvRuGEldxl9yrkuY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720131; x=1797324931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TEDABAXsb3MpQYsgw1N3Ett33CSXYR/ESrt7NvjWA1w=;
        b=lLIAJLOPs5/TBSc+GKlW8P3W0xipdPPiZYeUgg9W53m9D29Epkk64W7unjwY9voGw2
         u6lusy6xfOFeweAGiiBD22IDIOw359dNJPVgKLudLUTY7A/Rw8rL5UStWyA/PA2TM47p
         wUpmzF4lK7TrE6nXKgADMP7hPnNcKN1wO0DO5FFDnM12fWynViF2+JraDi96NVPzStC1
         vZwvqZ0ZZGbpgw4WZR02XHKn/m5fJS+pYa2IUKaostNIGYkiqbUEg4b8YtRVXCzGzrat
         RPhRgP84JGWNCRbHMeDpfUoss/U6ozK0UC+PdYniB9rdvCNvpc5X7sIx20JbTU/hzLkw
         H7mw==
X-Forwarded-Encrypted: i=1; AL+hErEFWiOxqO3YYXesH3IgncX2H7Q8/VdFSwJSZgrGiw0EvT7S2eN7ODGpfxNoot7EmILYOY7T2/sRa+SFVE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0dS1vXmgth9ppCgp9JTE7H7xmb4Gdk8hurzXhd/Hiqp3MIzPB
	TeGUc3UhvdXwrTWmJZNrXAvcmK8WpRbtzP39x7kHOSp9GJfleqePSQAZk5pst7r1Y/JkIDo2nXt
	HW9s6qDUDcj+G7VjpyFP25C195Jc3867AYPZWtSel
X-Gm-Gg: AZFdTZc9WgWxA4wjs57b8lcsuv+lk4gOtkNn+8hR8ZqWDPGAgNS75HhiQ1mJSnRnDXo
	1a3h7eFmqcsoKRW6jk37jwgtIITU4bfw1R+nhJ2BNzjvfdFd0933AxmTi0JtbqQxqZ1q2ZURIf7
	yeanyTSjTuExgYoEUA38YvsZ9wIm31qT6Ylx5Z4DQCzvNnyxMzG/A5BXOghUV1NSvbM7p7zwakJ
	7rcaeUe6V3M1THiOrBlBREuymG9kaexAAXA7LZtqN7kJlWq89CCJGADR+oP0YQp9Nfd2VtiKfFF
	52pffZoyCGVC2AkNmy0MYzM6rw0giPIHGLiId4SDpwcfenfuqmPVSaBeI+XLW2AuL+OOIVkDSUh
	oIExeRmqJz1RyfqLVENppmSVW4NB6EUNB7M/Nrw==
X-Received: by 2002:a05:690e:144b:b0:67d:bbf9:11d6 with SMTP id
 956f58d0204a3-67f7241ca97mr5192095d50.60.1796720130851; Tue, 08 Dec 2026
 00:55:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123072951.2239442-1-wenst@chromium.org>
In-Reply-To: <20261123072951.2239442-1-wenst@chromium.org>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Tue, 8 Dec 2026 17:55:20 +0900
X-Gm-Features: Aa3M54q_QuGNNzVMpoYRvTGb9DEhXBc5Wj1TVmmU2aZUdQrj-wdIJMQE3jVoJpk
Message-ID: <CAGXv+5H+RP6Q5p_e_eReLnqE54m_e0Zsw0sG5OrP7=YqRvp6=A@mail.gmail.com>
Subject: Re: [PATCH RESEND] drm/exynos/gem: Drop extra "0x" prefix in front of
 "%pad" format
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
	Kyungmin Park <kyungmin.park@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Inki,

Ping?

On Mon, Nov 23, 2026 at 4:29=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org> w=
rote:
>
> The recent size_t format string fix for exynos DRM driver left the "0x"
> prefix in front of "%pad" format around. Since the pointer format output
> already provides "0x" prefix, this ends up adding an extra prefix.
>
> Drop the redundant "0x" prefix".
>
> Fixes: 3470274dca48 ("drm/exynos: fix size_t format string")
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
>  drivers/gpu/drm/exynos/exynos_drm_gem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_gem.c
> index 0208c9259572..acb8def747de 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_gem.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_gem.c
> @@ -80,7 +80,7 @@ static void exynos_drm_free_buf(struct exynos_drm_gem *=
exynos_gem)
>                 return;
>         }
>
> -       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(0x%pad), size(0x%zx)\n",
> +       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(%pad), size(0x%zx)\n",
>                           &exynos_gem->dma_addr, exynos_gem->base.size);
>
>         dma_free_attrs(drm_dev_dma_dev(dev), exynos_gem->base.size, exyno=
s_gem->cookie,
> --
> 2.56.1.831.g720f3f5937-goog
>
