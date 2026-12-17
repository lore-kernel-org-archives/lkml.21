Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797477830;
	b=l/GH0GHA6UW+JN9HNLUVxMXVEHzD1kvNYeLy8Iaty6hjWSI7jl4PH9B5kKllyF1Cui1A
	 FaWNvYSdMyjrdijgmEvIc9uQL85kgR5+x/nI2zyk6jjyj9cidKbpjXi6NelfTZi5ZaCVy
	 +9e6jntNw2j6g0thr1yvr1w/VMufEnXgkxtWy7D2gOuXJ2pt5DYP8vvFVgoh8FQ5g9Bkr
	 4NuAEUeLYF+DopGI0ec36OoHhn3JBxrYmaElN9sSzwCn8q+Fnc4brV18c8FuvekzK/l4v
	 97eKGljm4Ds3sYmNFpQXRwAlFz+kgq7WAILU+3Qc3HaQji23qsisGnA97zx7d0VqH+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/FPZtAnPDO9oVwpqVIBzeH9NjxgV9U3nDrJd/72t97I=;
	b=wdWph6ElUZzYojv4wYm179xPHXj7G0GDtT1AeauXPKJZyDFFhtIU8bVQXcP1I1ZjAbD5
	 ZQpAtfld5czdXU53UhJZ2QxQqIf44Yy0Ox6+CtLLQR8Jmi9EbupqXE6yLl3UDPHxYHsk8
	 9RrCS1pfKJtdpkJNQ3ybZKJb94lwGWCgYg0+UWpDdPmJw3oaO8ew+bFF7QLSRsM7IO47s
	 TXvHgAhQOQkTocHCDwLAJ2m48KB1HuPJ9POfvqAiHVLpBlA5cqVc+dJRRu51si+rDziZi
	 OwVY7iicz4PoJHGKu1BPUT1fBwewHlV9RLCeyywUXn98Ke0nHIP8HAPzpJ13F93kN0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sw+8yK4m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F8A606A322
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sw+8yK4m
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-54492d8a988so179121cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:23:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797477829; cv=none;
        d=google.com; s=arc-20260327;
        b=hr73o8Vt6P60A7j86jsaD9koqbLBkhGY48FBoPSBUGRDa6t6rmeyx5x+KcC1eB/UcA
         GJlIo5vcmhb13ISPgFfAL8CEt74vz1fRZ1Ej+/1SaLCjOAEziL9e0P5oVgPW/IvJbh4M
         5xMv+q9mtSwQZ2GGcH6LRys9XTGzwURriu7gK3z3OumTAFBmdjo1a6FScBB62T/FnW/Y
         phvUdmRbCeQGZZOOl6pWzlx0b7TpggLpldeFxyI/S4ndwdM5NrjAu3ZRLxolF6nn4CCq
         azTp/3QP8vDYA7akURPIW3ZHObiujsw7nZAFxUz9PAtBLj964C6nYA8GFeTtgq3X6Dq6
         2M7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/FPZtAnPDO9oVwpqVIBzeH9NjxgV9U3nDrJd/72t97I=;
        fh=MXFOYTx0C3LsKzhJ+olpuVjlmNmpkpi6SNtcao+LjM0=;
        b=NL06JDHnZk8UrZJsn0aK6LiqX4GddaLLJbY5ZLBdhbVpwI8OMTjxyBM4HKRXT7ZOiS
         8P/ZpX8Lda7d+wUQ2oGlglTUgMHCte3fR5sRiDcZ3/L3l3irIbWrolP7BioUvLxGSWg+
         LauyeQraP/JXhGyt797pyGsdPiWPOqpHk75jAzoXHtveb2F63KkDz2crf+Rpi85y5qJu
         cBfTmYy/XmS5phlw+1w+gtVEyKU6fGfa+Dm60/L2hfLIo588WFlIOlEXNX4dB5G74czK
         MlVxUZxz+rPoGgvftpiM8WlqTespV/ld+5p/pL4q6W2w2SolygnxPv/aOq0pY7SRuRrv
         n9vA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797477829; x=1798082629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/FPZtAnPDO9oVwpqVIBzeH9NjxgV9U3nDrJd/72t97I=;
        b=Sw+8yK4mXJvRB32kAWLZwFDbs7SbFiuiuRHNuBzIrn2uiu0ZQU9gFlx1emYYs1FnG0
         qVC5xsQckfI0LNX/W3HLvv2EUOGRT9ysxvaJqOeQL9eHOPDW/g5YFG/jztVcDN3vxmY4
         lE5rJyFuNloiWLlW6UICMF/wI9Mj7Gnm+wa1e4CLY3Om1ZUd9sOOGHtaYrZ3M0qBdKW6
         fZIHFvFpNPtziiLwTnaYcvNgvfVPuEvd7MUvzWz8kX+NR/eTK77CUK9TePRa1VWqW99H
         nLTXcBVwg5nPDjdwfOmJ3IMWBs2aN/dQmsIFOnukypElht4ACWshUlcwOx3r+83Eo4pQ
         Vp5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477829; x=1798082629;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FPZtAnPDO9oVwpqVIBzeH9NjxgV9U3nDrJd/72t97I=;
        b=t78sPYS/lN3eSKd/FIvyf3igEHVPRou/UQBKbzRu+AuTbMZSh4Z481ElNvofq/tHag
         ZmYo/wFg+p8OV3cTi66KGlF6jRrzL4+SVRA5TFj2pkXBx+0ap6ZPPtUtFl9uN7VIDom+
         Ekapzu+N5UaTarhH7qf/F1PoJnxLjqKiddn9qO12LjXt1TXI73Xt+8/FeSaH9ydAkLJe
         1MmdVRh+BGY/FlRA7iVGz6bSQ1v3YvlMh5YOiV1GAlGLQoj4HKouZpg2NSwPZLJYRMoI
         L8BBPLP6u0ZXwhcK1pO65eTMmeo9jrYeCHEWPj4cewGYWJY2u9xHKDY9MEyD6j655PZ7
         xfqA==
