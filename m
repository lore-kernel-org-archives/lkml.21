Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798371019;
	b=GBEI/CBdGWjP+s/lYUNBgn+6FBMVb2CPYG4KXtlsh871EfkcqhJ3lF4djfcik4SQOKKu
	 6U2ryD6AEIfiQXovBlV5PCV7fR5JeERNRwyo8KiussVsmDhxn2+Dg8Jzfz7B6ylPfP6Z0
	 kCTF386asDJO20ZKIPPh1r9rfA9no64gwy/IXx7NyiHNzqzd/AKI7hIgi72t0QKK4rwCV
	 QmNEFAnagtUKI/41cWW4rvxsfjtGkm+6kT3wYHBhgpXr2x2yEnvCuDm7WuaKLJztJquNp
	 5lWtQYsaDsT8rbsQ5xogkYYHXF4FpD6nGmDZUWVe9b6rSDgbi9egBF5A0LWif1e4neQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
	b=5tgfFP3pJwWebra6m/6O1uUy4b1CwXWycfA86S5W6BSv6r+7Wxn8XxaqLui4hKgJfNio
	 KJzJO74JS6MRmGQDVZWgmL85/EHcVzsMHEgScODhPMT0GAxUVc2FmhqEyBm8ftYwC9f0j
	 zM0S1FRlflSbv9tHmz+/PjWoPix18W5krBB0Yk+02hzyb6sts4jdgqP7RnQAUxKf1PNR+
	 zhNoZtdHmMqldL7b+N3vwHgy7oGdfMJC6hHHn7wA6XxG28nNMn+/m+DweJb9eSpx56gA2
	 v+MKGDsSCWLFlubLX449LZWLNxru3gD0liz2QLmRZD7R7D74iFgGLOMiDTluDp9o7DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axEeIF3D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562B7606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 562B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axEeIF3D
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b9694f4fa1so2136547b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:30:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798371018; cv=none;
        d=google.com; s=arc-20260327;
        b=TvR2NLL+/j8VP+eyURQbf0geo3nQP0CSLJAr7oq4mtTGCTTL5EsvgAYQwAhS6dAxF5
         DDoHHxqXIzPNPaqdPxFz8Yfml7AtKJs4bVwCxAZpJoMr8CI+vg+5yG535SdybnLTlM1b
         577WVLQTtOlnGHQftHIrn1blwbH2RqHpyK38kNqCfaR6H2JmbDB6BqfVQ/p1taBg75NQ
         1261xPXXTiS2L3WoZrp2UfCSjYwPtye6Yz8tlimrZWdCvW84oeYLv5CVQvDhufNHDCqm
         4hwIB/OpBDFebROyHwjntz50fKPrlFwKQ0/suiMEhTDEGPOFf+EjtQj6w53Pa3+S/yq/
         hMrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
        fh=M1yXdzINp0e9Yxg59NKbIjQnb2Bz13gRCs0ampbnyTI=;
        b=D43ygZJGpBMiHZn8JBao7R/IZhRwP5DAVfnzCNfZ2bnedyh0cFPPtR38P808wrl9xU
         YY5U9KuIrP55sAgDj7cAwhNeljXbtlkCTekiBTA0NHHAEnTREooJNRy8ZB+ZeQ0dC5Bc
         57G+z4bYZc81+HjVUm+7sS1xbUiSEDzP54gugRUeM3T54RN2+MgkLWHJRyT/aQRXqshf
         5LswC2lrgGLhDzPsg28vlRaJN+BFMo46JHSEq32nPy+tBkFwyzdy5fp2YnnuzFIhHEuk
         2LqjGtURlVQRhnJxrhJmbziLCaUDM5cCZm8P4Z42HkGx2uPUGzVqBB9f9SyRmbQv/TWo
         RqxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798371018; x=1798975818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
        b=axEeIF3DHkwPBwp2h5WoZRS5y15QB2f8m8Xfh+W5NrqbGgvO6FlczSAxNLCFH23tu/
         UiEg4X6RWBpU6YBdU4YaTFlS6ghifGD/LyjasTb7FOMEyr3l3pk7GuXl2RKN8Pj3wuBa
         nOeejVGZgfzAcWLRetPxStzoOvRBnMp2tY0RbXOEFmtkLGHcZizRPrd1lbwdJeXg+n7V
         MpC2KsUgAJvEtgdqKWOHPYTJYJQAJdbUVKWBoKwWe6oKCW9CO7ooMoMZu7dTg1F9Y1I5
         5+rPdIcXMgZPzx9S+0npWLztYISL+ZjkOdQIONBu0yHeIjLUMeyRzeHr75LYR5PAwQbL
         z5Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798371018; x=1798975818;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvK+wOBlvII6euFKbBo4PehY3u2F2FMWwbomWshNRWI=;
        b=FFQkHh4Zlcmj/VGuy4y1lZj6JKEypJ/It7bLDglyA4oxt6kt2KR5XK2mEgUxnHzjxy
         5zQBx68xLTRMKt5IF4rc94JSCLnA8h1PgcSdg6jgt8FSPDaSe++zBF8MSYIwkYQpHpom
         h+WB0m+DnS8+qF+Nga/ekVVP2NWCr0WsoshEMya1B7QuaSKN15KQDIQESsuf/O2d/Xvq
         CKPCk0Rk4FmGar1pJezlRs+WVcH2IPqfJKM+p3QFi4wvcIjxfx68r8BnZ2ScgsOtYo3o
         pW2hC4B1m1yQE1J3lyE7FohnpR0svmH0Kq1NziWa1Xi7vkgcXXf0WoVeyo/VwBtOaWNR
         VdIw==
