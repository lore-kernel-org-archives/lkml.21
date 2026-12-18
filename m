Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612487;
	b=XF1QS9uTZfg+JC1zFwp/zwgbYlEiJcnTCd79RIrxeduTdXrgE8pQcRPeZJMddpTMUGUV
	 C1PHt+TM6TOOq1ytHWBUcU1a0k1OlKbUOEH/67gJ8fCXX4EXIWBXVk8RKBYxG+GB6Tq48
	 5SmlgsChSCRrhj1yiybELnf+uIh8UFJ/Sn8M6ufD2eICCYtDzp0WZ/UupqVMJZWP/p6uA
	 ei5xq8KBGrWK6MeQo0l3fP5i9GApIfQaBslyMSipEC+VBoszFGWGelCVDtC6cxbuz4wEb
	 dXGJEkZpuyiLZ57gJI+Xv13okYVlSq/c1nycKsUt+f/8DdR3RHBcES6dka5DP/CmKjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1ZdDg28vPIEqmIkXjNjNRLJtAIEGXH4qv9ekXQjsRR0=;
	b=tzpPKhSbZu6c2TXmGI8hD/XfrWEq/knupe+R31jG0Tt2h/05weeakiUflNRDjYbTI3UB
	 GPO1YvZukmjYH7ARgKXDLdCVKRNzP65S1W9/UNx8//RHOjt0iz6UNfGHDgogECt6ZGy9j
	 e8ztXqp1K8QxXp1O4TZcmWohF6TkXCqYdC8hD2/bFQFlTMhL47r4GuzOQnmkcWmdF5UIF
	 CphcoOMkyxPmRUFnmTZykfKW34QuTnBZIEwHKDI2sBghm3CjB2uaafvHqag7m0hvXUOf9
	 0Nuq5Rr9CUrtjvbh6/CoG+8AAWPqcCIZF+h/1xpc8ysAWS6X+UfpEG3QgQUlYBjPC8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUwtv4SU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA5A606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA5A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUwtv4SU
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-560369c1dbbso28721cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:48:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612485; cv=none;
        d=google.com; s=arc-20260327;
        b=kX8Y5tObfT4zLhri3uXvsBfBhZEwfJRB48iyXm3pggQ0Q7l6922V0/qAMmJzJtDZ2V
         BUeXsyqJplxJqKvPf8nXopHUab8EN9BuJkORjpHESBVJYaQBJYq+Mp8D/tMOehmJHEuH
         VXBd7tyloGAyBHYAd6YFVQ2/zCkCXNSZ+ECdMGazGMjZVVGU3Yl7LI3b1r3NLhNNmK/w
         /dpS+x9NiGo+TaM5yAf9SUZQ6roUmcEG+c6WtfLgyarNJhyorBWToIfw70z9dPCc6qEr
         bnH/7ZSTahqzw88csF1hklUikZjIjpF9ppgKtHfshA0Qc1LVdfVbrwhLDYnzuLzrmIVn
         x3Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1ZdDg28vPIEqmIkXjNjNRLJtAIEGXH4qv9ekXQjsRR0=;
        fh=XB7bNCb0oNEtdq1nw1NZxIkX/ErdR7jJVaPOa2wqxHw=;
        b=atNhyjBS/vskPkQ1gstAYBTyPPeTbk0SkWgCKviKC28u5JE1E1Xf28uUAbfu8HdOSk
         pTrMbyit/qSGBiZlGn6mNE3IhNG6U72xLZdviPIN3XECy8czK8lKY9uMFaz5dg43RCjb
         lKmjZ0XEB3tNmdAMxmIYSYYrjRfoyNb2M32o9Yc6DsJ30+KdQLUGBIPyUujWm5pzeHu7
         UiIKEhg291RiZAl0Q10qvULsdCt1eSR5A3gbZzhZMIvx6pMzrTxjgfRd8/GB+hdUph9c
         3284f/7BOvCI8e82UiQn1c326l9b1fLi9KXqcg9V2TkLPiRjFWyGQnBbgqoYo9zFyOP1
         MlJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797612485; x=1798217285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ZdDg28vPIEqmIkXjNjNRLJtAIEGXH4qv9ekXQjsRR0=;
        b=kUwtv4SUMM5tO6Tlm8ogqwA2N3Fy8UwYL2xzgDg8uYXj9XYfUtfOTzNVkpa/MWco3H
         SXm+8G+fT/hGbaiLp5hSEM0MIygDEU9eU2ecpTxw3YOy9hWRZyw7GB8b7IBi/Yc3Y2xt
         YGRHTeI353hCFsWgofNOcm9Dvth47G+cxqsMUxHvCpikogypr66oXgOkZNRK3ZxPjLpw
         Wdh7lkGhzz5tG+FPwkLrT0htARF0ILtr1NV6gB35fliMRu2nB7Oh+2DvsVtMtsNPPVqx
         icTN+myqkL71/5xwogOKoL/QKjTfhhHYxoqkVAMhv3DCPAIje2B+4o0B23A2bnboezHC
         WJuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612485; x=1798217285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ZdDg28vPIEqmIkXjNjNRLJtAIEGXH4qv9ekXQjsRR0=;
        b=z/YvWYJJMdSOpFMYeFgVAxZiyHFwHzwGDsjFEKCP1WFZ6BfjbIfM9HJyOIjb8BKDLB
         69zOASxpMZYdW5xk2Vu5FF0/Dajstt/OiIebdoKeypix9fDGkx9wlyNwasZMkSz3zkPk
         k4DPC2aRsJ6bVhtuzVgq+PbWuKs2C1HFUq8qan4ZCLLvE+04IapuCGeq2B5xP0jfPji7
         rEi+dl8bGL3JzQKk86etNZAyCi1ug15oJtI/abjkw8eKN2mO5htXXCEX/D6xMJgHbdj0
         UdrAfaTg5mp7ONFRiRTfGR2cUMvLYhkEhf0hQmS9NPwhFbpR6M+p49pWi81+Z2oscQt6
         56iA==
