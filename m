Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797569732;
	b=1y/im0M3f31N84LhPMF83dSwztYPdWlEbuv1T2j0KZE8gPAwtADS6k8bwL4jpxf/2RCO
	 IdeiDgFzAshr5WhLuwaaoFe00s4UHbuWlQ5fJSe/310mSdBTL/vffzec/kr2K/CtReCEy
	 OXKw62fZ+yxwexdLiLeduoSKX98AhIqacREvfxCV19YvOw0wHtc4ntUu/jFU1WzRpBH16
	 BWTLTktH+OacwWodUwoY4nmtknToEUh3tEvgalXvZoO7Ltq6QwtesujSGiDC9x98hkaXJ
	 AnWl64HReB5rstCDx4J5jw3ufby77m8biwXvyWpGjmmSpMbgPbyJr2wacC56YKWiJQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SFA6QgBZGMp+zfGvlGNkzwRq6fHwCJtlCiieCCdJrcQ=;
	b=hfkWFBroao+Xqru4ZbQGpyHvItFBuCf0ifCIT/DlEzrnL7+C15XzClNKoeIZqRp+TaH0
	 9RR0tWrQKmUxtHHLoR2O9jgTMpWuxSOLh2IzQPJGjbbbEfNYF+RyFCgEMMzxQrNeJP5A/
	 3lW+SWTaARmtMzzVXO3tD64+guXhUThSkA/5I2UIvoeokMmdlgdkC/zBeOTKGXnue8MV4
	 Wi6GPtEMkssbVTEhaknhnTxSdFrANO6WqpCEkwQVs/DlsJYBMGMZOf6+KaQXOS3cQLHrZ
	 ltwSTvL2uMeRuOi4Lkzgwri3FgDwlLTRLp7l13EJvvemMImnf5qy718TjlT0apHKcKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EBxW7PJ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11496606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11496606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EBxW7PJ0
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-150ef97e790so3754c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:55:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797569731; cv=none;
        d=google.com; s=arc-20260327;
        b=k8Dc74za6uPANSe6wZ/l1zOjbbbZNJlJ5GUbYkGTyfqnKpMbo/9OVG4fdSsJecLoXq
         D41y7QJl6UjbnAMQfqvqEEgFepfD06vIYS6KxXVHp7IN4vGdC+yfkS7qH7kv+sibe+U6
         4l+a+QCq9/puJj1txYGfTG02tRfZSCvsVlUpbMQCZ7sYdiqxvdexu7d/VBezu2Eg76+/
         Hr2FKfrvOzTzSPaHnlscD9uw5FXDzDD/VpwQ6v9rszJGt9oQ/DNosbtMzoErXUqepiFe
         8wdUfXR5gOPwkV+ZpmR6YcmZDIktkb9VBj2XZOC8Ynd9irw/i3P1261zKrKypRIBXRMF
         1fWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SFA6QgBZGMp+zfGvlGNkzwRq6fHwCJtlCiieCCdJrcQ=;
        fh=Hgfr7N9KnlUzOzWSTez8HCc8zpa7bBqRcVNoQy+dAEw=;
        b=pDFI0dNrRT2oyPQ+t/L2D8eRZzHtqOqmmTQh4x/rLzDGBXDujtIXHWzpLfE1QYSSpD
         mGXmoaxKjeSo9KLl/l5d8rvnBtTWGKICB7+IdxFSNJug0LTK9pyyRBgSKyYOa9ozOmG9
         7CarV/milf6Y7xnhdB4Z9abNa80bf4D3mwwTwTGQSwClg4yM/Sn2kHCSV1Tiw6W2vPhN
         cKTa9otNiWWdxXce9lN+DySuvBOSEW6jpV+v9Q/iHisrhcTCg9upPiMENEAkGzN4IjxL
         uaOtQFA2A2N9ZEC5vw6Dj4FwbrsaRJbVSOU+W7dbrMQay3Hu/Y9hWmwV66Gxn546yTAE
         7tNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797569731; x=1798174531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFA6QgBZGMp+zfGvlGNkzwRq6fHwCJtlCiieCCdJrcQ=;
        b=EBxW7PJ0E+JgAQREgFp+ko3M+CAWVxu3Qnn+mnv0kZTuvHy5BuO1B4Vb/GuIIw31xJ
         PQgUYcSOy0hlMtlGa1NmkCWkfpPJVdfSNqms228UKZJfIMfZc3mi5lDKY6bw1io5Ag2l
         7UN3yTjVQfSI5ww2rql0dE1sDrKpcPXwKb3kLWU1DFe7fB1OQBh2aW7NmDBdjYm6Esfg
         Le7v2a8Z1Qqsva8EKJ33kF2rptoiD6FIxzEA9vZxkmJBbVOa5wmRwfSXcOEuILZSfkwQ
         7C1eXKWT17y56hYv6uHguzaCPEFIJ58sicq8nNZ0ncE4lqGGeBOAaT1eDscfzXWartfn
         xXeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569731; x=1798174531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFA6QgBZGMp+zfGvlGNkzwRq6fHwCJtlCiieCCdJrcQ=;
        b=TaZScIj+My7O+VXQDnpWXoCn39DbwNQSQxTX+kSTDm6JceNn5WlE/bICqJ6aXQmzK4
         uZpqJV/REiv1Ma5svO318Dx8N7pmTGjRWaPlkFtI+/Gy9VubFohmTs7RLNcPSl+m4Ji8
         KQeRNk0KZe6OD7lHW5wu56PQpvip63CX8YI+ZBns85Lyoe/YcyuYncK+H0boOmjs9kit
         c5jFuN5p5G2FyiPtKL0Oqy0wPus0lKJJZO/N87L+1TE9XbcLRVDAxh5WZIngcGYhvudc
         3wSJHqk2V8JIvn7+EWtKWOjuLxC5RP9G60dMCvDkqiKlWak9mUfF6iTFflYZYp1UFMtg
         8v1g==
