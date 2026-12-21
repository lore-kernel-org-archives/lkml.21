Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842675;
	b=HwtqEtGKuO1gSTHRdpkHZFVd5KLUIVSPZ+otS5xkAHT1YtC92ZPTYASaKq5mfAeGl51H
	 3JfQ1nqkEKM9AbUMi5WuYSKeJOGgOGDozuz/OEdAJybGdXA2/AJMV7AwKzqkQ7vp3jkHo
	 XZgPtY7YMN/Pk1bjG3WNrNEyDp8gT0DbFb3r7nNP4jLniqT458FumzRI+mhgEzaFEtHtB
	 I+8+Oh4Q+PsbueWXEI10dh/m3rbSc4UxlopF5PjnEt1aZfPLrHXmk6sU1YMKuzHMk5Efa
	 1XIjrdgTNh9HrKrSYgnlx8YmMFH38k45aiuiklEAdvXD5kNdwNv3deJnpvdYPXlEvbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MYDqH1dRt30uAsjOsrfAlptiUZCrmW3LLI80He4jQWg=;
	b=nL5NDwFsvjP7pYiVfjLqYHoTNHI0IJ8cQuioKBqz1KlDE0nF9cTdfpYXA0CjGfc89fDZ
	 lrEzrooxSFOfmz7AcWgJ9apRs9Bmt1A9kf8YFG7+TKh7zIOect8mWymEvAXt5A5wXvhkw
	 5rlP54lvJcLCNXzc7eHb+1Lp8rnhpXHhcdRjvWJ/THQAkwMte55Z5iXz8VN3QJyw7n9PU
	 zg09UgvvSCKa4kl9NKRUd/FjnGY9tN2CUAKqiBUZB9HE1QsAICic0W/zRzXFnk34oEvKa
	 HzWrfV6DxpBtKwMrDinh5GF6vMUh5NRBXfMm2s00/Q/liR+OMz0dHQckV8I+l/o0x/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KK2bU7C+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7434E606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7434E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KK2bU7C+
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-866744e30b7so92665a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:44:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842674; cv=none;
        d=google.com; s=arc-20260327;
        b=Ok1n2X3K03ZTKr2cAL8sJpGM4rg3w3drnUhVKdRqKyTnB4/pL8dYhMnp+s9JfBUgy8
         HAoqPOVkcz2dJkHc3MxZ+BnEkCvtbOptp0hl4h2sfw5W1NE4Soxy81uwBPowMNEIQdNt
         v6hV6Xa1yP3AjK8/wfW0JU2I1qW+WiNNf96Blg51eLsY2ToswuFbujeGexK5bfb67uDS
         7fhx5IBM7Ed49fbG0EbRh9Z+LKIUY16SIC4LGLQR5muneNotSs+DJz7h7lucoYEAnGxD
         Tnwj1eKD+PEBo0be9DuKC0j+P1K9lZEVJhK4jGC68tFiTvqW6kWmfbesvs4I6eYeW2xN
         4joQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MYDqH1dRt30uAsjOsrfAlptiUZCrmW3LLI80He4jQWg=;
        fh=rNSsfGWhYjHqvO28g16wpqFp9BbFRTZE7zGQ6vJeleg=;
        b=XIA2ZzC9f9DbGCwUht+Sq8dd9r/eOUREbm76tkvRONiWm7ZfubrHIEwg5KnX3uBVKP
         HlGaVAWOsUBLQWMHQRNdJtqAXGUKGqVHlWnn7ntV5waWtp9d0t8lN4MyYYrQm084x+ix
         Vd23GYP1C8CSkfstxPss1XAg3Lpz+1iSoI+P0uC3Ex552cyi6Gc2drQ7CKtzHXvHGZDV
         eWRVZWAnvwAhtxcyYBuyd5Nun5NZDNQYZQprazfPs7tucOJOCfL7JHnA3YmzhVyRpKlQ
         H39qu/SsL3dMoaZyAlXjqpSG6yMPJqn2jOOTqrA3fSaEURKT6jjS/nYibSJyGKYlxEvP
         tD6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797842674; x=1798447474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MYDqH1dRt30uAsjOsrfAlptiUZCrmW3LLI80He4jQWg=;
        b=KK2bU7C+6r1DTFQw2DjZe0oZHX8IeWjq6OyfBw3tTA9DpWv7kMdcn69cXiIgSfkm/N
         4lergDKCbrdY5Y0Tu28A6GKn0jhwfzijqQCwm7a1nsPq23ShoiMSeZh4zyXyKMbBV0o9
         u+5nDCSVIo+ngyO6oS++/tygfBSGOKzCxJh3zBpwmjP2MMExFcx1cNrewNfo3aVSkpsc
         ejDa1FkbVNHbB1FcN0Ntt/rw7Zv5tsqlpXnXs5YDdGvO2Ze/d/7FDAm44K+brTMOHLGO
         hcua8goaeICQ9SwUOgn2G5Fe9UtqZVMnuQwL1/k2aY0SW6MlAbz+LuX5eS/InoYI8bte
         uUYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842674; x=1798447474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYDqH1dRt30uAsjOsrfAlptiUZCrmW3LLI80He4jQWg=;
        b=fNz+tH2zm0BhSww3LcI+iOdv87HCW/UDL5+joomSNZ8ZE1nzxTjw9rh6jUKttFLYoJ
         HLge0NW7SZWL6biTgudB1mifZpZSXdMNajVxFO0Bwbp6yeV5QkQkNWB8fTQcdOwMMG4t
         iPMOxSx9C5gAILktDN/QTAL7crPBoFBM6uQuRDCPy0uZUSkP+pgB3Gy+zyiRhwUZl/Jt
         WSMx9yhEXQ00wWjbmS/WMZ+wj+845GTWQrtoDHL/Q+2YFnX6f3Cv2L5480X2k7kNwo9z
         GnBP1epEDLd+dQqSloRoEuadonM/jfWkQA3iogyO9Bnb52O5xDaubIF9OZ0AXUPK8iyK
         h8/w==
