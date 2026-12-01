Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796106743;
	b=lrgH7vkJdd+HXPzzBibWVHPFWH1uCzUwkMlF59d802Nxy74hY8l3A3ibNgMXYblAHRLT
	 0Vwrr2F1qg1wxdSg6X8oywcr5UpIyZdcUxVQ5GEi2Kcj3mBn+fVRHSYYzxFdx57auNTuk
	 81WnJaPyt+kqxpEUtoHCzwlnHCxYoTa2gyhD+5JZsElDvPOUW9pcjNFj4bifxLf7LypTV
	 XDr7Nw1eLU4P8vdorde9fE5TxpcugGH0Q+0FeImjDqT+1ubnBqxYOIdCKCE+TmwvpDZzG
	 CNYVlBF9LLVZ+rnWQBNJwbyig0E0CJaJXSwx4IfYSwFQgXioQ5hveU98w7vC2+W83AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
	b=TYx87Tvm7XcDeE2G1I9hxddS8WHr5EQFD2v07Wj6k9+yM8FNqRxouCEmRT20dB2eR5h2
	 oyZkrcPobL/g5UYBREiuQ4UnidAPUVTLsqHNB6+VnaQdRbsdwny3VrSJRpCoW17hY7CK+
	 QVecdk21A4u30U5UXJKemgFuRo4psnvT+g+vXyJTnsuPzzpF9SmaJm0lIGRbHGzlhZ8Sp
	 j0hz0usvMisHdC0KFMtYGbllUUYjq4tzy+bmf5DPa3oK2x+uGQKZCphY+RWxhcltq4czb
	 yc0m6R/LpFDXnR5NMx3VA4m2IF6zmygGaJU1BfQ/LQAFbB5oL5mMz1SosZg+vdqIb/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JB9E2u+D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C3A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JB9E2u+D
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso12969248e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:32:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796106742; cv=none;
        d=google.com; s=arc-20260327;
        b=kAA3dxvB/N658MIpaZcht88HDKzYybuUknIMiYdCy/82ScTGBV/xIiTY+Jv7DxbD8E
         v9Dff5bH3zjoEkdhXsWN+jIjV7ClNlhq27x+3j/GkFnkfKeZAMytLAcOOARQWadbqgeE
         2QFkOr5jdRur1NS6Pdjl+xO6yACGMSJPrMaFFbgj5N4e7Vbz/exu7JBb/87BoQMMxk2G
         +mQT9/BlEQ1Ka9w9pmza8TWM9P8bcd6f3Ncwujtq1Nv+w0KA1+0qUwMrGp377LkDG0pD
         3QmgrpPIW8bdqRZ++QyLfHytc6o0ALLM0FcHJ0ginQwt+wYRA3of1oHiSnYA5o/ZdZFk
         8vjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
        fh=/CTmPCob0HVSWVt1hE+BEQc9+2yrkcqJw8m6HM9lTvE=;
        b=jNKW5jtWIXxLLBhrCbKJmk+MTLAY47LgRXBg+KDcsWnHlV4g9T6VJdJRRZCnoaQQQC
         kkuKE3WuEhMAP3c5CHKfJkfYZkgWOr+5b61UxSH26it5LgflEj21eLFwHYT4xWZE/C3O
         OEqiEa6EpD/WxlIvB9Rjik6w+q/lM6WfexkIwpHZd42KWFH19icvx5DA0jT2v3CML/Og
         EPAUQ4hj9RtZyoH3rZunXzfc3Cwj2+OCklCMasf4xzf7UNah+YZ2CsM5LW9+xyKKFUBC
         tqwy3frJBudFl4GRs9Jlm+Hf3cHG8SFx3fOi66DovEGguB9XSNFMLrd6uRDqELiTq6kN
         gEDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106742; x=1796711542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
        b=JB9E2u+DP/lCW47z/ks0oN6NtP0pzoyBIKm1RRUoVImoTSDc3ow9ASOLo7RpDulWYj
         ZPzx5wZfbs+c00D7X4LKBi0TbxjChiHeCCsSy5JqX/XRHiG4d0cpxUmo3x1Glfe7E6nh
         SedGNZT51i3fCscqq1WXpzZRaP+nYF4e+/WL6oT3bO4+ZyhZQ0TMXI8e/hS0sp6FK8yR
         oZDyTUczBpabaeILLFqKXDaVsVBDHvPTT9bZ9Cr173uVb1+5DPqCPXRAGEBhgI33OHMP
         Y4OxmcXN1PlU33B3T29OdI7yUbkhRYccVDL2/esWu+c5STROyw508lxHPOo9zese5EJO
         0K9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106742; x=1796711542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWkaMgVXJyzpKRlBbqsULd5IMPUgntNPDDsKSbjIGWY=;
        b=zePCDgZLADqpPNt5/KCxrYVKGqvZUN433DE7K8YUPH/tgKslBmcBveudmLDgNY8Xpz
         T4x65VKW2KkN8TvqU2b3IXhU3wT/FDX9wyAKwft1y9kXhC/cB/KrH/81ZYNLFjRguKAE
         vpYBRUeP0IOTOHaGUmfkSjtGab+tCeUF8aFnWSltZDdqHv1pXeyPX2xNktyg/z8cDhxa
         Hro+aMOJdtKm8OQm1oCiRqBWI4z8CREgw3twatGVl3+bmy27mF+TRXsmfhYH3qW/pBpo
         my/Q0t96cRuiOeFLvrkLZFfEomSJcfre2epRyjkpI8cCKUxPmpnBNO0JvesTudsSinyg
         1kwQ==
