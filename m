Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521538;
	b=Q5l/hQ67Qv9Say966gvfDjwqYA2frIhSWo91tUEo+2SiNifgWf3/m2a1QWbUYm4zFBrW
	 gswtbPzaHvoqMc6kflL+AYhk7XUAnGkXcnYzolW98N53mJJEJnglKO94d1WGrf7uPWEm7
	 Yt8o3RIsOsEWU/A08HJvuZgglEpiB2cWANW0MQysS0npgjloWl+f9b8IBFMTazr1YPV2H
	 8lvhztRGLDifOasX9Uh8TaUWIuG2WzO0N8AgD/UKe7O06OBYm5+ygcqUitTKn9FMgKa4H
	 iWY5+f5jLMdl2ofugNaSBbS8eY2pAi994OZtgiIJUbri9ZawMCchouubMKVnchvJcDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
	b=i9323mrede1FOFlupQo75FLdFt55ji6MqUteNTUi0xq1Eh0+qlqfonltfqdwFvxtjan8
	 O+s7n9Vv3t8GUlELaUjnzqodNt4uiA0xNjbqZGFDiH8X5fGMOCkiYIGy3GJoUdDsMQK1U
	 ZU92Jb5lMU2JDJjuhupvTVcwnEY1KblSD0pAxexevBEFOh+C/+lCIDHYRjdPXywnYEhwN
	 0lclyp6roTtqCsER7QY0yOEWmDRcjZBGoLYuUh8vUnJ2C0wgK3O/ZkfkRGOZzWuQgxl3y
	 wmOQNnQXCSOoP4GDCMfjlyeCJ6JISJ6WisdeNv65bZz4/t6arW6J07UEyno06V/7v0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HyVlixru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39251606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39251606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HyVlixru
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so921759c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:32:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521537; cv=none;
        d=google.com; s=arc-20260327;
        b=YP4CcVERbdk7OYHniGfa9bA6tu4zewpJLTjqdt/lsjakwpP3DMfpVCvGWWztModj3U
         +6kCeReA0rUWTqMQGbA68MGVFk0YjFdRBcXnAv17thoMEcMhLAk/PA1k1VDXm1QQmFpf
         JtMwBHFkAn3lJwlfC1DpZusYmN2lwHAEDmt8kXXSh/3jy0CvX9LqsKODMH1g3vmGDswT
         fG52wCs+9V1EKG2WvXChB3caPBQOGmR8HLGnjd/GhVd9OMZdVLUa8g7L4ACPHEHaALTe
         PRD5zYnGYAkzFUCZ5iNGvPaBxkByPOGfeZgzZwBdDx8rX9jAKd62Me0+4tDJ6+PkcJax
         RniQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
        fh=7A8m0h0rfZU0QOZsejQ+kc4jYhsDNZ05N4xGMuBwGeI=;
        b=SwWgu3qzUvqD5DwFLC3ypZmkdeB1n69dqpMHJ557oE5B82Fhs1pvuSn+8zMnyyxLLu
         Y4322i/V+QRmVygn+9Pl4I+aL49ku8U5jpMPtvc3aCRR4ByNV+HcgkxY7H5tn/Hzm879
         GEXerr9fBZDkX8uuWm/eSFV6l+h4cwHZQ7Gy3yuVChUZbKCJlxIfECe8h3kDsnvmiFW+
         M8W2yr12UsAw7dk9Mb1qgNh97zfw/e+T4pgprW20DsU8RP1o9JXixERackhbydu+Kkzc
         nzALA1oqplTDgsV+at6MvJdEjz4lVOoD7QEUuY4YhUF4aY8WGA3xpOojZ6u/aENQdtH5
         ewUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797521537; x=1798126337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
        b=HyVlixruy2j5GGunp1tCMWvBqbqpi7ZYEwn43IG0PsLiwbmo5YMxn7ygHgalomxcRg
         rY5B00SP6tlQf+DAzPviUOzaN/WhGRgInuoZ4IFXpParCuiRN04tAtxQXfHTIfjbQvEt
         E5j8M8dSJOLj+8ZgvRHPfzbZ7vxOIi//oPUT9Glielj4rY9JWS0FstNV7upoD0LGr3Pv
         /YSkqF41dcWTtvOg+KnjGnuK6C92rZAiz/0+sfA4O+gf8cWrwsp8MWtP6YrVwh54yN8f
         Lgi/wW4/A0JTeLHWyQvo51OKsH5gPOy35Sy58cCk0r8PO2QbJsGvj3Y17n3AHeTKAYoe
         GjaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521537; x=1798126337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
        b=TFcobKQlY/YIf8Aw87tjgA0b6bmm7ugM6LebhDKkZYR8uI2B4MGxpQKKx/nmmlRXvd
         6UjESqnS/VBgH8sQrYdiU1UlYsNrj/T3CJaQ4M0XGKK07jbfO6V4qmaaSXfqdUwi1zrb
         UWO8pweBj11RONH5M2kQCYFBsVOFJnnoSthrFElMdpW2Kjw0yaxSlV6vbDqaPtU4xeBo
         sCwQLUOLm8iAvdCFu+gBfz8fM6CLg/Eq8ixrrZjmFu88nrX9tAMQuvTCvlqXeFKm8pEd
         6UOyOdhFKKSK9v5nLyeopDsbhx+OcAcdJa/xIINaHU+y/yCJCUXuzwEQto7bba1ZhSCv
         Y+pA==