X-Forwarded-Encrypted: i=1; AL+hErH/W1kgocOMrg4iJ8wQTjjRiSXJ++gLeqMK/fhbpbBqhj0lToEbe3SH2k7Hudu/EHjCrEuOAx9mbs8/BI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6YjWjFxlz9WeGhYbtqHZ16Mjcc/uEG8dzuD6hwuDemKVUShE9
	NTHvjJVQCIDCo5WT3HrOfBxWmsZU5AlHbz1bvyTsh5maDx/tPWoUYvHsm66AY+OG7TIAa0gZA66
	wraHSEMQ6TaqNSBTSIxYARfyi/0HI3g2SD2tm1Dy6
X-Gm-Gg: AZFdTZco19l5agwH3ONJiDkLQxVG/sq3Ul7JjKn7Q7OrGrmSTgvau/xwG3xpo8gAKHY
	o1J9oo3TZaUYXhqGQuw8h2lTTNy3zIo2H58vwpmyuO4C9qZFI/JXSbvlOQ7S6pHfxE/LwaqSrqx
	GQHlfwe6symm77yXCz4P/NohVCTRp8yJbS1SlztsSHqUr5+jV6nvrh40Qr0PZOzjG05GMsTPAKS
	yp2qnmO1/pOd35sb0BL4GzOuMCstDvpNq9pg+YMizaOz/OZyd1ykI+J1CK35t9rCSn8XM5J5q6J
	N/YZRQAI4UgCnNgSDh2Ju5CdOzTmiEZR3jVc61kg8qCDEOneTRG7coK+JFOSTMiu2aGEx/ODAVf
	nq0JnOjadwbgmXxOI6KDy0jcUTl2Tvbsbs5NNnXPYPCQJ2zmtEn6uv2oHyQ==
X-Received: by 2002:a05:622a:5c10:b0:560:26ac:e803 with SMTP id
 d75a77b69052e-5604a1d86e4mr6883381cf.10.1797477828139; Wed, 16 Dec 2026
 19:23:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-14-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-14-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:23:36 -0800
