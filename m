Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091125;
	b=ynrUq7RwZyYnScLQTYTnSCI3kxxXAY5WTh14jzQZ6YwWafZJGJglceOWH1j5kTfaoW19
	 c8xzKcdL4qoZZBqAZTtIVnMharqzJgKZ6YxDB7drwiH/GUSSprJwN2Nw0BnNjHXFewVio
	 lE5tNclTUnTVpVrzwoQHS0AdOia9o+AwJ3trI5odyXVci4sNv+egihXDs7SvhI057b7e2
	 u5BHp2ACNGCMHeCkuWnzOT5jNzM1trtlPwoaNtH9yPYt4ryjE0cYK7Z0k838ZnyeHgz5V
	 BIhwKbBkTRJCrxKpiHWFhbV2TLDt+RrDDOlSyGRlM/0pR4Ot6bYc1u74fltVdLKV0YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
	b=rLrbpSs9bZAb9UxGAUk3DVvu6aw1AtyT1YijmCdxxVc/99bLDZI8gmlmwcOoO+mWj4iM
	 +MzMfX5VpjKlj+E2E/8oiofYGVLC3eq/0wa1NDbEkcfL4HL35RYHcX0o9MtwqmUMjwfoa
	 balzkbGWeA/ni3xuQMzjT4uAdF1m2hG6kxubTT5GhmWCL93kWV5O3q0JHxieERBdjDG8C
	 yxXnMrbltZDoauKjAkI2HeQmK8zCHC1lqAp+n5Q7UAZpb24wyaLUbvoofkqrpqi1wFZ+A
	 WXpL+Ny49C6nujV/MS82zzw1ZYJZdvClE8saAs6C4qD8pzDoVz0aPPpG7POZY+3AcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o946EJFN;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351E5606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 351E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o946EJFN
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02f04a426so86477435ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091124; x=1796695924; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
        b=o946EJFNkyV6w1yotXkjysRjiXl5uSlZ4W2GUD4l+OLsQI7DD1VApcckxMOHt8nB67
         ReFFdwV9cYtSReQH25e4l3szt75LnymHlLkfzOEtsNEEuMfKFgOiTakaty4KmoTmdT3z
         Kz5mfmHHYZs3KPCJr8PsgCVaOXvZR3S/8RkABVXKpbPPdyi+zh8SrbQFh4V5AZlbEHkY
         oqzQLMO3FLDXG2+qSS9ehiPEaEiBiiJEYan9RsYs3Pfeyoy/cnMdtb3aJKmc9Z7QoRMk
         ZfvRGbxLbBf6e6CKGvcs9ou8rv/chXPUB0Zrq2RcTGPDI9g2HHRwl/SJcfXMGskOkqdR
         I1fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091124; x=1796695924;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PxM/+VLzAQMcz55L9CAGtC1eXBhSpTm/VaC6IFOki40=;
        b=Ri73+oUO5Vsm2Kbb0JHsUxhSWlyp0kBYTxiRmJA1yb/Hw28O086CKDBxN9sHdC2OIR
         /7mcFYmW1AOST74YE6Jv+qZEXLQaH+LziP2i4ARfKN/pk8lsLjGMFqBW/4iUKmPMCef6
         TuXEDrghOZCY+aazpYABTb1DmIvIQKVtH7AcWtuyElkupOAtsBtmZU3r4TVcm/WLPO/u
         CpiYxM4cCzSI5PFQ7a0xsPdUiFGOjEPcdI+2fSVYrPFeJBYmreKnzUlHg03u4FHiohqD
         y0ON0ZeN8o2FpdCBKDE6w2glqS1apiUn7iHMJK//gytmlawZ1ZWpxK6GgP6QpMdy41pg
         yxQQ==
X-Forwarded-Encrypted: i=1; AL+hErEP8R+YEZJpngHuONfT/btlopA8hyWnVLhn7ZKvyq8iSclEX54Jrg9+9mDMoab1YXjRSCyen6gODVWJoBg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8auTJl6AppsZDBQiP8zxiru4tA8JUbgNq65KuRfO8r07paJ4o+
	841BiM34+CJS0u8y5kwzd51ZGr23HqSUhN7mSa7ESCQ2cMxapEJcC7sh
