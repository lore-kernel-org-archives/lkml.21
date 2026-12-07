Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605592;
	b=jSzfDTPW05DRGw9Eoxboamzc1GK/hBZ3f9EsDGdMNUDimT1XZJ0d2Y7Sz2lyzCG0li9K
	 Pz6FqiLefsmhyg5Rjq12VbILW8pIO4qHN8Vm7GZe0I0A9EpkVJxxXWQCvmQsAFtrnkLAV
	 wqEJGlX1axhL/UGGDsuHIg68oigndA8vJfo88oJAppyw0atmfiRXxxVxhRc7YFc5/5A6l
	 Mf/DIJHDptxl8ANMujw2alWx8HkvsiXuM7wKWQ/ASszDy5pFl6yGi5BDfbvOoR7Ss5PLV
	 8kOiQRIA9H176Ks2AV2glwXviZSLThnprLmkRESmjURsJ0LAjKwmIiP0PiwxeLZo6sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oWUU7fS16j+vD0ZxKkMXJDcFpIkY2+ECU2uV/nNLOuY=;
	b=AA2jqhskHrGVlkJZ5RtM6dNIWonnFpvkohOZ5k30x1BLBfV7weRXpstqe3URK9GhxLkt
	 F2zYP7pXG80G/P0c1DSfT2JPWH2MH6i0KFrJmFaDHMbEoijgksF1Tawv7Gzr0UkdLUWt+
	 P7gZlxP4SjtpnPqos43f+CHyEYLVbBro7GDNd15XZBEc9ZBtpXzQh2YCQzJTSca1611Xt
	 ApCCZVHN2DoDxSZOcSjOjhOdx7/jsfnoLs0FSYxqxBZPZJz6M7J566FyPn2oQx7G4Cjt1
	 4jv19Cg3hGYK/iJfE4/B5v4PN8xA1c8xMtsqgrwRZn+udSDzC6bnSnZl+8+sV2aXz0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne75cg8h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700F3606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne75cg8h
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1383804fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:06:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796605591; cv=none;
        d=google.com; s=arc-20260327;
        b=S8awsc0g+FU5F1fKQ1uYGAFKMvgAZZqQsYYwamM5ThEHciccKcrbpFo5UPz++Xqifn
         s2WLPLln3H9YJEUpvfTbkBXHLP9nC0sSNzteLXnXkJA4jtz+y2KswLzZXhBknXUZOosw
         56nqWvV4fN/AgMyrAFVSo3KnMB4vmw/6DlCdMs6AqHYbxkKCRCVGCPfRRZB5h1Mz22+L
         xR7LHaMikm0jHWymU0JUDwa9A74q/o3CKIifLAmT/Md5igHS6FaKIZCzA1Zz2SHmh9JY
         3o9hZ7SSgvYUxc1Z5zWKiDNd5HBZNEDFD52W4YGZAxEETGXrdhnNGGmBeIzUaPVQ4XEF
         cfzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oWUU7fS16j+vD0ZxKkMXJDcFpIkY2+ECU2uV/nNLOuY=;
        fh=cQFa6kWNpLtaK6d3gXBmHaUKMcWR4dIHu73V+0X/TMk=;
        b=SIKGV49BDWhpO+bouW7e5MkrXn7KWY01vgW2/eYTUv59PC2b5WDoGKVnQJ8ORT1BkI
         h2RJclRs2xKMr7GeL9czn8rag5lDYaRbzq+F2qzr1mi2YD2PjU7Uq1DCPcDTcFzWyXXS
         q/HskaI5lyTqJDWZRWWKmdJn41ysbLqN0GAmtEoMZE5G1byLLehnuXl21cn7hgdcrscY
         Q9JW1wpcuyveZb8XvtfXR5FlDy3AXVJkz6zrGEngTBTIFCT1DGXRhOj0SnYQ9vGQRHFI
         u4OVoSkuRsrMX2G1BRs7xj3hgcUYUPoCxqQoNUsSHLttWUSrvqDz/jdI2JI++9SZf6O+
         N3Gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605591; x=1797210391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oWUU7fS16j+vD0ZxKkMXJDcFpIkY2+ECU2uV/nNLOuY=;
        b=Ne75cg8h7oEhmeuH0rOCAzfg4gFf3dPCH74d2zK5S+gGb1q/mCF0OzvNcE9kloRsrn
         MRkOcs4tXyoVj017OpHyMH3BCu6B/vazZkKjWLP6nQ1tjHcs2c7uyJZsimSjqEcrSnWc
         xixloI0gZfdZkvZ8HgYtT+xQwP0z2oDYXW1j9/AwCQlXaHhtJ6dQ0AqAfRV3QELYPOar
         Mn4qQPNytKl0/Q3NBJtPS9O9IjQRM7+wXJFqrfw0ZQJTaURRF05tP8ru/PUvoQT+01EJ
         hZe+u0Z3G/LVv9Gv0YXYG3gKV1yLr4WE+tqhr1zXsJGJHphnjarKCi/gBoyoKieoHGn1
         UGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605591; x=1797210391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWUU7fS16j+vD0ZxKkMXJDcFpIkY2+ECU2uV/nNLOuY=;
        b=CF3yjQzXkzbQnqkDM4H0CTOpz42z1+AYRJX6Y+MZlwVbsUSyG78UuPpHSdpAOb9Enk
         kQLjhrCtxwPpDIFrAOOFfvMzbaUX/mhYLI8ZYILDxgLghKwyZa/k621svFzNPe7e/GR+
         Ano+HLfMdEKu+7IlJUo1lTimgtxfSnhcnQ2/3pYXpA7KiQT5ROnDp+9MURo3igmwXr8x
         J35KdI5aGLmdTPmk/XqPBGqrYIY2dBj1+q+BZfH0oGI2u0j4Zdt1xR0NNnZ1OkiDRy57
         IBiwuPd8qXgENDotR+S6gDF/xFBgru2sJ1JuDHmos4lR9Rh34w4AtFGIs63689G0Xq/N
         yjAw==
