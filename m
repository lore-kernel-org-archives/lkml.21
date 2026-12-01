Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796096991;
	b=Jt4GIac2uV2kVTfOFIzs+WOxHIxsZhsjswEnmgDkQejN4A+++gpaTwKsBbY3m4z4Mj5S
	 FnnUvWKARbGcmLfqnndrRI9Oa1E1838JzzMWS+FjP5XPb0t5PULZYfRRNVAQ1vRwpWvyL
	 UUNbO/unk9TRXjAO0yaGGHH8EBMy9tpmROEAG9rjBvTKhDsxU+n9wsOSy98FnHyWQffnr
	 agkL2P7P00iFu7DtexfOAbZh9FamFlfGXr6x4uCgQvGuE2OIKD2gk/iWJZRiCs6US4M7z
	 RjAWRvK8ztKuFZ9pxlkej7/1/VLHG9UxGbYWuUbeowOdSXEFS/pmQ4J9RIoM6fT04UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
	b=Bq98ffJ50IJW2NIAtI0uydiPy4x+g89N8dJvsdYLMqE5h9NSkctSgW+cYu4FyLp+5xTX
	 RRXftPiZwhOm25Vv6zfUHcLb3G+vT4FlhAYtVsUHIQ5hLkg3uim6uX1Bvj2I12+ysx6/W
	 LKRkr2PoZkg1fLzBTZhydUB6CA1jY4256XUV+nFU/FTNn9xFBWSUtiEj8CI59PY+HUYWU
	 CSGb7LDMJGVeYVAZwwal4n8wtMkHReISAciUCOUiWKL67xfuyq5eDF30eMKq+cXSeuMRg
	 7RqqvgKLBV3NtfHLDl2yAzaz79pMn1RuI6NYcMwQ+3n+ByWnHVEhGEaSy2vf7zgnFqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNES4Rn8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26902606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26902606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNES4Rn8
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55d2d380f6aso120543441cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:49:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096990; cv=none;
        d=google.com; s=arc-20260327;
        b=pdN03s9TC0BvVQzpiTo2Em2GKV8z29ZomMpZ38dabQjDfsGjluqv92kMsEZrmVu1/n
         6HkB/lrciga0DfJyRMoZ/jwoUZq+OhDse1LP4FDFbra6qGRoOR9RJZNyj/tH4ntAUrMl
         5zFnr8Otd43+WsRiOQZz5OvvQZ1l78Ch3YxRlaKju/MT8pS9EDJvoWryDtOTtkBZwQ9o
         L1yngufrkffoe5hmVT9FFpbV/fEzk646qpsrj0TRQZhIln5rtLWpxeEKlG31Se+z2iwv
         YcFsjO71WcDIFMiNvr7ms4+e8BotHhUDbffbX1jh5CZe6UWvtUqEy2+l+Fe7Gfrzxx0p
         yWzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
        fh=qDKH26gclSAO+x0qDu8hroXY0Xcbc0jMmunB5m757KM=;
        b=gavZ2rS+Vn+kUeXEp9JgSxWt06F1MiPWWYSy4ShwaF8qnT2lwZxEGkymRgtjCUbqqb
         QdG7JJCGFurzTTGjPv/nNaMOMhaCes4oh6t0X+EcOljYsxToW6aQ8DJRSJCVnQ8pdRO7
         pBStrua8327GVNhnKaEmj6xz7e74swq0TiS+wkDbG8pTOcSuZ3by0LkIKcUu2C1Nzlmt
         hwwTLoJv2NYesH+MtV988p4c+JUt55nmh/yUMIOtcqp0qjuufkfNSSFnkO4OnedNhFLb
         aC2n62ydWq6UWJ8oN3ABihTA+N+zs5iwwMf1kqy/5vjJSaib0ASpffseW7PHwUUzcvbF
         x1Sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796096990; x=1796701790; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
        b=aNES4Rn8dXqCwNTRk0yqhjolb8VRhKOQEIT6Suo2HXGdcMW8ly0gzxcgX+cRiFGNM3
         o9w5n5rh0seSc4F58Ro7ztFVAyR2m/PNBFXGNQwK+U7luXAu2G4Dxfrw4lDecE3PA9Ew
         n6mk3glodCxb0aO0/t1XnyZ3AlOGbUKSl9f0YFlkPOT57RCUrertHIxqK3yBfPNICC/C
         xoLrnBTbEFmRh/o0ACSi2MiJ/R/0dtkNasdfAyoj/DLIAvuiFOIK1tBCkXRnnn+G3rEs
         1dcJfWDlOeBBLwatIsKDxUtt8+wAq0hDVh+sSYtIuoXV4nVNmuYl5MiMUtg6xHQRicfk
         sapg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096990; x=1796701790;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6SUd7fe7aW6UcSm2HFPLUxdPwUo12jpcW/SR1ancVtA=;
        b=hSdoVMy/L7pGIK25PNQQJBZT/sk8Jdq+m6blfisqFG2LQHXjqRwVCBwulLW/cdv8rY
         7D6+7m0ZeFn1qNBAH+03qbu6TrWrMOJKEVZIdhG4zHjS4o9+68iFSyxtzQg14lhgAj+B
         MceTJE55m/NPXgjh6imcGJ0MJxW8rKujAkfn0g6or9NtR7nfNStZRbevQw8CkOVBz6m5
         WKLAPm3kUEssk5Oe4aSfzqvhYwK+7ELoZQcrnEEGgA7NgqcqzkNNW4GOvqK3dqYZlYtP
         zhsXAvqKoC4lspmmf3s9VRNEoEGqzWSBvGT1+c2+VPJvooTQ1Gd/I+oMV3hfJjm788j0
         nygQ==