X-Gm-Gg: AZFdTZep9FgklRTPGGHEmB1wR277JpM6mCezz+quZahDU1c+/Jy3pQwhYkK/qMaa+ya
	5TAGOvszbB+r8IRMrLBjJkm3IiZhz+ybXRg7bam4kEepJpBBupcqjoy4n44WlNuNKtTRFagA1LQ
	uywo3cWbStWiKD6Nie7oXb8Yn+RQq/X1/pMgkjNlvXlqkg1q3B08romaOPqFXNjEcAcr6f0GzGl
	s6pLijiRqf3dAq7F4nZOMJ1BvkirchB+AzpYxrjXShSEIz14OYxLV9NoLnvpW1PEUNRhpYlIcaf
	r/uKUaj4soytjDp5iFl96gujAm8hRtHN5Yqce1T1NJt7hdBIEApgEcGNyUagDJAxY14EvnwSbwt
	D2RUMnWh6tVmLqK4O2dipUs0grSiWdGNeT4KAigi0P7S6vnCQQiE+y+LmIK42Eix21ThPMUxCBf
	JtqM+/KnvX1usF/6SpskCYhdwsvlc+KD+Iq7d6KhGzXiHOx+IxQiKrD13suxf+uFv87nqSSDITe
	2oEsv1zu/UA2lnmhrwIzdKURKW2GWG/yoOUPnf+1rdUjk1vp5+iWRV7D34FFigqll5TgLmRPNAG
	zNoNi2WDXLn8ssara4VuyjukvMnsjtNk3+SccWyzbatbYwlcfOr7XjLyRP1dcBvyeg==
X-Received: by 2002:a17:902:d60f:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f0b9123089mr229446445ad.28.1796091124298;
        Mon, 30 Nov 2026 18:12:04 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm116891195ad.49.2026.11.30.18.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:12:03 -0800 (PST)
Date: Tue, 1 Dec 2026 10:11:52 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Kairui Song <ryncsn@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion
 (MGLRU-FG)
Message-ID: <9f9954e6-bc95-4320-bead-316423d9bbd6@gmail.com>
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com>
 <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
 <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>