X-Forwarded-Encrypted: i=1; AL+hErE89d009ORfMgoDgAXLYHrO52EZcqu5vuy6LoGU5biaBqz6DLnNG0RW5T0k5PRaXuzxO0cZFTO4XZ/H5i0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YADEJTGA06j0fR5YiZYkzBcslVB077YFebWq5C+0qWeUqiv7M
	MgVrEGSZ3dMUQtabChU/2DHNYCUTay3kvKHaDXWzliwOlmwRM3saobXqMWbOnYm2EDhN4CmH2xU
	pWulNxolHLjLktuRlPcq20IWu95eEWwco46qs
X-Gm-Gg: AZFdTZeHIO0+NkJBwunMTt+qlwQhoaDt7NTPIUYzOEQDHRHdsopDyn9DQ6CEJkUw9fD
	d1cogVVKyeP7JYdArPdD41mr/e9sxyaMLnYMMfJI8jbctiLQhwtDo3/E3BWWmXBz5Ki28ha6x1Q
	GNUgW2boYsEBL/1Zva2I21Zk7bbljngjhY5VJo1LPlEGv+k4TN+HINBooizqe93Hja2wZwKdMix
	4sNY7EGoSEuu6ODWogYa82arjswGrNlIfjTVWpqoaF8r04KyGVtdNxiuOffTVtXMDWqj68X3xc1
	v+oG5VQp7L0jLjgh3MYxLS4bWu1Jt0Me494x04V6y05siXfiv8vwl/VG1xddJN+ryqdjAiwjoaw
	rShDIvqHT7ytgBVptrmtWP3T656a/kr0yyPxr
X-Received: by 2002:a05:6512:8391:b0:5c3:17b7:62cb with SMTP id
 2adb3069b0e04-5c317b76356mr4248833e87.34.1796106741330; Mon, 30 Nov 2026
 22:32:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com>
 <20261120041906.5785-6-kanchanapsridhar2026@gmail.com> <CAKEwX=P7To+AV9X3cXLCcuw5yoigdB8w5Ns9c9mDxJf+u5k8xA@mail.gmail.com>
In-Reply-To: <CAKEwX=P7To+AV9X3cXLCcuw5yoigdB8w5Ns9c9mDxJf+u5k8xA@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 30 Nov 2026 22:32:09 -0800
X-Gm-Features: Aa3M54rQr-UD_7m2qutLdnRiJuII_LJH-vvUSnHTBlSN56T2L09wy1E9z6_5V7Q
Message-ID: <CACpmpodEWvubD4PtqN+Jn0VDAeMqHM4s1zLWYUN6_Txzxs6uEQ@mail.gmail.com>
Subject: Re: [PATCH v4 5/8] mm: zswap: Store the folio's node id in the zswap_entry.
To: Nhat Pham <nphamcs@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 2:46=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Thu, Nov 19, 2026 at 8:19=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > When storing a folio in zswap, save the folio's node id in the zswap
> > entry instead of relying on the zswap_entry being allocated on the same
> > node. This enables optimizations such as batch allocation of zswap
> > entries for large folios using kmem_cache_alloc_bulk() that does not
> > support specifying a node id.
> >
> > Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() t=
o
> > be node-agnostic.
> >
> > The size of the zswap_entry remains unchanged as 'referenced' is lumped
> > in with the 'length' (as it doesn't need a full unsigned int anyway).
> > A build time assertion checks for the zswap_entry's 'length' bitfield
> > being large enough to represent PAGE_SIZE, which can be 256KB on some
> > architectures.
> >
> > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
> > Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> LGTM for the most part:
>
> Acked-by: Nhat Pham <nphamcs@gmail.com>

Hi Nhat,

I forgot to carry forward this Ack in the v5 I just posted. My
apologies! I would appreciate it if you can add the Ack for patch 5/9
in v5.

Thanks,
Kanchana

>
> > ---
> > + * nid - NUMA node id of the page for which this is the zswap entry.
>
> Maybe "NUMA node id of the original page of this zswap entry"?
>
> >   * handle - zsmalloc allocation handle that stores the compressed page=
 data
> >   * objcg - the obj_cgroup that the compressed memory is charged to
> >   * lru - handle to the pool's lru used to evict pages.
> >   */
> >  struct zswap_entry {
> >         swp_entry_t swpentry;
> > -       unsigned int length;
> > -       bool referenced;
> > -       u8 pool_idx;
> > +       struct {
> > +               unsigned int length:ZSWAP_MAX_COMPR_LENGTH_SHIFT;
>
> I could have sworn we agreed to just inline this macro.
>
> (btw how many bits do we still have here? )
