Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823604;
	b=3ku2h+BaoSW4XmYTtbWmd04LeMDnipwFBkFxNvvLrsDYrRl6yDeFapib0MwRQqBxWqJA
	 YUd5IuQ3IR9UbPYmZLxThJny0lC+rQBanSZpZXcAv4H5eUP+Am9owQQnR/Oq4ulyHGsDw
	 Xxij0MHcFgRRif8gRW6YhIVS6Rk3zM87ZmVhbODW0NT4mTXoOQSV3nPsOLtwtYU59xXj7
	 sEu5dAcamhcjPsefTDCs+Hl0CIxcs+7XH2+XHecrOUl8IOWXZFB2gXFwMsjShbtzR8lOi
	 m3K722BWslg/SmYbFIlV6xa6tcN7bD24qm65bMs1OBB35y+ryB8TLXUyYhy6YriVnVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E+ug7vpKnJveavgD5LOelrxS5OQZ2MZ1V7rP76PrLo0=;
	b=0i/HmoBMSCuUHUCFyFNJO57NuP2s3hIL2o4E717PUYqPzFafFeTeS6xxfLmDpF0CmFEk
	 ieKiydoRI3b5Cal6iq6g6sLyVL5hooSKu5Rc3zMi21A7t0okPwe4pGww7K50Ugy9HpRDh
	 L7XHH+a08U/THUPdWQEAEXXdqqI+uuYA0iGXOiOK/RVqGDPPQolH905lb44SM5oisL6GM
	 ESw8XAm3L0hgbIsj8CQ3QuAZd6VhlibiPN2KK9mpqCmoXgsWjqFr/ZAF6ph8mvIoJ4Bkq
	 MO6d8nos1f4SUwgPbaBCY3Mz/+tlh80L7GLb0rVq6mHuplabZF8xZ2a5/its0D7y8Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Zov+W/1m";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D21A606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D21A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zov+W/1m
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8665653f0b6so693594a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:26:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797823603; cv=none;
        d=google.com; s=arc-20260327;
        b=XXtgBQcTj03d0LE4gIgMZTqshJEJzJQxza1iFK/7a9vPC6Gpu2fPVqh339mjVI71de
         0ong62CO7mm8UgAzRgQmkab7fZSDsKvw2C4xr1/estz6hqir+OwZsbXU5inPuCRMb0nq
         FNYjKIqs1asHabzPOqbJnwOO2ckKr1ebgrRaUc4r6u0yhl8WUEmCl4i2Ylia8445mSgd
         5iQlIKrqYq3k01fO35Wm1lY3VKnlNSqEJthtRxlY0tHM4UAzgzi2M+5xDC8s60bKS7Iw
         3qDw4Kg9qPjmN7sZkEl3sAU86tcmv4kDSA77ZEj5HnvGrlRq0ulDY4ZZAy1f/X4TxAOq
         0hHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E+ug7vpKnJveavgD5LOelrxS5OQZ2MZ1V7rP76PrLo0=;
        fh=AG5xX5l+pJIgnqjOaEPxEQiqABDICvBbIiMviWDs5wo=;
        b=jCLRdx4iMDZZwQcihwgfN/aFgszlSgHSn3xLPT4bpMOyrGXvYtoKdXmS+wT4Bu9JLm
         1T6hnph3oSwnWSUUBFh7Q/8aicVquzqkiOM+72h2qkWuPcNvuuij5GUADsB4R8XO06+J
         5bEfVjMMyl1jlhBV2nrNR+cA9bJmjeZ2SsxWpPNPCPFyAdfJRvW1hLJsvmGjyq8sVY1E
         5bEtGJad64wl4vax2y90qrX9tJFw2p2zicJIku18TDE7kTEk3xs2M8wOik/vKBWpvO4+
         ek7kYPB9Ihf8k79N4xofWAuhCrPR25naXSvKdBjQtqKDZwznQrq3Ykczq6qwciy6Fa9b
         QRZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823603; x=1798428403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E+ug7vpKnJveavgD5LOelrxS5OQZ2MZ1V7rP76PrLo0=;
        b=Zov+W/1mS1oaGEoOhMJMMKYx74QiQuwVldlj1+rRNsLqMzZHy/QbIPiGVF1z98pj6g
         +xxJSiQn57ZH6tSITNeeT9NOextSisKp1I1xavJ0cSYtBAIm09BvebosMR987KQ86k2Z
         AzJQQoFbrskNNJWP//lykz6CNEpmnHVh3hk78M7fgmweirgdymaAtEmtmLa/0fbKJ8we
         u1arPCfz55b2V3e8hGSABnXpsgh+tOeBvzEroJCWo32n3QYnhPkZV5GpanIyx//FjITX
         tW7LSF43OYpBbEDXGFcCv7BKS0lQzj7VgBsQZUHaU72uno9l8A07ZTmC+z9y+1cyHMxB
         4/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823603; x=1798428403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+ug7vpKnJveavgD5LOelrxS5OQZ2MZ1V7rP76PrLo0=;
        b=We/9ZrIBWgA9ajDGxsJgZ0tLVfH9MmOIX4QHcZA9Pt4NbLP2JkOXYVy4gIn9yWx4NQ
         Pp55e+3SVkFp0fWBxB58bWd3fU8TV7GoVraoqzzJyDUDe+KZhBCau1tHQklQhFztfZB0
         6qfq6UkrnVOyOTzopcGmUwmt1Y0GWsQrQ5tI/jZPOs7caGzSxSclmnmOB6WqkRqD+p5R
         7JTeuD5c7QXCZpJ0edxAZEp8lw8P+yfwo5g5jsY9Gv/7ekdZ4yPelhrypERItcjbryHh
         B+O4cP+Kqpf4uQL4jJjfIP6myqLsqlCwJHbriC7FRPPni4VqnCino7izAaLktGfYR3ru
         F3DA==
