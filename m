Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054168;
	b=UhmFno3c9A1cyKhDwylm5YSUO21hdDYtDKQlprXMSMKrS6dyoHFvaxr3LwasXAGnX2Zg
	 OHCQzTe1tjWi3/9c0PxqffZ8an2D1TV77Akq4uwlObe2JjLBQxKFXmzhB1wIrHPFhmPTx
	 gNYHrNanxE5q7Ci/dXTUbxJRkD1zp4w81HJrk2JjfuVgP5ljewJmUVEIRejbFDmRGPqCl
	 ppRXteagxQEfrt0d79DWrcgbcuBIaxfPQLhCV8nd+b0jC3E7Larn2o+ORqqyd+Dz1N67r
	 +5EDnU8+BzPtW7d8HFNr19is/KXlaM1TazDlDEakMvDSA+lAlB9VXYUG0ovepaqOi6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
	b=t8/tqN4iALM0r8K/L3NqKrSsf9OxrJ263i8oL91h3CusXpFzzlawrImK9xS1ojHElDBe
	 Mou98yAsiP0HK/vyvjhXvFDkDppc39dJYlnTaZQn7/qG4QtoV8vuh+5WsskyI50kAaqXo
	 kNeDSAzBknkCGKfQxT7QP+rwvLxjanUfF1YoUakppYe1y2o8Tp7RdcDpPnuQzVMCNIq63
	 4PQkrje6F0J/6GlpFSlX94V2kwK5Fah6boefu2dvz7d9KH+e9z1/Ctnt24yv9hEoAUfme
	 xCd8aE1sYs1XsPAn7u2FTBBS+o+KBY5pqNAlirHKWAuLkqN+gAHk148/RoAHSDvJdUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRtd+hqO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9006B606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9006B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oRtd+hqO
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51d016c75dso530610366b.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:56:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054166; cv=none;
        d=google.com; s=arc-20260327;
        b=MMMLsFbRRqr0VLiQKsh7qoS0mWHsRrdtqJCa9xHGDNIaM0+lSlNju2VMA4KxNxO9YH
         pJEkzfz0zTyTGB/itbazcwEeYIZOlc5NF3F4sQn7gBP0kV18MHoGgDEi4jpxDzKST24w
         lOG0KR3Og49FLo9aesSI/rNtbgcOjUR13LuvsNFOOIDtaqpeilhdA8tIRpTVW/Ds9kVQ
         Vm57+XCHYiws7T3D+kbjlwzbMFRD2OyLprqsWZH4/YfHzwAVZ4/PfBLZHWHwME70DfTV
         Bh7wDDWNdpuEbkKqYxB+k/SVJNNYF5JOWMvrKRUetCJKSg6LNuCsBX4mcqQr5QCY5atv
         iNQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
        fh=SnEgQ3Z1d23etnLqNNiair0ZoQ57sFpOeILrABqbciA=;
        b=K3/Vb9NDawszEEToURohwTzx7F5dsxUlRRJ0UtHJ8/OhETPcvCmqdGt+8nCYtMx1gH
         EMcnBkYu/6s4Un6CJ4gtipZHjCNfnO+N4w0TN0R31KxyE2WA6aTTeNmV6CsctScGEpd8
         J3OOg8M16waO1TDXd4XEcR3TjsIYQwmCgDrP3Lo0LjuonXiIB2BtxdIyRLaNZqsWMqQp
         QzNzlynszx1omcHgxLlQriBertCRmlIQd+x3OktCaEKFHnvHBIWgw/zkW0jf14pm5jab
         XdJIwYNzE0svtFWS1DX3VRX3GFzzy5wS91yP2TH2ChYt3FwYIAsgDLiT7q2kR4YIqBKa
         36TA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054166; x=1796658966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
        b=oRtd+hqO4GDwLInCqeMlBaUpLS20nyJ7aRhJcr/iAJM6vZ3rJm54GHs4y0J+N7WPOJ
         5DLqNI+CEEgzrYUR2arA4MFbM8MlfayXgWfQn/UfU09fAX2G5Mz2GGoiI5gnNmhQ5ZvD
         R189iVzv6G0aFYZ3df5fjfkLcNPH/Z5TujBBA5pj1X2aoKAoU5W5kwLn5iwBwvWTboeS
         hZo0dliUtYAIJyXss3HWygrdn1FgcCpWMXkW1gDlZZMUQlfDSBlcfKNivvx+8mLrId57
         wuCSsJch4Zre7hmLEzfENXoggwip+JcXYa4pETndHvux+gotY2XrUV4t+0pOgunGOAdv
         L6wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054166; x=1796658966;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
        b=0AflEMqZFpBDA0+DDNYF//22JzeSXhzwU5DI22/sxOFY1m6NWrwOf+6w7Nz9HLMed0
         eXty6FCi6uWhjTC33fdXgMhy5sVihVjzK2038YpO8GesFqTFmjjhmDtRVCXqaQJMIFwS
         oG8BK2LcA+eqN87BN5jCaLVxXUEaNw4RGxhgNuPa/bE69BR8ZQtqzqkS61q76Z2Wcx7J
         0D1coM9aJHp4fF9XRN6wTjpEWPQz5BeYHKnqcWy9hBfNwi4boeFwZb/uiLQ/qrSM6I27
         ZoAEWIbijhankfFt52fDKku4sPuxH+ChbigTRZtnL1c/rblfBt+EAaUtdiMjB+8hkoMK
         h3ZQ==
