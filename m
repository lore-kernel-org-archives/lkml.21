Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785559;
	b=uoA0ovdEEOAZYGyMKVoOgYpj/CKAcdOz0BIjXGWhYwxXaCbNxyAcTmDtZydT3CLSE9jM
	 eBZuUqIH7InZSVXbmriZmU7Rc4NkQ6XL9d1G5SqEPEeQdo7RnHgOZJ6USswiBF8V+CWVS
	 Q1IM33SXLNUA89EvAo2cmMKdB5os95bK4ufESrsEV0nG2EmX8qfPdSHraBTZblmA6KsOu
	 fTfsYX4Fx8H8aLBui3sGNq4ItLtOtn+wIMw3FjoTVjjKnJom94+PFECPB+ITJlyLNQ6ow
	 fLBTWr+s1wx2G6uBcY07RXHKcmo/hcVYsHpQsryJBJAXKzJSZ/H/1ns/WxHHFjrnKLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
	b=wA0aS8Xpg7QPrwPMTY/ESBj2Zx5rAxN7y3oyH15v9t909vXWQsWPQVtK+cemJn7cEhBA
	 rC/Qi7AupiSsvqKpxWVdtfdrXIGU20NJnN8I1ach8MWkBwtDEnoA/Tbl0C+okfbAXjJeD
	 ogvzRtmj8Hnrz/4K1QL4S9WZmg1GE7yNkyeo4YIbcvz4Rtxxb/LSCb6HJ500IGK07uAi8
	 Wp1CgDyOEzrc/J4dHB/UxeZEIKUcHbcZGJJb3Dk10nQnS7coGq7xwEeCIsSdWQ6/cNx79
	 SiDZ4eHF+TpKxLX3VNJ6u2GgNPAjhc9vHuUQPy+g7ruxTUXg2kufNCtVTC3xsner/Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mhZ7xgcb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCCF606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFCCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mhZ7xgcb
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-54492d8a988so123961cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:05:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796785558; cv=none;
        d=google.com; s=arc-20260327;
        b=EbAIp8Nztruxje+WFiosJw4UMvnS/YYdHTWD7/AzYaO+6ZZ5r5tHaUmQ2TRRjkMURi
         crUu4LW16TWmLwSBdLzv14i4VnIFsHpcf7jDXe/6wR4Gx460Es2jXybOhBdTh133tWhB
         q6iz5I/omN6F/67puZieUn0kjvY1mgmSFm9o52AffDa7yyonfCwDAlxOPAR2RsaeA6F/
         PwAY/nWECmKcUnUmwWTlzWGMIxi01xKp94+7PFSjXBLfGa1WPa0XaU8kP3LdPut0cP0q
         MjNvETnr0OdO0Rc+2PbJLsOHjR1B3bl+RnJXqxdglHt1wL2zjlLEzgtlUXPrTSvXMK6f
         FpXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        fh=s035u7MjXrSAia6v7pTn+MRKpQa8JWKDpoMxsp4bEHc=;
        b=F5SwMBVeU2ncCB8YQfrLJ08wrLf1EMRJBl03JUy+uprab7+NY6DgyKtcSnAuuAd1rL
         bELHaVzReukEkOXFtXTkX2XW9bLSyK/cR8f5keigJC72gJ1kGtorOw0qVdWnmKTEJydJ
         OT3oSOQ58rgpoUhLL5esoVgE+d4sao3pk8qoquTY0GcY88wCYyWSG/w8EDWqC04EwmdZ
         2t7NGt8vwwc2f29Hk2WF86uJ51965WyDjN1pJjCj+7BUwImd9ScS5RCGcXpCUD8LSZcC
         9uKuP5UH9NdX0MHTg6wrA6p9/Pk9LFSilB39SoOSNMG3AUlkJqMEVQ48o9YZfdWrHscS
         D2gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785558; x=1797390358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        b=mhZ7xgcbK+AoMeAp7gJt8E1wBHTSd1TaEWzI1D7nwQVMB8jtewEn+U2PRCVvc5ofYh
         RHplNZZAN7DX9RoBj5mthtLfbZ1kEfM18MJqAzrbhb5tyfBjuyUGGqMJyvPVONtbJz7g
         FpEpQoTm+yJbLigU/fAb2b/V1OsxcJvsw2iWWMBpVpLKFaH0l0/gdAAx+D9W5W1rsDnR
         mfK9Dw7f0JiORWLScn43kPTZhQok+EaeQCVfjJHj2TzlO72HkjT6vCNs9/C8S2psu14G
         n40ue8xJeedtikKQXPmOuXF2BH+SphRJTq0lzerZBabLRMPsC6EfNGA2xWlY9Aq62F/r
         +D0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785558; x=1797390358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        b=HnPLsujJqQaBZBKlSwZSpzqwhGmBe2Re/8csxJ4fPb8dpOXeLucyxdQKJrfXiOaj+3
         xQzVd+/wRCarLo+ZISthwz+Dc8K/oyamDNdO9nb34cq0KevbAUxF3YdDjt/TtnEyy2D+
         336VsZhTuscLMbf2j9PSKBwxqxzUIUF1w+vQghKt1gG9FSXsnsB41NCiX2W/MzFOGMkq
         UoaGKqzwx4fcOX/ifyqr+VfOkPl8vAIHkBCS4QM2T8+5+nWwRXwTaARPOhdLxZ/KHcZb
         73y5IfHAAVNZUJ8+NgEhv6OHH5xc3g6MxLcSKRz+ZejY1sVTqzG//CDawBTxTyUW0a/l
         61Sw==
