Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797571535;
	b=JqsbdvxuDFSUvssL2mQdY45wJwq7WvqJhV+6q/ZN2Z9hsoG2K6tNLADpmSFYzCn3SboG
	 NJpH2gieBm62VHhIw7kgDFOcFD+OM27RX7vwzJc+4fF64fljShdhCkuBjq3RkMKU7vwp2
	 iZuj64di0BwI9VvcVFbPctCrD28+HbDa+AQj1KVl92Nc3B+nMXZ8JxbZSMkDSHXuLdC+e
	 EbR5kD+f2Y07/BLy9VMqQznn0eHri0GkgS423bEFG6tTpcIizUU86IIuAJZkTpJbqSLXM
	 PY3f0qTRLEZvHhsdJDfdZsaSPDSAdFGd7ay3B9l/Ar6ZAmGAV6SIlMNGpH+jOrZ/1/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yhQNuOXY/iKmgK0geLW9R/z3epAf9iPoje+cH8LHh+g=;
	b=wzGa5FjI4J2inBwqnG5bQZm12+JIcHe2sGc+tb6GWTiVThgU7y2G+CwUw5tJncN1zSr9
	 qinCUSwGXicZ+UtJjEc4VJvTCbWdjQduSK0awGfzzqe4pnlsEC+0yMp62PuQtfhNXD1VH
	 v/v7FvdyBxM8tL6Hrn4VeidLy3vmTLYnN51KfQS3/oI4/5enkdeJnxLtIAHstwayeJTR+
	 yOPjxtNOSeDAFMjqb1FpsRhCfYV916+Vzt9KzdSJxxmI6oV5hxANuAvljKl95BEMZ9j+X
	 YqFWFBd6TBoZ7XIqgdWtid1cD0JKQ8TmICD2BlF5yOfMRXDRxHOKkXKNuuI91AbmWxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BuDhE3Ri;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67741606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67741606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BuDhE3Ri
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1ae7fc5681dso3650c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:25:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797571533; cv=none;
        d=google.com; s=arc-20260327;
        b=RkTddZIpueg7GjPu6Vh+p4qC7oc2ZZ/F1rliEdGJkWkq0StRvBUclr/YQuDUD6Cm0/
         /rtre/TV/2I22EQX2ezoIDP4UsRcYFKOVqhnIne3hlBRZv/y2UKTsZKO/sHb5FhokRyy
         quTFog1fJMTXusxEmbgX+GE6BJfZ32VcIwMb8MIb91ppQL7U+vrOKxzmpISQDxU7s+O5
         pEWSDKEPfFrxFfE0gJ50/oXaT3YzWxmm43KvcQqms/LUR729/Rv23VvUYAghhxwRO+tL
         /KI7q9zPBW3EyHP7U4MLIezCodmv0n0Nhj51d8ttxcth2U1X0cOae1gmMO9KjArcbLK+
         xVzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yhQNuOXY/iKmgK0geLW9R/z3epAf9iPoje+cH8LHh+g=;
        fh=hIqjR/VgDQdIgVdQP5ADsslxANxX9gr8B6evyqolApQ=;
        b=bsNjwKZQ9h0w/MlWPMq733LyCuc4YFCVUAcPpdO+kq2kfGnA6Ak4oK6d7R1GojiP20
         6otgYtVGXNhtW4ys3Mvb40/Wu8zmPq9M1UnSkXP0DnaH8LVK1e7edPl7KK3snrJom7lU
         Elknfe/ogt4xXhZIjcDX9rEWjTaf3Hy44fsu5yYWfck+/F1tk5hRrTym81ivj+NHmjq4
         zX6C7ilfxIFLKHrBladJYgff2SWmk7Dz5DUuiB/5nLXYPr1WLVc/yOp1VqK7ircv6pg6
         GKoaRD6hIfMqhWdgUYmBjoLlBlBBMz0jKpQgNuS1oBO86lT9TW8bfXKXjkzKLHVYqB5U
         U8Gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797571533; x=1798176333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhQNuOXY/iKmgK0geLW9R/z3epAf9iPoje+cH8LHh+g=;
        b=BuDhE3Rie8MXwgqwv7Yie9ZiyhTIWLw0NiedBVTM20LOgm+KFOOelop+dkPB2tHIcZ
         wWRhSPI6UZ/viznWUeM85opz01Qs9QkKFNCNa1A4kxUsl4dFJy1+1+WIh7NW1xYpP61a
         yMANA4alqhVql6PQoWPfP0odeaEt/n0OWgXJ2HIrMinEMgGn9BmqqPpRcYpO2O0UgBia
         kAT2N/3yeesiEeQN6PW3sE7dY62mdBOKoVi109wkG02eARexvrXLLRjGaYiGwAyvbOVa
         yveg2mwACPyoLvSb8VvaDqtIh/ZPUs+bZE1pzRLDIZlfUNlVVgxlObX0SEzppIiMuN5n
         zanA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571533; x=1798176333;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhQNuOXY/iKmgK0geLW9R/z3epAf9iPoje+cH8LHh+g=;
        b=jg21pYHtzKnCuJNI4yUW3XTqYb8a95fm3qg0EzHI/UBmK8vh1AzsPVJHxXrjH+rF0a
         p0FnBbdl7fGVyR3ANa587HlvQmSvT6z8WlqxMww5Knmkz9CeM/GJKt9BnjqWDV4KAWqe
         0ymf4nGFIaoQOuDgkw6QKrnkIaZvtdJ2xry0nPz7d9DxMdjPr8MqKzPVCid8ZEX8Thx4
         jYcxMYCbkEsiEQ8FhXBch8XLgzzoJYBKVwNdyr48JX0/Tn108e12kjHREW/BmzhDATKV
         IU1K63Y1lqR6VY0GgtTz0tCDiV/3gO4tpvVDu/7Pi6PSM4nlVLQCrhpFzmw4zowAS/yi
         r74w==
