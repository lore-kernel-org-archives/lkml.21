Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612753;
	b=VgEATsB6s1Jc2JFoQD6d6JLolscbxJVE0TCUnaasuuzYNiNXCx+wCTWcNOP0t1XDa8vd
	 4h8mc8hrz4Ci98UqxFboF+MlDYULfk8iCn0Vy7axU/RiGt0zx0oOG6PDbtIC1xam0HjDI
	 uBb47BS9DbxTHVw6W+aBvs0I7g8+2faI0wgFPQNTD4GmXkaW76v7GFgm84pXbfpXtg0fs
	 YIvjgOj9iVpdFMJcKHZGhFNY/48WLnXyMrUE7ulRdHdVUZhUa9iiD3aeLbXulTWz638tA
	 4Qq8bQaTABMNaqp7dfndSq9cs2ElvrT3bQcCciCkj7hkO0H5RTv9hLflUN1TosOq9OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fpX07jTNS4hS3rd5eAIUEXB30mqKyyf6G1vgNWxolQ8=;
	b=aKtPUvvyV5CO9WyPuFVUBaXDFA5gMt5/DXSSz8vSWBb5XKwMAXsjhNnQEW9C0Xw9JLUI
	 OlOPeMSahw/iL2WXTDZBlrPoZUDvE3z0Wg69u+VQJzxXRFx+JY2fHSfqWVgzp8hH4g0Vv
	 Vexepq3UKyLyR/CVN/shLNMYHC6Sjjz2ZMJr08OR0qX+AsoqtqFyy0MwXRqE1/aNYOU50
	 UKei3ieHwsEVOp9CT5eLKfbwu7a2jWFCZ2DC10ri/QrOp/FNQssm5XttQO/I05YLK4157
	 BL3eekLbI+YxTXcABcYlCXRGSuJduPSJELPg3XpQpyvUdXXRhwlMArjFFRfBaO8AtTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xsslowd0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CA0606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CA0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xsslowd0
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5605ae666fcso27281cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:52:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612752; cv=none;
        d=google.com; s=arc-20260327;
        b=JS4I3C+lv/4l8vxfOOaN3plXGUkFlZGUmNyDaG+tcd0Fv0syt4VNJ7G/Gkw8IQhzyJ
         XgZdP1jZh/naKp/8MQKuMO4Dltl/GFA3fhKsBClqMIUUtzYxKsYjNivQ8lnM71RK5rwa
         EHCiTXLgF6yvDHW6lfHD0tpDq7fqh8UPuuBFs/Q/7TYGaQcXeLvYqQGWx/23GwF9No1e
         95MdfLd9tMAVhngxpQJpjIq1AXexsD7qSXEsDZ2lNYodqu3KB8otsUSNRdhBKIMMrE89
         1z/vk8DG4vnPNnHVhZkF+UGHhYf6CwdfuWj1IaULBZCa96IjthZMMYm4NHt0gzKNdXlJ
         Sxtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fpX07jTNS4hS3rd5eAIUEXB30mqKyyf6G1vgNWxolQ8=;
        fh=JpgOpaHwuxU9P9xWIzRELrl8P2PUp22DWKJnWC5ZR6U=;
        b=iJyfnk1l5c3ouMoHuu8MX0FGVdvBRBjVOmNwgDYOISnkZihHztuDIps1M3OJLPE3zT
         etZAzmD6ExKOgdDgVKl6tGjxjJd1MUzMOQTQFtIspEEbd5d97hwxm48FoEC+kCnj6gZF
         +OM3HSxfqnXsla06bFmes24dXeIU8jXOz4/8VUzfLb0XnyVx9AtT7bMTySEpKPCqgPDt
         K+bA6aLsnfcDenCQzHYl3ntrPf/OQmejcuSVfWQ/gvaiATz5tJ1y9VEqrEbvwpoJna9/
         a3uFNXMVS6+iMztgftjKHVBr+FVyxfn3XOPpMoUrWs/VG4FXAHk1MQihKh7KI94c3MT1
         ejBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797612752; x=1798217552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpX07jTNS4hS3rd5eAIUEXB30mqKyyf6G1vgNWxolQ8=;
        b=Xsslowd0wdssj4Iy4aw221PD0rnavcz0VNgiCNKTJsvRL/A6jGdiz0hBAnM3ZUPWRY
         PMY79T4vA8NZUXMwl3lndM8/wOMqjxXBfASeuWnvog28nmLiVpC2KugB/GVMA58ZrolK
         4veoHZVuqK3fPBXQ8FE79giMbsmQ5Yf0MgP/BJ8rwzbnnZA5syFMydJr1jrycmHwNClj
         LUbl+J93uTmQ3m+nct5QVNVBUdZD1+GUvLWhQTQIi/w6EeKVzVbr903jam/xW7Qf/26a
         0j4mRPdAkXOUaXmXp7jDIVgzQzi5hTCIfknBDgQwzi/dgUe0FPwIqxhvtUZvbKQl5Fqv
         gjeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612752; x=1798217552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpX07jTNS4hS3rd5eAIUEXB30mqKyyf6G1vgNWxolQ8=;
        b=k6+FjrOAW7SB4yKxv/0ckXIJdA8mS2VVDbMrh1EINFe0QvB4UJph1Fd1DtCKDvyQc5
         q8pvmm4x9VBfL4nQe3ux/MMi68X8IE0xhlvp/ktmRyGUk77DltySwOobjRyAtqsHoblg
         3btnSxItv6bRb+QTz5Jp09WGlWi8Ogoy4MEQHFLU6TFjDTWpxDpkDsVtZo92hJoDOrgU
         OuwBTZhIweDrQm8siYjXFN5IunAWM0FoMHF43xKPXjr/mir2NGCnnkq9wEFATwSr3AM1
         RP72D5X9Abj2/2WPNv3COxg1jCjYpfNDZcf+Y3SSPHzv+zhETBvVz+BlOR3Z7lPr/Bp6
         yBpg==