X-Forwarded-Encrypted: i=1; AL+hErG2fuqN5FzRz1WRPQF/N5sh/90+DVleVk88iqHl7pZq2eq+bqRWKWZKxRH5S6rrY5gdCbrSrR5s+fQfvac=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFySTh1MN8eT3XcFpOBDl6B4iPxJaAuCRuTt2VS+eZ1E+u+yH6
	uJrDuX348pr1vwKgwbFei3hVq75mjjw90h/9k6m2EjBsIdl15pwdddN0sqRCa+Wg1iVA47mybG0
	/hsPyOsOEXogzkJbZrDOxr6Ex6mLptrhAk/aftLn2
X-Gm-Gg: AZFdTZfdk0HK/XZuAtmyteo5P36uNSvhRAylMlnypreiLkC3Boo47NXy3szC54IRpZ6
	G0aZkWVQ2WJLi7Sbm4It29T540iz5E00Vsmm//dFShF+tNMoCwU90+CiJmN3e5C1IIFF6m5HX3g
	tI8iN7TfISQIQt9Aw9Qf0cnCP1je6yY76t7Hh+53yrl00zoHZP+DGTPtaSikIKVN64ssKexQiAD
	ODGD8SfmHa+xayr4HUJD0NQTalo1UvZrpGmKOFox6ug816Kd+ogtUXEiA3i/s1+sQnL+HBinKq+
	Jc/jH+tjNHfCl/iUQITOyl6pbIorIZBFpd60FiCKlIsxpGyaSnfTr7PuGdtBQto9WpBWdEku4AL
	07zTl+Wf4rf6WKhRN63obR45jVkzPBylrujQRZ5Xy5VXLopUsVpRREDlZjg==
X-Received: by 2002:a05:7022:781:b0:1b5:d73f:9031 with SMTP id
 a92af1059eb24-1be20bc0197mr385973c88.9.1797569730068; Thu, 17 Dec 2026
 20:55:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com> <20261217164853.3671152-2-surenb@google.com>
In-Reply-To: <20261217164853.3671152-2-surenb@google.com>
From: Abhishek Bapat <abhishekbapat@google.com>
Date: Thu, 17 Dec 2026 20:55:17 -0800
X-Gm-Features: Aa3M54oGgkaBehPhQ_Mc3a3V4CdLy0M2tvVmAF0FOoi87dX8tl4XzaY8rnwt5gE
Message-ID: <CAL41Mv52xadbbau_h14Bf0Ffkm63ahqCGLiRUVM8aawiVAP38A@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up
 obj_exts ifdefs
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	dennis@kernel.org, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:49=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
> there from mm/percpu-internal.h.
>
> While at it, wrap obj_exts initialization, allocation and freeing into
> helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
> pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().
>
> No functional change intended.
>
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: Abhishek Bapat <abhishekbapat@google.com>

Thank you for putting this together!