X-Forwarded-Encrypted: i=1; AL+hErGEzOHdOLl/vIcOT4Z1CF8KWAmCttWOuJd9nXrZqkLy3v2vbUnyoyOH4QpZWQg8WDIxdl3sMeAdXFBw1SU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8E5xvUn98J3zsXL58CBbmy3sGY1qfVXhMz/VEubeblaomxN1t
	oRFSB+0LWpigCVqMOhWIR/JrvdJNTkFMqe6mZYIrDpBcKSPuCQprtttcr8XK0z1N54eKHPqGfoy
	tGLATyWZV0EnLSu2lQydi3XZ/AGpxYwsK+vVbLc8zEcohBCuAERdgVoTkmtk=
X-Gm-Gg: AZFdTZelCM4adsHWlTs5TT2KzVDdkrCbYveUO9gGcoWvIPxIN8EHmAfjzfMY/8Nfv0r
	zGBPwhtprTm+ghnkVaaYGtqnNt9qSoZrdGcdpcFA1X5hLifTogbI8G76T2+kc6ZE14Cq/UPqE+t
	BRPJpHmvwosQLuF90edMKIIlS5aJf87we9uUxFP5CzPdk8V9QIARMCg+x9zQlAMhsrlYkkJHnWP
	FVE59FaE28e+lWRrHVFjVNA5lVlgJKYqyqfu2PPtP0y2hI6IwctHsUtthpObt7X9/RdV65pYW4M
	NRU6S0BmhnoN+AS3KTBtNeDwf+qacGPuK0AEsHzk0CRcWRJ2FfiaolKFGwoW9EbkEVMpVbHyksn
	vh/gyx2ZOhW3Z8NAtKSjvgfZarnK0vkVAkcm+PBjv8bPfwMF9PBEVpdtKaHqW2LcTWP2eVuLC8a
	Nwy9V16zP9/vo9uJwtwrqI2hJWPM2I27mOtInP5w==
X-Received: by 2002:a05:622a:4290:b0:560:52fe:19fb with SMTP id
 d75a77b69052e-560672094a3mr415191cf.11.1797612484860; Fri, 18 Dec 2026
 08:48:04 -0800 (PST)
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
 <CAL41Mv52xadbbau_h14Bf0Ffkm63ahqCGLiRUVM8aawiVAP38A@mail.gmail.com>
In-Reply-To: <CAL41Mv52xadbbau_h14Bf0Ffkm63ahqCGLiRUVM8aawiVAP38A@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:47:52 -0800
X-Gm-Features: Aa3M54rmMyexoBR61VY8UjKJ19ra9cLnFa2GDkI___WMA1IibKaSP9UIX3Wq9og
Message-ID: <CAJuCfpE3Bn9bVfmONS7PHLuHup6Q89kPG+zGpFmUsfQtidqbpg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up
 obj_exts ifdefs
To: Abhishek Bapat <abhishekbapat@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	dennis@kernel.org, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:55=E2=80=AFPM Abhishek Bapat <abhishekbapat@googl=
e.com> wrote:
>
> On Thu, Dec 17, 2026 at 8:49=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> >
> > need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
> > there from mm/percpu-internal.h.
> >
> > While at it, wrap obj_exts initialization, allocation and freeing into
> > helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
> > pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().
> >
> > No functional change intended.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> Reviewed-by: Abhishek Bapat <abhishekbapat@google.com>
>
> Thank you for putting this together!

Thanks!