X-Gm-Features: Aa3M54rVedVA5U8pBw6SKgUZdP36rUSwp_zEkezvauUO6QkF0PjIRu9G0qa7c5M
Message-ID: <CAP-5=fXBejkx3cJ6G4rzg=+PyhVe9ardg7TOOqhn7FN6Q=mcow@mail.gmail.com>
Subject: Re: [PATCH v7 13/29] perf dso: Add read fast path to data_read_write_offset()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> Every cache hit in data_read_write_offset() previously acquired
> dso_data->lock for reading in __dso__data_file_size() and then acquired
> it again in __dso_cache__find().
>
> Factor out __dso_cache__find_locked() and add a read fast path in
> data_read_write_offset() that looks up the entry, checks bounds, and
> copies cached pages under a single down_read(), falling back to
> cached_io() only for uncached remaining bytes.  Also reject negative
> sizes upfront and clamp size to file_size - offset so reads crossing EOF
> (such as 4 KiB-aligned symbol tables) return cleanly from cache without
> falling through into an unnecessary cached_io() call at EOF.
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 74 +++++++++++++++++++++++++++++++++++++------
>  1 file changed, 64 insertions(+), 10 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 368ac76a568587be..4b2153a02e42177e 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1293,16 +1293,14 @@ static void dso_cache__free(struct dso *dso)
>         up_write(&dso__data(dso)->lock);
>  }
>
> -static struct dso_cache *__dso_cache__find(struct dso *dso,
> -                                          struct dso_data_entry *entry,
> -                                          u64 offset)
> +static struct dso_cache *
> +__dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)

nit: Could we carry forward the compiler context analysis annotations
something like `__must_hold_shared(dso__data(dso)->lock)` ?

Thanks,
Ian

>  {
>         const struct rb_root *root =3D &entry->cache;
>         struct rb_node * const *p =3D &root->rb_node;
>         const struct rb_node *parent =3D NULL;
>         struct dso_cache *cache;
>
> -       down_read(&dso__data(dso)->lock);
>         while (*p !=3D NULL) {
>                 u64 end;
>
> @@ -1315,10 +1313,19 @@ static struct dso_cache *__dso_cache__find(struct=
 dso *dso,
>                 else if (offset >=3D end)
>                         p =3D &(*p)->rb_right;
>                 else
> -                       goto out;
> +                       return cache;
>         }
> -       cache =3D NULL;
> -out:
> +       return NULL;
> +}
> +
> +static struct dso_cache *__dso_cache__find(struct dso *dso,
> +                                          struct dso_data_entry *entry,
> +                                          u64 offset)
> +{
> +       struct dso_cache *cache;
> +
> +       down_read(&dso__data(dso)->lock);
> +       cache =3D __dso_cache__find_locked(entry, offset);
>         up_read(&dso__data(dso)->lock);
>         return cache;
>  }
> @@ -1644,18 +1651,65 @@ static ssize_t data_read_write_offset(struct dso =
*dso, struct machine *machine,
>         struct dso_data_entry *entry;
>         u64 fsize;
>
> +       if (size < 0)
> +               return -1;
> +
>         if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
>                 return -1;
>
> +       if (out && size) {
> +               struct dso_cache *cache;
> +               ssize_t r =3D 0, ret;
> +
> +               down_read(&dso__data(dso)->lock);
> +               entry =3D dso_data__find_entry(dso, type);
> +               if (entry && entry->file_size) {
> +                       if (offset > entry->file_size || offset + size < =
offset) {
> +                               up_read(&dso__data(dso)->lock);
> +                               return -1;
> +                       }
> +                       if ((u64)size > entry->file_size - offset)
> +                               size =3D entry->file_size - offset;
> +                       while (size) {
> +                               cache =3D __dso_cache__find_locked(entry,=
 offset);
> +                               if (!cache)
> +                                       break;
> +                               ret =3D dso_cache__memcpy(cache, offset, =
data,
> +                                                       size, true);
> +                               if (!ret) {
> +                                       up_read(&dso__data(dso)->lock);
> +                                       return r;
> +                               }
> +                               if (WARN_ON_ONCE(ret > size)) {
> +                                       up_read(&dso__data(dso)->lock);
> +                                       return -1;
> +                               }
> +                               r +=3D ret;
> +                               data +=3D ret;
> +                               offset +=3D ret;
> +                               size -=3D ret;
> +                       }
> +                       up_read(&dso__data(dso)->lock);
> +                       if (!size)
> +                               return r;
> +                       ret =3D cached_io(dso, machine, entry, offset, da=
ta, size,
> +                                       true);
> +                       return ret < 0 ? ret : r + ret;
> +               }
> +               up_read(&dso__data(dso)->lock);
> +       }
> +
>         if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
>                 return -1;
>
>         /* Check the offset sanity. */
> -       if (offset > fsize)
> +       if (offset > fsize || offset + size < offset)
>                 return -1;
>
> -       if (offset + size < offset)
> -               return -1;
> +       if ((u64)size > fsize - offset)
> +               size =3D fsize - offset;
> +       if (!size)
> +               return 0;
>
>         return cached_io(dso, machine, entry, offset, data, size, out);
>  }
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