X-Forwarded-Encrypted: i=1; AL+hErFYXRNCS59HIZQHIbj0QL0+9OuLqC8sbkGvMdkfijD/EfNGJMCKnKXN4/aD5C/xClEqt9oTlZyNaWkTeOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEww7AxOLSI+Hf9lJekae4vNqA3CNFEU9eyaC9d9XlC1+emCLHO
	8Mz4X4HVdQIGfCNm4z7QjAY8ejNBz2mv+QFvPLoCdO0UJQJw/EkFCLZFxqSt8VULXyIyUsQWJNd
	MnR5PwqA7jIqdwilfhAq7R8bKGcSW/x+I0d1FyTR0bvwdZ78=
X-Gm-Gg: AZFdTZc2t+ql8bMiQAQIoSSvEb9d+zprGR24zDwUcH9pbwe3pgJnp0f1Ntf+Lpqj7I2
	qtSKeEhF8a3j3nlJsmiajgbu5746lIhQGANedWKDMZfBNeFvtu7w1LvnWQhdMvJsY8LKKWHMuZi
	h6LnItcQZp9WksR2DK0DsXbrnNJdAQzWjyqQD8VWhFb4cQelG5V46LlUCUaPFWb/5eBJEHw+yQ3
	1bYdd3QarYV3BMAM/AXTF5AHu+39L1FI+lromIRCNcT7XhH+OqNV+Nj4hhy4C3NAFdbSEYT9kOp
	hLdEMVGQNFzHJA3CdQ+dih4Dmp+sSCGMfc/aY27lvr0u5PEVcQxjARgKD58Jv6T8L3+6hYQuT9D
	SXLKGobn1V6+7vbZsAUS+ShBG2LVIr8tNk7P69HPiIvyiA9IyzK8iAQYC9GR7G98iumlvNR0bcw
	XVXmBmXTxtWL9x0Wi7SmImc97Dchnbuyxl+YLpvIz3
X-Received: by 2002:a05:6820:1899:b0:71a:fec1:da41 with SMTP id
 006d021491bc7-72ecad222e9mr3831327eaf.37.1797823602763; Sun, 20 Dec 2026
 19:26:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220102128.1492541-1-wirsbf@gmail.com> <20261220102128.1492541-3-wirsbf@gmail.com>
In-Reply-To: <20261220102128.1492541-3-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 11:26:31 +0800
X-Gm-Features: Aa3M54rPo14CrxeJFCORn_bmsbmRjhWS0he1ZNnCj3L8LQZaq7LreO4ISN5nVp0
Message-ID: <CAKGbVbvX6Wvz-V3-8HjfVRRrriyrxgcStRa4QXvd1F8cijGRrg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] drm/lima: fix integer overflow in error task dump
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 6:21=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() sums the size of all task BOs in a
> u32, which can wrap with large BOs. kvmalloc() then returns an
> undersized buffer that the following memcpy() calls overflow.
>
> Compute the size in a u64 and skip the dump if the accumulated dump
> size would exceed INT_MAX, the kvmalloc() limit. This also keeps the
> u32 dev->dump.size from wrapping.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
>  drivers/gpu/drm/lima/lima_sched.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lim=
a_sched.c
> index 5e418ed39..2850f75bb 100644
> --- a/drivers/gpu/drm/lima/lima_sched.c
> +++ b/drivers/gpu/drm/lima/lima_sched.c
> @@ -281,7 +281,8 @@ static void lima_sched_build_error_task_list(struct l=
ima_sched_task *task)
>         struct lima_dump_chunk *chunk;
>         struct lima_dump_chunk_pid *pid_chunk;
>         struct lima_dump_chunk_buffer *buffer_chunk;
> -       u32 size, task_size, mem_size;
> +       u64 size;
> +       u32 task_size, mem_size;
>         int i;
>         struct iosys_map map;
>         int ret;
> @@ -308,6 +309,10 @@ static void lima_sched_build_error_task_list(struct =
lima_sched_task *task)
>                 size +=3D bo->heap_size ? bo->heap_size : lima_bo_size(bo=
);
>         }
>
> +       if (dev->dump.size + size + sizeof(struct lima_dump_task) +
> +           sizeof(*et) > INT_MAX)
> +               goto out;
> +
Mali4xx GPU has VM space less than 4G. It's possible to exceed only
when a task uses ~4G
buffer and add some metainfo. If you're really afraid the overflow,
just use u64 for task_size
and mem_size too, so kvmalloc just fail by itself instead of check by us.

>         task_size =3D size + sizeof(struct lima_dump_task);
>         mem_size =3D task_size + sizeof(*et);
>         et =3D kvmalloc(mem_size, GFP_KERNEL);
> --
> 2.56.1
>