X-Forwarded-Encrypted: i=1; AL+hErHLv/agZ1K+nUzT+zoS/XAc2oEfaojfjM1koe1RaETTqgktlvcc6gZtIicPoZ9pWW1GVUKvkr7eVfVyqCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgcRJlD6C5Vkchs9F1EZybQf9/MFSDwyw0Xa27A9VTGqGOpBfd
	CmmFVK3Ogiths5Rbml7AbdSva8iZv26o5PcoZoMjGkTnF0Vp18jxPTRvhcqLhZERdjKeBqs5gVY
	jdcpz3alLKVj9Hq90nZw0f/oqcTrq/iY=
X-Gm-Gg: AZFdTZc+ZssNI2MgwJdHSz0Syf72XyVnrQmu0qzhjjAMI6c+0lDqoJXJIMGBMZn55Wd
	b7LuvwYhDraDnmehl6bUqBPL5pQal05MF4znqLUKxs8lbtiTw7t77XawO6GTrwScLGgyhoVwRcQ
	W61qvV1t7Y522JsFOUmJuHnd/GN9A+1NUYpaBHXI7Ona44vWYkbohpDk5H1QWYj+X+hcf+kb0Ib
	VRC11DMRcWNoPFAGpSs72FRlDU1/+CGHlmd7Dxk1zvVuKGac8MoJbOclqubkjVWDJsrhsUDXJLT
	VPZGDYkKgJtxUMq6MlXvv3EBYKcgHG+EhDiKeyR0CEyZUBflGyl2NC/tCWX/zZ4a1NSWFvc7amh
	ElSDRq4llZ8KU5IBTPDUOBTGRwKhUFxCeTYGo5IkjvM941XPdJX7XzUKp7g==
X-Received: by 2002:a05:690c:a1d8:b0:8b7:d7e3:b1ff with SMTP id
 00721157ae682-8b91937f116mr33186037b3.68.1798371018208; Sun, 27 Dec 2026
 03:30:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:30:05 -0800
X-Gm-Features: Aa3M54qIR2oAUwtZWxpGELzE7Zk6IqN4WslkGuQtiRX5cMkurNNghqqGohDpLqE
Message-ID: <CACpmpod_hMFFi5inZ+d3XLuGPM2ErwXVXedyiBqUYw0NUOAGPQ@mail.gmail.com>
Subject: Re: [PATCH v9 00/10] Batched zswap_store() framework with compression batching
To: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, kanchanapsridhar2026@gmail.com, 
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, 
	baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 3:22=E2=80=AFAM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> v9: Batched zswap_store() framework with compression batching
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[...]

Hi Herbert,

I just posted v9 that should address most of Sashiko's comments on the
crypto_acomp patches. Can you please add Reviewed-by/Acked-by, based
on your code review of v9. Thanks!

Hi Nhat, Johannes, Yosry,

I was able to further improve batch compression latency in v9. Can you
please add Reviewed-by/Acked-by, based on your code review of v9.
Thanks!

Best regards,
Kanchana

> Kanchana P. Sridhar (10):
>   mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
>   mm: zswap: Store the folio's node id in the zswap_entry
>   mm: zswap: Store large folios in batches
>   mm: zswap: Batched objcg charging/referencing and pool referencing
>   mm: zswap: Batched entry initialization and xarray stores
>   crypto: acomp - Define a unit_size in struct acomp_req to enable
>     batching mm: zswap: Set the unit size for zswap's compression
>     request to PAGE_SIZE
>   crypto: acomp - Add bit to indicate segmentation support
>   crypto: acomp - Add trivial segmentation wrapper
>   crypto: acomp - Add API to get a compression algorithm's batch-size
>   mm: zswap: Batched zswap_compress() for storing large folios in
>     batches
>
>  crypto/acompress.c                  |  81 ++-
>  include/crypto/acompress.h          |  79 ++-
>  include/crypto/algapi.h             |   5 +
>  include/crypto/internal/acompress.h |  11 +-
>  include/linux/crypto.h              |   5 +-
>  include/linux/memcontrol.h          |  15 +-
>  mm/memcontrol.c                     |  29 +-
>  mm/zswap.c                          | 734 +++++++++++++++++++++-------
>  8 files changed, 772 insertions(+), 187 deletions(-)
>
> --
> 2.39.5
>