X-Forwarded-Encrypted: i=1; AL+hErGw8lxczNzs3SDBkXYwUTqfIsN+4I9ikQlxjQPrIhcVKHsqTpgULUQs4Rvr1ApyHluES9rohS8e0hcOVUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9JUjCiBQO6JjgVX9/2zsdatXTmqheEyeVztVQO+RzhynUtwMG
	ebIp7IxR+IpnadVyLNbM7Z6pc4Sb0qyi9f7vaervOksiPoj4a9iJ7isHk/r3MTyEY90Kqx/ZNSk
	jHvJF0AwUzNOP7mcNdOdKh6pJUGSWPtw=
X-Gm-Gg: AZFdTZctQPEUlclE5Z7iyQRCyAnzV81Ci1OydAaFtmYsOk+WGLgw4bct3lNcf4jx2Rj
	tK5qW2iq31vjXwf2PnfKLDcSP+mUWGhSHXypK3tRH6ysGIrBOf+gFWHc5bnW+p3sxqFMRmlQ+49
	nDzA/To3OMKINkJ68ALTcOdRGJoJUtP+epTdnnT0u6gdyd3fw52NB1hdWYA3fwf+0xkEiwRk8Ec
	5PNkTmQwxEs+a63LTcz21MC3M5AgxzAIon3hGGkNcjZz5CJUKeySErYNa1o3Lbe+0vtp8DLH8uL
	PYGxbErV8nB/jwJCWWaNlV1b6MpDDqa9iGEy+i9T5mUvV7Rxm1WmtgUECw8UMtz+TuicN1FRMsC
	j9aDLE7MMYZ4Dvtc6RmgNqfvknoRTzNMnouya8qnjVDaFQpXI3FmHKqTtb+I7jLOhIfgdaVNLaW
	kj0yumZCleCJwPy0N1WhE=
X-Received: by 2002:a05:6830:2b0b:b0:865:c65:42b5 with SMTP id
 46e09a7af769-8664ba8c4ffmr5729614a34.27.1797842673948; Mon, 21 Dec 2026
 00:44:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221044404.1858030-1-wirsbf@gmail.com> <20261221044404.1858030-3-wirsbf@gmail.com>
In-Reply-To: <20261221044404.1858030-3-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 16:44:21 +0800
X-Gm-Features: Aa3M54pDfJzSVdt1AIbaUDQ7NPw3weofUx7aukDessdXzXbqhTTzom2gANdo-vk
Message-ID: <CAKGbVbshUk6WD=Oc-bC3PcZjC5-nteS2LcwkncOmsvm_=Qvruw@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] drm/lima: fix integer overflow in error task dump
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Qiang Yu <yuq825@gmail.com>

On Mon, Dec 21, 2026 at 12:44=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() sums the size of all task BOs plus
> the dump chunk headers in a u32. The BOs are bounded by the 4G GPU VM,
> but the chunk headers can still push the sum past U32_MAX, so
> kvmalloc() returns an undersized buffer that the following memcpy()
> calls overflow.
>
> Compute the sizes in u64 and let the allocation fail for anything
> above INT_MAX, the kvmalloc() limit. The bound is still needed because
> kvmalloc() takes a size_t, which would silently truncate a u64 on
> 32-bit ARM, and on 64-bit platforms kvmalloc() warns for sizes above
> INT_MAX.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Suggested-by: Qiang Yu <yuq825@gmail.com>
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v3 -> v4:
> - Use u64 for task_size and mem_size too and drop the dev->dump.size
>   check (Qiang Yu).
> - Keep a single INT_MAX bound at the kvmalloc() call: a u64 would be
>   truncated to the 32-bit size_t on arm32, and on arm64 kvmalloc()
>   warns for sizes above INT_MAX.
>
>  drivers/gpu/drm/lima/lima_sched.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lim=
a_sched.c
> index 2457286f1..4dac72f85 100644
> --- a/drivers/gpu/drm/lima/lima_sched.c
> +++ b/drivers/gpu/drm/lima/lima_sched.c
> @@ -282,7 +282,7 @@ static void lima_sched_build_error_task_list(struct l=
ima_sched_task *task)
>         struct lima_dump_chunk *chunk;
>         struct lima_dump_chunk_pid *pid_chunk;
>         struct lima_dump_chunk_buffer *buffer_chunk;
> -       u32 size, task_size, mem_size;
> +       u64 size, task_size, mem_size;
>         int i;
>         struct iosys_map map;
>         int ret;
> @@ -311,9 +311,9 @@ static void lima_sched_build_error_task_list(struct l=
ima_sched_task *task)
>
>         task_size =3D size + sizeof(struct lima_dump_task);
>         mem_size =3D task_size + sizeof(*et);
> -       et =3D kvmalloc(mem_size, GFP_KERNEL);
> +       et =3D mem_size <=3D INT_MAX ? kvmalloc(mem_size, GFP_KERNEL) : N=
ULL;
>         if (!et) {
> -               dev_err(dev->dev, "fail to alloc task dump buffer of size=
 %x\n",
> +               dev_err(dev->dev, "fail to alloc task dump buffer of size=
 %llx\n",
>                         mem_size);
>                 goto out;
>         }
> --
> 2.56.1