X-Forwarded-Encrypted: i=1; AL+hErHDOchQF4IdWwV3dCBNx3MH553RaLvOKP4UXUG1TpVWaD2qVbckLVkG5FvnqNsthXAR2O2N/NTSFDdhhUQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z84XgWdcKBu2IK3n36EKoiR9PKQoRgi8bmP/JVrcE6xvcKg8jdQ
	P6w22uEPyW6uvWvHjtheqnsLZOLDCidDbiIv2qAC9udVmYeyFw/gXe4BfQ51jjSwcEvwy6DzkTb
	piq4Sv7qaAHymkGZUbgkRiL9hr0jLp6D1Fi7ysf6u
X-Gm-Gg: AZFdTZdvSm7LW5HhdTY4cNRnBLCKlFCmNvW+IIr0CmBacQneAhqwSborDVJRPPRUtLh
	nxZ89D+qHgMohDnY0qTKPssx1bXXiVeXiNHGYw+l4X5p/9waLmV8UxVjfbohVeaP9nDrsLEAMI/
	IrFl8I5J3ULGdSVExkh1CLQcvBGS3nQEpEjsuylJirzyhMy+5DpT76+J404ewQUiHmAFYdLNYm5
	Pnf1Lm12mwMrJI1V3u47g13oLIDVNl0xCLT54OhVbI2I91NnSWWyAzMUwXY5nUCWYLhos7IOmv7
	KAz7/vfYm843ykIhJ+KY9i7AypEsG8OsiF+2DNL/SuQNvm5SyYS/RDe+Awrja2kLDzVHzqGimlS
	43ntsyx37Wil3WLlYeiY28+vhjN+BK327+l3a1NlkPEDGmTTHzgY1//NGIQ+0gWB9+bSKhOjO7L
	LpIWcbiHUurZA88404CcGpfgZqk6HevGAxXES14A==
X-Received: by 2002:a05:622a:1e99:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e806e7f5bmr2403501cf.19.1796785557364; Tue, 08 Dec 2026
 19:05:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com> <20261209020219.509452-4-surenb@google.com>
 <sashiko-outbox-257902@kernel.org>
In-Reply-To: <sashiko-outbox-257902@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 8 Dec 2026 19:05:46 -0800
X-Gm-Features: Aa3M54pkCzcTpz1M5niUp2HMaCV25dj4jAB_HYdnaAbJcaDzNO-EYIio5Wu4tv4
Message-ID: <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: sashiko-reviews@lists.linux.dev
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	liam@infradead.org, vbabka@kernel.org, hannes@cmpxchg.org, 
	brendan.jackman@linux.dev, ziy@nvidia.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, pasha.tatashin@soleen.com, 
	pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
>   module strings
> --
>
> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
> Author: Suren Baghdasaryan <surenb@google.com>
>
> mm/show_mem: avoid unsafe locking when reporting allocation profiling
>
> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with an
> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in contexts
> where unlocking the rwsem is unsafe.
>
> > diff --git a/mm/show_mem.c b/mm/show_mem.c
> > index b938cbcd774a1..503c94faa0c00 100644
> > --- a/mm/show_mem.c
> > +++ b/mm/show_mem.c
> > @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemas=
k_t *nodemask,
> >       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_p=
ages));
> >  #endif
> >  #ifdef CONFIG_MEM_ALLOC_PROFILING
> > -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> > +     /*
> > +      * Prevents concurrent reports from interleaving. Use an atomic i=
nstead
> > +      * of a lock to keep it valid in any context, including hardirq, =
NMI,
> > +      * and on PREEMPT_RT.
> > +      */
> > +     static atomic_t mem_alloc_profiling_busy;
> >
> > -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> > +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
> >               struct codetag_bytes tags[10];
> >               size_t i, nr;
> >
> > @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask=
_t *nodemask,
> >                                                 ct->lineno, ct->functio=
n);
> >                       }
> >               }
> > -             spin_unlock(&mem_alloc_profiling_spinlock);
> > +             atomic_set_release(&mem_alloc_profiling_busy, 0);
> >       }
> >  #endif
> >  }
>
> [Severity: Medium]
> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
> use-after-free of module codetag strings (ct->modname, ct->filename,
> ct->function)?
>
> Previously, spin_trylock() held an RCU read-side critical section across
> alloc_tag_top_users() and the pr_notice() loop (disabling preemption on
> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_module()=
's
> synchronize_rcu() until printing finished.
>
> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
> dump_header() has no RCU read-side protection once alloc_tag_top_users()
> drops alloc_tag_cttype->mod_lock:
>
> CPU0 (OOM dump_header)            CPU1 (delete_module)
> __show_mem()
>   atomic_cmpxchg(..., 0, 1)
>   alloc_tag_top_users()
>     codetag_trylock_module_list()
>     ... collect module ct ...
>     codetag_unlock_module_list()
>                                   free_module(mod)
>                                     codetag_unload_module(mod)
>                                     synchronize_rcu()
>                                     free_mod_mem(mod)
>   pr_notice(..., ct->filename,
>             ct->modname,
>             ct->function)         <-- use-after-free
>
> Because those pointers reference string literals in the module's
> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
> leaked allocations, causing a kernel paging fault when pr_notice() reads
> them.

Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
synchronization role here... Let me think how to fix this in a better
way, so that synchronization is obvious and not hidden.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219.50=
9452-1-surenb@google.com?part=3D3