>
> > ---
> >  mm/percpu-internal.h |  9 ------
> >  mm/percpu.c          | 68 +++++++++++++++++++++++++++++++++-----------
> >  2 files changed, 51 insertions(+), 26 deletions(-)
> >
> > diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> > index 8cbe039bf847..c9cb948f13f5 100644
> > --- a/mm/percpu-internal.h
> > +++ b/mm/percpu-internal.h
> > @@ -87,15 +87,6 @@ struct pcpu_chunk {
> >         unsigned long           populated[];    /* populated bitmap */
> >  };
> >
> > -static inline bool need_pcpuobj_ext(void)
> > -{
> > -       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> > -               return true;
> > -       if (!mem_cgroup_kmem_disabled())
> > -               return true;
> > -       return false;
> > -}
> > -
> >  extern spinlock_t pcpu_lock;
> >
> >  extern struct list_head *pcpu_chunk_lists;
> > diff --git a/mm/percpu.c b/mm/percpu.c
> > index 9cae47e985b6..3a42265a79bf 100644
> > --- a/mm/percpu.c
> > +++ b/mm/percpu.c
> > @@ -1301,6 +1301,53 @@ static void pcpu_init_md_blocks(struct pcpu_chun=
k *chunk)
> >                 pcpu_init_md_block(md_block, PCPU_BITMAP_BLOCK_BITS);
> >  }
> >
> > +#ifdef NEED_PCPUOBJ_EXT
> > +static inline bool need_pcpuobj_ext(void)
> > +{
> > +       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> > +               return true;
> > +       if (!mem_cgroup_kmem_disabled())
> > +               return true;
> > +       return false;
> > +}
> > +
> > +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
> > +{
> > +       chunk->obj_exts =3D NULL;
> > +}
> > +
> > +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t g=
fp)
> > +{
> > +       chunk->obj_exts =3D
> > +               pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> > +                               sizeof(struct pcpuobj_ext), gfp);
> > +
> > +       return chunk->obj_exts;
> > +}
> > +
> > +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> > +{
> > +       pcpu_mem_free(chunk->obj_exts);
> > +}
> > +
> > +#else /* NEED_PCPUOBJ_EXT */
> > +
> > +static inline bool need_pcpuobj_ext(void)
> > +{
> > +       return false;
> > +}
> > +
> > +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> > +
> > +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t g=
fp)
> > +{
> > +       return false;
> > +}
> > +
> > +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> > +
> > +#endif /* NEED_PCPUOBJ_EXT */
> > +
> >  /**
> >   * pcpu_alloc_first_chunk - creates chunks that serve the first chunk
> >   * @tmp_addr: the start of the region served
> > @@ -1351,10 +1398,8 @@ static struct pcpu_chunk * __init pcpu_alloc_fir=
st_chunk(unsigned long tmp_addr,
> >
> >         alloc_size =3D pcpu_chunk_nr_blocks(chunk) * sizeof(chunk->md_b=
locks[0]);
> >         chunk->md_blocks =3D memblock_alloc_or_panic(alloc_size, SMP_CA=
CHE_BYTES);
> > -#ifdef NEED_PCPUOBJ_EXT
> >         /* first chunk is free to use */
> > -       chunk->obj_exts =3D NULL;
> > -#endif
> > +       init_pcpuobj_ext(chunk);
> >         pcpu_init_md_blocks(chunk);
> >
> >         /* manage populated page bitmap */
> > @@ -1422,15 +1467,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t=
 gfp)
> >         if (!chunk->md_blocks)
> >                 goto md_blocks_fail;
> >
> > -#ifdef NEED_PCPUOBJ_EXT
> > -       if (need_pcpuobj_ext()) {
> > -               chunk->obj_exts =3D
> > -                       pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> > -                                       sizeof(struct pcpuobj_ext), gfp=
);
> > -               if (!chunk->obj_exts)
> > -                       goto objcg_fail;
> > -       }
> > -#endif
> > +       if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> > +               goto objcg_fail;
>
> Optional nit: fold need_pcpuobj_ext() into alloc_pcpuobj_ext(),
> returning true when obj_exts is not needed. That drops the
> !NEED_PCPUOBJ_EXT stub for need_pcpuobj_ext(). It also avoids a no-op
> stub that returns false and simplifies this check to just
> !alloc_pcpuobj_ext(chunk, gfp).

Hmm. Yeah but returning a successful allocation when it was skipped
(not needed) is logically a bit weird. Also I like the way
need_pcpuobj_ext() combines all the conditions that require
pcpobj_ext, so let's keep it in one place.

>
> >
> >         pcpu_init_md_blocks(chunk);
> >
> > @@ -1439,10 +1477,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t=
 gfp)
> >
> >         return chunk;
> >
> > -#ifdef NEED_PCPUOBJ_EXT
> >  objcg_fail:
> >         pcpu_mem_free(chunk->md_blocks);
> > -#endif
> >  md_blocks_fail:
> >         pcpu_mem_free(chunk->bound_map);
> >  bound_map_fail:
> > @@ -1457,9 +1493,7 @@ static void pcpu_free_chunk(struct pcpu_chunk *ch=
unk)
> >  {
> >         if (!chunk)
> >                 return;
> > -#ifdef NEED_PCPUOBJ_EXT
> > -       pcpu_mem_free(chunk->obj_exts);
> > -#endif
> > +       free_pcpuobj_ext(chunk);
> >         pcpu_mem_free(chunk->md_blocks);
> >         pcpu_mem_free(chunk->bound_map);
> >         pcpu_mem_free(chunk->alloc_map);
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