X-Forwarded-Encrypted: i=1; AL+hErE+/u0UwxrviQWCPApYlPiLpLSJix0Yda7VGrJEsnqr8yZ+llVf58OGVug+OY7kuGPlITQdqhSByfUfg4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z92bVwVn8sLBWZ1UWF1W45kjn11Xd2KkKH0nJ44xzMANozLb+Kx
	o7GaJBkL1vcxN/CevlsPkWcoZ3pVfP3LzqrspezN9vQ1HSs3V8TICfcGMHN46KHXI6l3rx9CA2w
	zRq1CxqEFIHRee632EXQp+5P0BefWJ6w=
X-Gm-Gg: AZFdTZfBRVkYLlZ98M96LmevCB6djdP2umDN8t4O1AIXltgAcmIBfcphbLD47EApZKH
	2aT5UKL/5u6zWvwx9MjP1Y+UvZmQkeIJ4PaiEND2iLLxe80Ii5G+EO2GZslNDTje/gpLYeYhmmn
	tyi0JnQZlR83IopxJXUMoeKM+aUpqDH4LoDPgihmgt57oxenIz3CJFzQcYgntiv9QLZV0ZL2usf
	M1lMRGAp4jmk5W3CHukVPk/ybsXddIfJqWRJy/xdTX9F2NZDGJ94r069XrQlN0WnpoT+dtKmepd
	VHMpdFhjaOtk2K6g0h+xqo0UVOheZR3/VtKAMT6OjronEjlKFmJOuOLQQYV+wHwrrzMsTlS3UHN
	OERcw4OikI6kRByHv9v5hihKXeEuA9pQp7LN0fb4NCXk/KYj/z/RjY/RKb/M0cv8J/MdP2Q==
X-Received: by 2002:a17:907:3e88:b0:c26:1648:a06b with SMTP id
 a640c23a62f3a-c513aae0416mr2780461066b.38.1796054165690; Mon, 30 Nov 2026
 07:56:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com> <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
In-Reply-To: <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 23:55:28 +0800
X-Gm-Features: Aa3M54qnfrSq7id4k2CWR3e5017uD6u2PbtYy1yYz8qOsNUvGAPCN5x0em4a3dw
Message-ID: <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion (MGLRU-FG)
To: Vernon Yang <vernon2gm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, 
	Hui Zhu <hui.zhu@linux.dev>, Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	Tianyi Chen <hi@tychen.cc>, Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:43=E2=80=AFPM Vernon Yang <vernon2gm@gmail.com> =