On Mon, Nov 30, 2026 at 11:55:28PM +0800, Kairui Song wrote:
> On Mon, Nov 30, 2026 at 10:43 PM Vernon Yang <vernon2gm@gmail.com> wrote:
> >
> > On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> > > From: Kairui Song <kasong@tencent.com>
> > >
> > > [...]
> > >
> > > diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> > > index 4e85bb520f76..27ba7fa6ddd6 100644
> > > --- a/include/linux/mmzone.h
> > > +++ b/include/linux/mmzone.h
> > > @@ -453,57 +453,103 @@ enum lruvec_flags {
> > >  #define MAX_NR_GENS          4U
> > >
> > >  /*
> > > - * Each generation is divided into multiple tiers. A folio accessed N times
> > > - * through file descriptors is in tier order_base_2(N). A folio in the first
> > > - * tier (N=0,1) is marked by PG_referenced unless it was faulted in through page
> > > - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is marked by
> > > - * PG_workingset. A folio in any other tier (1<N<5) between the first and last
> > > - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> > > + * Each generation is divided into multiple tiers. A folio's referenced
> > > + * count maps to a tier as shown below (with one extra refs bit):
> > >   *
> > > - * In contrast to moving across generations which requires the LRU lock, moving
> > > - * across tiers only involves atomic operations on folio->flags and therefore
> > > - * has a negligible cost in the buffered access path. In the eviction path,
> > > - * comparisons of refaulted/(evicted+protected) from the first tier and the rest
> > > - * infer whether folios accessed multiple times through file descriptors are
> > > - * statistically hot and thus worth protecting.
> > > + * MGLRU (frequency guidance)
> > > + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> > > + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> > > + *   1      0   |= LRU_REFS_REFERENCED: Used at least once. [2]
> > > + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> > > + *   2      1<-+|= LRU_REFS_WORKINGSET: Classical workingset, accessed twice, protected. [4]
> > > + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted pages capped at here. [5]
> > > + *   4      2   |
> > > + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> > > + *   6      3   |
> > > + *   7      3   |= LRU_REFS_MAX: Promotion candidate. [6]
> > > + * -PROMOTION->-/
> > >   *
> >
> > Excellent design! Unifying the scattered PG_referenced and PG_workingset
> > bits. Thank you very much for your hard work.
>
> Thank you for the review and comment!
>
> > >
> > > [...]
> > >
> > > +/**
> > > + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote it.
> > > + * @folio: The folio being accessed.
> > > + * @flags: The type of ref: FD access, or mapped access optionally with
> > > + * executable access.
> > > + *
> > > + * Used by both cache access (flags == 0) and page table access (flags ==
> > > + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> > > + * Context: The caller must keep the folio alive by a reference or the page
> > > + * table lock of a mapped folio.
> > > + */
> > > +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> > > +{
> > > +     int max_gen;
> > > +     int type, refs, old_gen, gen;
> > > +     unsigned long new_flags, old_flags, max_seq;
> > > +     struct lru_gen_folio *lrugen;
> > > +     struct lruvec *lruvec = NULL;
> > > +
> > > +     type = folio_is_file_lru(folio);
> > > +     old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     do {
> > > +             new_flags = old_flags;
> > > +             old_gen = lru_get_gen_flags(old_flags);
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             gen = old_gen;
> > > +             if (old_gen < 0)
> > > +                     goto out;
> > > +             /*
> > > +              * Lock the lruvec if the folio is on-list. We are already
> > > +              * doing lazy promotion so in theory we don't need this,
> > > +              * but for now, concurrent aging would still corrupt the
> > > +              * size counters.  This is a temporary limitation and
> > > +              * will be lifted very soon, so the lock here is not a
> > > +              * performance concern.
> > > +              */
> > > +             if (!lruvec) {
> > > +                     lruvec = lruvec_live_lock_irq(folio_lruvec(folio));
> > > +                     lrugen = &lruvec->lrugen;
> > >               }
> > > +             max_seq = READ_ONCE(lrugen->max_seq);
> > > +             max_gen = lru_gen_from_seq(max_seq);
> > > +             if (old_gen == max_gen)
> > > +                     goto out;
> > >
> > > -             folio_set_lru_refs(folio, 1);
> > > -             return false;
> > > -     }
> > > +             if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> > > +                     /* Promote second page table access or executable */
> > > +                     if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
> > > +                             gen = max_gen;
> > > +                     /* First access only defers eviction of an old generation */
> > > +                     else if (lru_gen_is_old(lruvec, type, old_gen))
> > > +                             gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = min(refs, LRU_REFS_PROTECTED);
> > > +             } else if (refs > LRU_REFS_MAX) {
> > > +                     /* LRU refs counting overflow, bump the gen */
> > > +                     gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = LRU_REFS_PROTECTED;
> > > +             } else if (lru_gen_is_old(lruvec, type, old_gen) &&
> > > +                        lru_refs_is_workingset(refs)) {
> > > +                     /* Defer eviction of just accessed workingset */
> > > +                     gen = (old_gen + 1) % MAX_NR_GENS;
> > > +                     refs = min(refs, LRU_REFS_PROTECTED);
> > > +             }
> > > +out:
> > > +             refs = min(refs, LRU_REFS_MAX);
> > > +             lru_set_refs_flags(&new_flags, refs);
> > > +             if (gen != old_gen)
> > > +                     lru_set_gen_flags(&new_flags, gen);
> > > +             if (new_flags == old_flags)
> > > +                     break;
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > >
> > > -     /* Promote on second access */
> > > -     if (folio_lru_refs(folio) > 1) {
> > > -             folio_set_workingset(folio);
> > > -             folio_set_lru_refs(folio, 0);
> > > -     } else {
> > > -             folio_mark_accessed(folio);
> > > -     }
> > > -     return true;
> > > +     if (gen != old_gen)
> > > +             lru_gen_update_size(lruvec, folio, old_gen, gen);
> > > +     if (lruvec)
> > > +             lruvec_unlock_irq(lruvec);
> > > +}
> > > +
> > > +/**
> > > + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily promote it.
> > > + * @folio: The folio.
> > > + * @lruvec: The lruvec the folio belongs to.
> > > + * @vma_flags: The flags of the VMA being walked.
> > > + * @new_gen: The gen the folio is moved to; may be unchanged.
> > > + * @type: Returns the folio's type: file or anon.
> > > + *
> > > + * Similar to folio_inc_lru_refs(), but for the page table walker and the
> > > + * look-around. The LRU size accounting is batched by the caller for
> > > + * better performance.
> > > + *
> > > + * Return: The old generation the folio belongs to if the folio is still
> > > + * on the LRU and not in the newest generation, or -1 otherwise. -1 means
> > > + * the folio should not be promoted and @new_gen is not set.
> > > + */
> > > +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
> > > +                                const vma_flags_t *vma_flags,
> > > +                                int *new_gen, int *type)
> > > +{
> > > +     unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     int refs, gen, max_gen, ret;
> > > +     unsigned long max_seq;
> > > +
> > > +     do {
> > > +             max_seq = READ_ONCE(lruvec->lrugen.max_seq);
> > > +             max_gen = lru_gen_from_seq(max_seq);
> > > +             gen = lru_get_gen_flags(old_flags);
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             *type = folio_flags_is_file_lru(&old_flags);
> > > +             new_flags = old_flags;
> > > +
> > > +             if (gen >= 0 && gen != max_gen) {
> > > +                     ret = gen;
> > > +                     /* Promote second page table access or executable */
> > > +                     if (lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags))
> > > +                             *new_gen = max_gen;
> > > +                     /* First access only defers eviction of an old generation */
> > > +                     else if (lru_gen_is_old(lruvec, *type, gen))
> > > +                             *new_gen = (gen + 1) % MAX_NR_GENS;
> > > +                     else
> > > +                             *new_gen = gen;
> > > +                     lru_set_gen_flags(&new_flags, *new_gen);
> >
> > I see that when folio_inc_lru_refs() sets gen, it checks
> > `if (gen != old_gen)`, a similar check may be needed here as well.
> >
> > > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> >
> > The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
> > to check that as well?
> >
> > But I also looked at the implementation code for
> > lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
> > operations, so I'm wondering whether the check is really necessary?
>
> I tend not to bloat the code too much for too trivial optimizations..,
> aging produces new gen, so a next aging is very likely to have to
> promote privous folios IMO :-)
>

Yes, that's my thinking too. Trivial optimizations are not necessary and
instead make the code more complex.

In folio_inc_lru_refs() sets gen, removing checks `if (gen != old_gen)`
that as well would be better. It avoids someone else later being
confused like I was.

> >
> > > +             } else {
> > > +                     ret = -1;
> > > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_MAX));
> > > +             }
> > > +             if (new_flags == old_flags)
> > > +                     break;
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> > > +
> > > +     return ret;
> > > +}
> > > +
> > > +/**
> > > + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> > > + * @folio: The folio.
> > > + * @vma_flags: The flags of all the VMAs that referenced the folio.
> > > + *
> > > + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only used
> > > + * on mapped folios upon the final eviction RMAP walk. Since the folio is
> > > + * isolated, folio promotion needs to be done by the caller.
> > > + *
> > > + * Return: true if the caller should activate the folio, false to put it
> > > + * back in an older gen and wait for a second chance.
> > > + */
> > > +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
> > > +{
> > > +     unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
> > > +     unsigned int refs;
> > > +
> > > +     do {
> > > +             new_flags = old_flags;
> > > +             refs = lru_get_refs_flags(old_flags) + 1;
> > > +             lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECTED));
> >
> > When the old refs already be equal to LRU_REFS_PROTECTED, the following
> > checks may also be needed.
> >
> >                 if (new_flags == old_flags)
> >                         break;
>
> Same here I'm not sure if this is likely, folio_inc_lru_refs may hit
> folio in newest gen with max refs frequently, while here we are
> evicting cold folios.
>
> >
> > > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
>
> But I think we really need to have a variant of try_cmpxchg later, to
> skip the barrier when the old equals the new, speculatively.

Looks good to me. Thanks!

>
> Anyway, really thank you for the careful review!
>

--
Cheers,
Vernon