X-Forwarded-Encrypted: i=1; AL+hErGpZxgvQslfuAOJdXgeELMOurlHugwY8blQhdjLsUMqsc77KxAktJXPnXV4pT9CKMYx4QBGInU8c9SjEP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RunFfD0GmHcYmnRQB1l7pYA5iOup5IEfGiv9QKHhDqAlBzCj7
	tf9Vd9DJFNKsdcJQ9ntagS5PId6bcxjvY/iMN3VhdRZYwrtYpluvpjeR2HiI8ZbxqzG2q3h8T0D
	VKof0VDG44Od0oLbLCb9ehjkKY6+IcMayLw==
X-Gm-Gg: AZFdTZcqE8FOcGbCqmYuwv0Zhyp2xybMrdPUrl4fZmxwmdNpQZvtBUP+2JwLK1vtupr
	rIFL/ESF6tVIRYxkm3Lp2q4mdQdSs7vQ2zDzd5fwMGx3YmIeEdK0Z9zgNQ4M5uEZzexNGuAKztl
	RaSv83Rh4w/ZjRlAdZpnALXTHNYaO5N0VHbvXTk4vbLyMm+thiimxhZnu0WgOJLCbJihNQgtNDk
	NzxH6oBMlgNQDGmAMsoN7GNCVml7t2tPRuGTau++dm2bkqpGGu6pektxS41Si9c8VWrkqYZQTTg
	jZV1EFlUBBAxhd22jeePvUnntbFrZLMdA+bRYoTYc5ZpFBid7zTP2jbHo9T262c5f1MimjkyiTC
	T+45eeRJ+LVEyTRgg6IAijYmyyP88LTy+Y/V27VwgCYUhQD0YURtYn/y7Qxm7HVyEncOkt1ScbQ
	m5swZHjx+MDmCJH3YSVYV/5Q==
X-Received: by 2002:a05:622a:5916:b0:536:5004:6347 with SMTP id
 d75a77b69052e-55d769e11c6mr651794931cf.25.1796096990005; Mon, 30 Nov 2026
 19:49:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130224525.188618-1-lyude.paul@maintainer.cc>
In-Reply-To: <20261130224525.188618-1-lyude.paul@maintainer.cc>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 13:49:38 +1000
X-Gm-Features: Aa3M54oaNW_NliOALc7IwlUNBqBOG-vfiQMMw8MKjYgfHyz1DT0lzoZ5YxGR_YM
Message-ID: <CAPM=9twjcT-eZpfSoZP_2Z+Nsbr+Zfmu2OW+SUSH=5Y+zuJ_PA@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau: Update my email in MAINTAINERS
To: Lyude Paul <lyude.paul@maintainer.cc>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 08:51, Lyude Paul <lyude.paul@maintainer.cc> wrote:
>
> I'm not using my Red Hat email for patch submission or review anymore, so
> let's update this now that my maintainer.cc address is finally working.
>
> Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>

Reviewed-by: Dave Airlie <airlied@redhat.com>
> ---
>  MAINTAINERS | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0afa391498d0e..9965093264303 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -8574,7 +8574,7 @@ F:        Documentation/devicetree/bindings/display/panel/novatek,nt51021.yaml
>  F:     drivers/gpu/drm/panel/panel-novatek-nt51021.c
>
>  DRM DRIVER FOR NVIDIA GEFORCE/QUADRO GPUS
> -M:     Lyude Paul <lyude@redhat.com>
> +M:     Lyude Paul <lyude.paul@maintainer.cc>
>  M:     Danilo Krummrich <dakr@kernel.org>
>  L:     dri-devel@lists.freedesktop.org
>  L:     nouveau@lists.freedesktop.org
>
> base-commit: 89e6c97edc99949b51aad91072caf61b07bfde66

> --
> 2.56.1
>