X-Forwarded-Encrypted: i=1; AL+hErGvfHU2V8dAYK4pZk/4JibQ9BWr0ycHmTBRbeql1QYWBi577x5jqJhptuqOv0f29CieFyhwonpGBSGoWGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvc6Sy8px0OFQUEpj4ckhdum8dF+AnTI2YgxMe1MyLC+uH4dhy
	scRxR89zwhQvPC/hbv7Kq8pVoqUb43ca+MnRFjmt6OUz8GmLtsqD2Ph2yEvtMtlePpA+7cokzpp
	VLWU9BubUBq54n21rTqyze32BkCk2C1S/7os2gVoP
X-Gm-Gg: AZFdTZeuAFPYxnEVCfBKMBCCdD5fuKgCC7BXwCDSozkYLeEHRbKz/y8d0BUACcOQHo9
	dZrLBG51gKW+M2UCSiAPxs19reSOOTC72MzUbGhJCAf4arwdDahae6KsmyuNKwn1tP/y5weAk1v
	rogKp3At2p2wXr2PN9a6KJDsDYe5jOef3XAlMancJaLQZ+DnAHdQ+zon3gQP+ZwMeuPDJyVB42R
	/3fM8SPZ1apR/xUdo+1F2JASlJvkmMqlLpvQbdQ+ddOyZGKeGe65BSEeJm5ndeD09MY9ReIAb/I
	5BKsGaLCPR035Hb0HDDJXt1v0Ux7ARJ5Nov3ENtPU09blvakLLt7SLgYDHxYN3xBjb3X7zraVsb
	CbYV307E4zkUE3r2bB96uf74fKn/n8hSGeKLHFUSWNAn8L3jo/L+OOKgCkQ==
X-Received: by 2002:a05:7022:687:b0:1b5:d768:1402 with SMTP id
 a92af1059eb24-1be21c2a8c8mr383154c88.11.1797571532561; Thu, 17 Dec 2026
 21:25:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com> <20261217164853.3671152-3-surenb@google.com>
In-Reply-To: <20261217164853.3671152-3-surenb@google.com>
From: Abhishek Bapat <abhishekbapat@google.com>
Date: Thu, 17 Dec 2026 21:25:21 -0800
X-Gm-Features: Aa3M54oGy7hKSxFxysObGmtfscLOgJlHF8Pte-GXR4c0qQa-pW6zn02Q1jDRPIw
Message-ID: <CAL41Mv4XJcW_f3YHu5TJ8-n_cHDJ0skYBE_XW5DioaSFoBdEkQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	dennis@kernel.org, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:49=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> enabled, so every percpu chunk gets an obj_exts vector even when memory
> allocation profiling cannot be used at runtime. This includes:
> - when it was disabled with sysctl.vm.mem_profiling=3Dnever;
> - when it is not enabled by default and was not requested on the kernel
>   command line;
> - when it was shut down due to an initialization failure.
>
> If kmem accounting is disabled as well, this vector is never used and
> its memory is wasted.
>
> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> instead of the compile-time check. The early parameter is parsed before
> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> be turned back on after boot, so profiling can never get enabled for a
> chunk that was allocated without obj_exts. If support is shut down later,
> chunks allocated afterwards have no obj_exts, which percpu allocation
> and free hooks already handle by checking chunk->obj_exts.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---
>  mm/percpu.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 3a42265a79bf..60439d34040a 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -68,6 +68,7 @@
>
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>
> +#include <linux/alloc_tag.h>
>  #include <linux/bitmap.h>
>  #include <linux/cpumask.h>
>  #include <linux/memblock.h>
> @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *=
chunk)
>  #ifdef NEED_PCPUOBJ_EXT
>  static inline bool need_pcpuobj_ext(void)
>  {
> -       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> +       if (!mem_alloc_profiling_permanently_disabled())

My AI noticed a KCSAN race here which I think is worth mentioning:

This introduces the first runtime caller of
mem_alloc_profiling_permanently_disabled(), which creates a potential
KCSAN data race on mem_profiling_support.

Previously, the only two callers ran under __init:
slab_obj_ext_has_codetag_init() in mm/slub.c directly, and __init
new_kmalloc_cache() in mm/slab_common.c indirectly via
need_kmalloc_no_objext(). Now pcpu_alloc_chunk() calls
need_pcpuobj_ext() -> mem_alloc_profiling_permanently_disabled() at
runtime under pcpu_alloc_mutex.

Concurrently, a module load hitting reserve_module_tags() ->
shutdown_mem_profiling() runs under module_mutex and writes
mem_profiling_support =3D false. Because these two paths hold different
locks and access mem_profiling_support with plain loads/stores, KCSAN
can report a data race.

Could we use READ_ONCE(mem_profiling_support) in
mem_alloc_profiling_permanently_disabled() (and
proc_mem_profiling_handler()) and WRITE_ONCE(mem_profiling_support,
false) in shutdown_mem_profiling()? (Either in a small prep patch or
folded here.)

>                 return true;
>         if (!mem_cgroup_kmem_disabled())
>                 return true;
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