X-Forwarded-Encrypted: i=1; AL+hErE8/xQKc3Xwwp+K5N2AK1EzqHaKfH1lW4J4ywR2q/bi0xWHqo8sNetXhw4Rt+Lewt7C2C2vPbcVjxLOHSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEok+1x9Qu3Nzty88xZVfY/pz93oycgQRa1u5xRnHzCtL3zj/ye
	A/2OgPWyyCisw47SskPImNXECHW/nFYGWqDUreRh+aiQZwyOXySC4Yjvpl2Lo1xIfKgsfV5QK7r
	OAKmcGwP+xOdAnPS22UPVtblP8kD1o+myn9GgDd98
X-Gm-Gg: AZFdTZeRiTzwSmjxpwTb6MZ0DLXRE7NfLK+c8vxVf/B3bZwR14AsZX7s8PpFoT1jCCm
	qkyKXX0AN29FAuluDtUUmPVkf9r3OMUdwOiB7d0oQzNcus5Xo6BX7RsGyMdm9cM2X43cGPuWFXU
	ycFadHHqffSLxuBbNSNgJBVr+C6qVfukYlvund7y6DZSlDdl13gwMFvhNmHNzt+XieJHkhvIU+9
	rWS6oWnJbP2lRdRHhf7dpxaaF8hCgKMJf7KP8K/bNvETkLmueCUNBpdQRo9wxTkYj5/jEL8qUoX
	oVhLbt+qoJSvbBAljpbQKWJA1eqDi4Bs7S27Vlk2woq33fsWSrAR/KAHqbdy8bpqvamT7t+sDu1
	fJqTmViIjV91wAY8zSOoCvAD6YP4VF0brsUI03tbN1vf+4I5sB71NAdhEQ4T0olinWgWHwa1Hf2
	w=
X-Received: by 2002:a05:701b:4512:20b0:187:c940:21b9 with SMTP id
 a92af1059eb24-1bc09e49fd4mr1845612c88.30.1797521535598; Thu, 17 Dec 2026
 07:32:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-10-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-10-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 17 Dec 2026 16:31:37 +0100