wrote:
>
> On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > [...]
> >
> > diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> > index 4e85bb520f76..27ba7fa6ddd6 100644
> > --- a/include/linux/mmzone.h
> > +++ b/include/linux/mmzone.h
> > @@ -453,57 +453,103 @@ enum lruvec_flags {
> >  #define MAX_NR_GENS          4U
> >
> >  /*
> > - * Each generation is divided into multiple tiers. A folio accessed N =
times
> > - * through file descriptors is in tier order_base_2(N). A folio in the=
 first
> > - * tier (N=3D0,1) is marked by PG_referenced unless it was faulted in =
through page
> > - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is =
marked by
> > - * PG_workingset. A folio in any other tier (1<N<5) between the first =
and last
> > - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> > + * Each generation is divided into multiple tiers. A folio's reference=
d
> > + * count maps to a tier as shown below (with one extra refs bit):
> >   *
> > - * In contrast to moving across generations which requires the LRU loc=
k, moving
> > - * across tiers only involves atomic operations on folio->flags and th=
erefore
> > - * has a negligible cost in the buffered access path. In the eviction =
path,
> > - * comparisons of refaulted/(evicted+protected) from the first tier an=
d the rest
> > - * infer whether folios accessed multiple times through file descripto=
rs are
> > - * statistically hot and thus worth protecting.
> > + * MGLRU (frequency guidance)
> > + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> > + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> > + *   1      0   |=3D LRU_REFS_REFERENCED: Used at least once. [2]
> > + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> > + *   2      1<-+|=3D LRU_REFS_WORKINGSET: Classical workingset, access=
ed twice, protected. [4]
> > + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted =
pages capped at here. [5]
> > + *   4      2   |
> > + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> > + *   6      3   |
> > + *   7      3   |=3D LRU_REFS_MAX: Promotion candidate. [6]
> > + * -PROMOTION->-/
> >   *
>
> Excellent design! Unifying the scattered PG_referenced and PG_workingset
> bits. Thank you very much for your hard work.

Thank you for the review and comment!

> >
> > [...]
> >
> > +/**
> > + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote=
 it.
> > + * @folio: The folio being accessed.
> > + * @flags: The type of ref: FD access, or mapped access optionally wit=
h
> > + * executable access.
> > + *
> > + * Used by both cache access (flags =3D=3D 0) and page table access (f=
lags =3D=3D
> > + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> > + * Context: The caller must keep the folio alive by a reference or the=
 page
> > + * table lock of a mapped folio.
> > + */
> > +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> > +{
> > +     int max_gen;
> > +     int type, refs, old_gen, gen;
> > +     unsigned long new_flags, old_flags, max_seq;
> > +     struct lru_gen_folio *lrugen;
> > +     struct lruvec *lruvec =3D NULL;
> > +
> > +     type =3D folio_is_file_lru(folio);
> > +     old_flags =3D READ_ONCE(*folio_flags(folio, 0));
> > +     do {
> > +             new_flags =3D old_flags;
> > +             old_gen =3D lru_get_gen_flags(old_flags);
> > +             refs =3D lru_get_refs_flags(old_flags) + 1;
> > +             gen =3D old_gen;
> > +             if (old_gen < 0)
> > +                     goto out;
> > +             /*
> > +              * Lock the lruvec if the folio is on-list. We are alread=
y
> > +              * doing lazy promotion so in theory we don't need this,
> > +              * but for now, concurrent aging would still corrupt the
> > +              * size counters.  This is a temporary limitation and
> > +              * will be lifted very soon, so the lock here is not a
> > +              * performance concern.
> > +              */
> > +             if (!lruvec) {
> > +                     lruvec =3D lruvec_live_lock_irq(folio_lruvec(foli=
o));
> > +                     lrugen =3D &lruvec->lrugen;
> >               }
> > +             max_seq =3D READ_ONCE(lrugen->max_seq);
> > +             max_gen =3D lru_gen_from_seq(max_seq);
> > +             if (old_gen =3D=3D max_gen)
> > +                     goto out;
> >
> > -             folio_set_lru_refs(folio, 1);
> > -             return false;
> > -     }
> > +             if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> > +                     /* Promote second page table access or executable=
 */
> > +                     if (refs > LRU_REFS_REFERENCED || flags & LRU_REF=
_EXEC)
> > +                             gen =3D max_gen;
> > +                     /* First access only defers eviction of an old ge=
neration */
> > +                     else if (lru_gen_is_old(lruvec, type, old_gen))
> > +                             gen =3D (old_gen + 1) % MAX_NR_GENS;
> > +                     refs =3D min(refs, LRU_REFS_PROTECTED);
> > +             } else if (refs > LRU_REFS_MAX) {
> > +                     /* LRU refs counting overflow, bump the gen */
> > +                     gen =3D (old_gen + 1) % MAX_NR_GENS;
> > +                     refs =3D LRU_REFS_PROTECTED;
> > +             } else if (lru_gen_is_old(lruvec, type, old_gen) &&
> > +                        lru_refs_is_workingset(refs)) {
> > +                     /* Defer eviction of just accessed workingset */
> > +                     gen =3D (old_gen + 1) % MAX_NR_GENS;
> > +                     refs =3D min(refs, LRU_REFS_PROTECTED);
> > +             }
> > +out:
> > +             refs =3D min(refs, LRU_REFS_MAX);
> > +             lru_set_refs_flags(&new_flags, refs);
> > +             if (gen !=3D old_gen)
> > +                     lru_set_gen_flags(&new_flags, gen);
> > +             if (new_flags =3D=3D old_flags)
> > +                     break;
> > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flag=
s));
> >
> > -     /* Promote on second access */
> > -     if (folio_lru_refs(folio) > 1) {
> > -             folio_set_workingset(folio);
> > -             folio_set_lru_refs(folio, 0);
> > -     } else {
> > -             folio_mark_accessed(folio);
> > -     }
> > -     return true;
> > +     if (gen !=3D old_gen)
> > +             lru_gen_update_size(lruvec, folio, old_gen, gen);
> > +     if (lruvec)
> > +             lruvec_unlock_irq(lruvec);
> > +}
> > +
> > +/**
> > + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily pr=
omote it.
> > + * @folio: The folio.
> > + * @lruvec: The lruvec the folio belongs to.
> > + * @vma_flags: The flags of the VMA being walked.
> > + * @new_gen: The gen the folio is moved to; may be unchanged.
> > + * @type: Returns the folio's type: file or anon.
> > + *
> > + * Similar to folio_inc_lru_refs(), but for the page table walker and =
the
> > + * look-around. The LRU size accounting is batched by the caller for
> > + * better performance.
> > + *
> > + * Return: The old generation the folio belongs to if the folio is sti=
ll
> > + * on the LRU and not in the newest generation, or -1 otherwise. -1 me=
ans
> > + * the folio should not be promoted and @new_gen is not set.
> > + */
> > +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec =
*lruvec,
> > +                                const vma_flags_t *vma_flags,
> > +                                int *new_gen, int *type)
> > +{
> > +     unsigned long new_flags, old_flags =3D READ_ONCE(*folio_flags(fol=
io, 0));
> > +     int refs, gen, max_gen, ret;
> > +     unsigned long max_seq;
> > +
> > +     do {
> > +             max_seq =3D READ_ONCE(lruvec->lrugen.max_seq);
> > +             max_gen =3D lru_gen_from_seq(max_seq);
> > +             gen =3D lru_get_gen_flags(old_flags);
> > +             refs =3D lru_get_refs_flags(old_flags) + 1;
> > +             *type =3D folio_flags_is_file_lru(&old_flags);
> > +             new_flags =3D old_flags;
> > +
> > +             if (gen >=3D 0 && gen !=3D max_gen) {
> > +                     ret =3D gen;
> > +                     /* Promote second page table access or executable=
 */
> > +                     if (lru_refs_is_workingset(refs) || is_exec_file_=
folio(folio, vma_flags))
> > +                             *new_gen =3D max_gen;
> > +                     /* First access only defers eviction of an old ge=
neration */
> > +                     else if (lru_gen_is_old(lruvec, *type, gen))
> > +                             *new_gen =3D (gen + 1) % MAX_NR_GENS;
> > +                     else
> > +                             *new_gen =3D gen;
> > +                     lru_set_gen_flags(&new_flags, *new_gen);
>
> I see that when folio_inc_lru_refs() sets gen, it checks
> `if (gen !=3D old_gen)`, a similar check may be needed here as well.
>
> > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS=
_PROTECTED));
>
> The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
> to check that as well?
>
> But I also looked at the implementation code for
> lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
> operations, so I'm wondering whether the check is really necessary?

I tend not to bloat the code too much for too trivial optimizations..,
aging produces new gen, so a next aging is very likely to have to
promote privous folios IMO :-)