X-Forwarded-Encrypted: i=1; AL+hErHH8ozts/Bufff/vuwsTagtaCaKOVEYNtQHwNeeSfMl2xWA7U9z2ODlNIKxVN3wHHTpwgZ8SfVq2sDEVps=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaCAFAR4axAbO448bdwPuSmSDI6nRnZdrnGuJzpfbjTQEON7pJ
	/rn3iUTrnBVgj9aF0N9jbm9IG2PkJEoJP/N6EkFnslZbqXaq5VnHT7lW9E8X/pjOFb3H3nzmlPe
	/G5zrTMurD/3gsqsHnPRZqygHDWT2A97sSUtv0Xg=
X-Gm-Gg: AZFdTZdKwhT8vZ63SvO/7YIiFRXy0k2TckhDJqMLgMtLGBfxsrHRwEvqhBB4aFtiCYO
	IohOaTkacTA7GyMulVMDU6bBnt9tQdYMC4J5LlLp7dcUtWKLxVjG18LOEr7ogEezdA3RpjxKMf6
	Z0WsUlGxsdv23ZhKzeSR57aXCoID/4bHRe9StueCyfmZAUwadP1Xn3bUe2PjjLTEufSQSDoUI0e
	5M9s7QaceTS0z50Q7T2Gf+wnYKYSOwQiNJUNuWL7sDQzlF/+xOJU8iO96O7jN6gGlzx2bcetI8x
	yp1c4+rJ5kDThV3IFpNsSGzJYFPchYkjjQ5NVjzwNfgBDFBgnalRBzSB5xPQPa/lqc0Lhog/9Bq
	JT29erkIo+VsmDv7lloPPijMLSigMhu4PMAhoH263dqL2G+FrkU875yC4W1NadQ9tdyFrU236
X-Received: by 2002:a05:6870:5390:b0:4a6:d647:9bb3 with SMTP id
 586e51a60fabf-4e3d78d2601mr7409392fac.57.1796605591272; Sun, 06 Dec 2026
 17:06:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203083330.3300442-2-jiangtianfeng@linux.alibaba.com> <20261203092937.3428647-1-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261203092937.3428647-1-jiangtianfeng@linux.alibaba.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Sun, 6 Dec 2026 20:06:19 -0500
X-Gm-Features: Aa3M54rERu_QNeof7KLVN8HkpuKtVOMaJzejycJ7K8JY4ruphwe0U_M93F_Lwa8
Message-ID: <CABb+yY3Te19tZhMdpSU3zgDotw8NMcyC0n1wPEM+Mr5ouHMq7g@mail.gmail.com>
Subject: Re: [PATCH] mailbox: tegra-hsp: Reuse doorbell slots after failed startup
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: thierry.reding@kernel.org, jonathanh@nvidia.com, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:29=E2=80=AFAM Jiangtian Feng
<jiangtianfeng@linux.alibaba.com> wrote:
>
> A failed startup leaves the HSP channel and con_priv bound after
> mailbox core clears the client. The next xlate skips that stale slot
> and allocates a new one, so repeated failures can eventually exhaust
> all 32 doorbell channels.
>
> Reuse the existing slot when it has no live client instead of scanning
> for another one. Active clients are still rejected with -EBUSY, and a
> slot released by a failed startup or normal free remains available for
> the next request.
>
> Also restore MBOX_TXDONE_BY_ACK during startup. Generic channel cleanup
> changes ACK to POLL, but doorbell clients expect their original ACK mode
> and do not initialize polling. Reusing a slot without this restoration
> would break subsequent message submission and TX-done handling.
>
> Qoder, an AI coding assistant, helped analyze the failed-startup slot
> lifetime and draft this change and description. The submitter reviewed
> the change and is responsible for final validation.
>
> Fixes: 0fe88461a0ec ("mailbox: Add Tegra HSP driver")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/mailbox/tegra-hsp.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mailbox/tegra-hsp.c b/drivers/mailbox/tegra-hsp.c
> index 7902af16433c..30688761eff5 100644
> --- a/drivers/mailbox/tegra-hsp.c
> +++ b/drivers/mailbox/tegra-hsp.c
> @@ -337,6 +337,8 @@ static int tegra_hsp_doorbell_startup(struct mbox_cha=
n *chan)
>         if (tegra_is_silicon() && !tegra_hsp_doorbell_can_ring(db))
>                 return -ENODEV;
>
> +       chan->txdone_method =3D MBOX_TXDONE_BY_ACK;
> +
No, please. Core resets txdone_method to POLL only when
mbox->txdone_poll is true.
Also this is managed internally by the core, drivers should not
directly manipulate it.

Thanks
Jassi