> ---
>  mm/percpu-internal.h |  9 ------
>  mm/percpu.c          | 68 +++++++++++++++++++++++++++++++++-----------
>  2 files changed, 51 insertions(+), 26 deletions(-)
>
> diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> index 8cbe039bf847..c9cb948f13f5 100644
> --- a/mm/percpu-internal.h
> +++ b/mm/percpu-internal.h
> @@ -87,15 +87,6 @@ struct pcpu_chunk {
>         unsigned long           populated[];    /* populated bitmap */
>  };
>
> -static inline bool need_pcpuobj_ext(void)
> -{
> -       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> -               return true;
> -       if (!mem_cgroup_kmem_disabled())
> -               return true;
> -       return false;
> -}
> -
>  extern spinlock_t pcpu_lock;
>
>  extern struct list_head *pcpu_chunk_lists;
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 9cae47e985b6..3a42265a79bf 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -1301,6 +1301,53 @@ static void pcpu_init_md_blocks(struct pcpu_chunk =
*chunk)
>                 pcpu_init_md_block(md_block, PCPU_BITMAP_BLOCK_BITS);
>  }
>
> +#ifdef NEED_PCPUOBJ_EXT
> +static inline bool need_pcpuobj_ext(void)
> +{
> +       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> +               return true;
> +       if (!mem_cgroup_kmem_disabled())
> +               return true;
> +       return false;
> +}
> +
> +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
> +{
> +       chunk->obj_exts =3D NULL;
> +}
> +
> +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp=
)
> +{
> +       chunk->obj_exts =3D
> +               pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> +                               sizeof(struct pcpuobj_ext), gfp);
> +
> +       return chunk->obj_exts;
> +}
> +
> +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> +{
> +       pcpu_mem_free(chunk->obj_exts);
> +}
> +
> +#else /* NEED_PCPUOBJ_EXT */
> +
> +static inline bool need_pcpuobj_ext(void)
> +{
> +       return false;
> +}
> +
> +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> +
> +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp=
)
> +{
> +       return false;
> +}
> +
> +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> +
> +#endif /* NEED_PCPUOBJ_EXT */
> +
>  /**
>   * pcpu_alloc_first_chunk - creates chunks that serve the first chunk
>   * @tmp_addr: the start of the region served
> @@ -1351,10 +1398,8 @@ static struct pcpu_chunk * __init pcpu_alloc_first=
_chunk(unsigned long tmp_addr,
>
>         alloc_size =3D pcpu_chunk_nr_blocks(chunk) * sizeof(chunk->md_blo=
cks[0]);
>         chunk->md_blocks =3D memblock_alloc_or_panic(alloc_size, SMP_CACH=
E_BYTES);
> -#ifdef NEED_PCPUOBJ_EXT
>         /* first chunk is free to use */
> -       chunk->obj_exts =3D NULL;
> -#endif
> +       init_pcpuobj_ext(chunk);
>         pcpu_init_md_blocks(chunk);
>
>         /* manage populated page bitmap */
> @@ -1422,15 +1467,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t g=
fp)
>         if (!chunk->md_blocks)
>                 goto md_blocks_fail;
>
> -#ifdef NEED_PCPUOBJ_EXT
> -       if (need_pcpuobj_ext()) {
> -               chunk->obj_exts =3D
> -                       pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> -                                       sizeof(struct pcpuobj_ext), gfp);
> -               if (!chunk->obj_exts)
> -                       goto objcg_fail;
> -       }
> -#endif
> +       if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> +               goto objcg_fail;

Optional nit: fold need_pcpuobj_ext() into alloc_pcpuobj_ext(),
returning true when obj_exts is not needed. That drops the
!NEED_PCPUOBJ_EXT stub for need_pcpuobj_ext(). It also avoids a no-op
stub that returns false and simplifies this check to just
!alloc_pcpuobj_ext(chunk, gfp).

>
>         pcpu_init_md_blocks(chunk);
>
> @@ -1439,10 +1477,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t g=
fp)
>
>         return chunk;
>
> -#ifdef NEED_PCPUOBJ_EXT
>  objcg_fail:
>         pcpu_mem_free(chunk->md_blocks);
> -#endif
>  md_blocks_fail:
>         pcpu_mem_free(chunk->bound_map);
>  bound_map_fail:
> @@ -1457,9 +1493,7 @@ static void pcpu_free_chunk(struct pcpu_chunk *chun=
k)
>  {
>         if (!chunk)
>                 return;
> -#ifdef NEED_PCPUOBJ_EXT
> -       pcpu_mem_free(chunk->obj_exts);
> -#endif
> +       free_pcpuobj_ext(chunk);
>         pcpu_mem_free(chunk->md_blocks);
>         pcpu_mem_free(chunk->bound_map);
>         pcpu_mem_free(chunk->alloc_map);
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