>
> > +             } else {
> > +                     ret =3D -1;
> > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS=
_MAX));
> > +             }
> > +             if (new_flags =3D=3D old_flags)
> > +                     break;
> > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flag=
s));
> > +
> > +     return ret;
> > +}
> > +
> > +/**
> > + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> > + * @folio: The folio.
> > + * @vma_flags: The flags of all the VMAs that referenced the folio.
> > + *
> > + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only u=
sed
> > + * on mapped folios upon the final eviction RMAP walk. Since the folio=
 is
> > + * isolated, folio promotion needs to be done by the caller.
> > + *
> > + * Return: true if the caller should activate the folio, false to put =
it
> > + * back in an older gen and wait for a second chance.
> > + */
> > +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma=
_flags_t *vma_flags)
> > +{
> > +     unsigned long new_flags, old_flags =3D READ_ONCE(*folio_flags(fol=
io, 0));
> > +     unsigned int refs;
> > +
> > +     do {
> > +             new_flags =3D old_flags;
> > +             refs =3D lru_get_refs_flags(old_flags) + 1;
> > +             lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECT=
ED));
>
> When the old refs already be equal to LRU_REFS_PROTECTED, the following
> checks may also be needed.
>
>                 if (new_flags =3D=3D old_flags)
>                         break;

Same here I'm not sure if this is likely, folio_inc_lru_refs may hit
folio in newest gen with max refs frequently, while here we are
evicting cold folios.

>
> > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flag=
s));

But I think we really need to have a variant of try_cmpxchg later, to
skip the barrier when the old equals the new, speculatively.

Anyway, really thank you for the careful review!