X-Gm-Features: Aa3M54oW-PplB7I6UxhD9_s_YjqRdE1JvKVYTuEZMUxmiNNVmIMFbis0Z84zliQ
Message-ID: <CAG_fn=Whhh-CZu3qZEgDE6GwEuPRgK4w8HBAnqPABH407pTWMA@mail.gmail.com>
Subject: Re: [PATCH v5 09/10] stackdepot: Store compressed frames in stack records
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
	Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 2:38=E2=80=AFPM Matt Fleming <matt@readmodwrite.com>=
 wrote:
>
> From: Matt Fleming <mfleming@cloudflare.com>
>
> On KASAN machines stack depot can exhaust stack_depot_max_pools. On
> 64-bit kernels, kernel and module text addresses can be losslessly
> stored as signed 32-bit offsets from _stext, thereby reducing the
> number of pools and saving memory.
>
> When every frame of a persistent record is within +/-2 GiB of _stext,
> store the 32-bit offsets in a new 'compressed_entries' union member and
> mark the record STACK_RECORD_COMPRESSED. Narrow 'size' to u16 and add a
> u16 'flags' field so the 32-byte header size is unchanged
> (CONFIG_STACKDEPOT_MAX_FRAMES is at most 256). A record with any frame
> that cannot be compressed keeps all its frames uncompressed.
>
> Evictable records (saved with STACK_DEPOT_FLAG_GET) are not compressed
> because those records always allocate the maximum size anyway and
> compressing frames doesn't shrink the allocation.
>
> The hash is still computed over the uncompressed frames, so identical
> traces deduplicate regardless of representation.
>
> Record sizes for common frame counts:
>
>   frames   uncompressed   compressed   reduction
>   ------   ------------   ----------   ---------
>        8           96 B         64 B       33.3%
>       16          160 B         96 B       40.0%
>       28          256 B        144 B       43.8%
>       32          288 B        160 B       44.4%
>       64          544 B        288 B       47.1%
>
> On production KASAN hosts this reduced the number of stack depot pools
> per 1000 stacks:
>
>   arch     uncompressed   compressed   saving
>   ------   ------------   ----------   ------
>   x86-64          15.80         9.25    41.5%
>   arm64           15.97        11.64    27.1%
>
> arm64 saves less because we run a lot of BPF programs whose code
> addresses can't be compressed.
>
> Suggested-by: Marco Elver <elver@google.com>
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Please address the Sashiko finding and the KMSAN nits below.

Reviewed-by: Alexander Potapenko <glider@google.com>


> @@ -833,9 +907,15 @@ EXPORT_SYMBOL_GPL(stack_depot_put);
>  void stack_depot_print(depot_stack_handle_t handle)
>  {
>         struct stack_record *stack =3D depot_print_fetch(handle);
> +       unsigned long frame;
>
> -       if (stack)
> -               stack_trace_print(stack->entries, stack->size, 0);
> +       if (!stack)
> +               return;
> +       for (unsigned int i =3D 0; i < stack->size; i++) {
> +               frame =3D depot_stack_entry(stack, i);
> +               kmsan_unpoison_memory(&frame, sizeof(frame));
> +               stack_trace_print(&frame, 1, 0);
> +       }

Nothing poisons `frame` between the loop iterations, so it's okay to
only call kmsan_unpoison_memory() once before the loop.

>  }
>  EXPORT_SYMBOL_GPL(stack_depot_print);
>
> @@ -843,9 +923,23 @@ int stack_depot_snprint(depot_stack_handle_t handle,=
 char *buf, size_t size,
>                        int spaces)
>  {
>         struct stack_record *stack =3D depot_print_fetch(handle);
> +       unsigned int generated, total =3D 0;
> +       unsigned long frame;
>
> -       return stack ? stack_trace_snprint(buf, size, stack->entries,
> -                                          stack->size, spaces) : 0;
> +       if (!stack)
> +               return 0;
> +       for (unsigned int i =3D 0; i < stack->size && size; i++) {
> +               frame =3D depot_stack_entry(stack, i);
> +               kmsan_unpoison_memory(&frame, sizeof(frame));

Ditto