X-Forwarded-Encrypted: i=1; AL+hErGZeJMNeHsubaRU+Abj3N4I6CMCm+HTF6K99BgMML02h9tJe/UdbJf8IQkqnx7n8synXhF4RHCWv4C3uUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPDPjjtVn7/YUSm+enBbJBeYedCYUYFpF//+CKSPt4hqKZxLKY
	RM0WDV8jtqrPFpiOBVR0v1uYkjJxxne93kv0SIxZOuEtReUF/3GHekb1cTiDw1DT50RPJeBvbAp
	uM+FHByn2Tmo6VFSaAY/KAQIZBBdeuhSYN3uXuVFj
X-Gm-Gg: AZFdTZdvCZlnDZHvVrQeoeNXdn2b0Z7gX8pO7TWNkFcb8vAXNgeRSO3SDseGS741PFT
	k3iHx/eRFTtI6monNmOTP//+TbsGUD8vvXFiayNsaWeWS1nL/uBZ80pgTLfrq+wYn1xa/IxdK2j
	maw4gKzhfKLUsvq+bXzCbFDga4NlKQ4HbBcUL2fHkGNFwyiMdFRwJeRCjPGseGnNTJaCaWLJxjY
	jJlDHGTxOJLTh5yRuRk5KG8u+e8StHYoq++Y4b4Df7eb+WeRSNHNiHL1pMskgvaggsD3+o2n5xC
	w7jV6/simv2Hcck3rJljwoP2ER/KbwbJalxd+WTsuIrSFQIV+4pgTCn7ijOv9s7VHx4YJhLqVK6
	ez4FnkmRdnx4adbFfVKXKLNkhRBqYH+/JWTXdTKgPSbn5UGfDv45UMNptGgbhGwrDBKceDUBnRG
	NO5umT3Et6TtgWrCxg
X-Received: by 2002:a05:622a:6f18:20b0:532:eff8:3491 with SMTP id
 d75a77b69052e-56067102d95mr579031cf.14.1797612751441; Fri, 18 Dec 2026
 08:52:31 -0800 (PST)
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
 <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
In-Reply-To: <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:52:19 -0800
X-Gm-Features: Aa3M54pC5FDWWAlMtASMvY16th5kCdtK1VLDqPIym62jeLfTwffMv0-SPXtn10E
Message-ID: <CAJuCfpEHxqjXz-8NmBkyZ-ASXvOKKy61NFf=xFDruMhgUtzYzw@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Hao Ge <hao.ge@linux.dev>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com, 
	souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:31=E2=80=AFPM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/12/18 00:48, Suren Baghdasaryan wrote:
> > need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> > enabled, so every percpu chunk gets an obj_exts vector even when memory
> > allocation profiling cannot be used at runtime. This includes:
> > - when it was disabled with sysctl.vm.mem_profiling=3Dnever;
> > - when it is not enabled by default and was not requested on the kernel
> >   command line;
> > - when it was shut down due to an initialization failure.
> >
> > If kmem accounting is disabled as well, this vector is never used and
> > its memory is wasted.
> >
> > Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> > instead of the compile-time check. The early parameter is parsed before
> > the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> > be turned back on after boot, so profiling can never get enabled for a
> > chunk that was allocated without obj_exts. If support is shut down late=
r,
> > chunks allocated afterwards have no obj_exts, which percpu allocation
> > and free hooks already handle by checking chunk->obj_exts.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  mm/percpu.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/mm/percpu.c b/mm/percpu.c
> > index 3a42265a79bf..60439d34040a 100644
> > --- a/mm/percpu.c
> > +++ b/mm/percpu.c
> > @@ -68,6 +68,7 @@
> >
> >  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> >
> > +#include <linux/alloc_tag.h>
> >  #include <linux/bitmap.h>
> >  #include <linux/cpumask.h>
> >  #include <linux/memblock.h>
> > @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk=
 *chunk)
> >  #ifdef NEED_PCPUOBJ_EXT
> >  static inline bool need_pcpuobj_ext(void)
> >  {
> > -     if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> > +     if (!mem_alloc_profiling_permanently_disabled())
> >               return true;
> >       if (!mem_cgroup_kmem_disabled())
> >               return true;
>
> Maybe we can push this a bit further. That way when profiling is shut dow=
n,
> we don't allocate the codetag_ref memory at all.
>
> That said, this is a separate topic.

Hmm. Could you please clarify what exactly you mean (possibly in a
separate thread)? codetag_ref memory can refer to page_ext, slab_ext
or both. Do you want to skip these?

>
> For this patch:
> Reviewed-by: Hao Ge <hao.ge@linux.dev>

Thanks!

>
> Thanks
> Best Regards
> Hao
>
