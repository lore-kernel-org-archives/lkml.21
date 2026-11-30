Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796078398;
	b=u1BFLaHD1YIO0467jU2Iih7Mz+uGuTy4AmQNPjSnxE5bwNv1oWJFu2JpjLb4wZD5dbPm
	 8tWAWH9TeODfohFfAQ3inxOSWjYx8kNlbLuBaEPtHjISF47xeyUuHB4sV7dzPwgGNIBTf
	 UIJfzXEZ8wc4s5mjtPHK93JKQP++kNtFhQ6HvkqUoO7kZBxX+dGQ1Q8ODYs1F8bFAuiGj
	 sm8J+Jgn5jCLk76GcIm3Zk4GAxDsLd0UKh/KTOLQyKIbm47l8wpIlALZs7NMVu4t1mUxO
	 DwoSlhUeO1Ipcxx3wuan8N4Fc+aF7jiCBF2kXMTur/xOH/AJLxRcEV4RmNQrEzxJi1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1YE7a7t8cpTnHrZ8tIZl5HX7FGY1t9dJpCLa2c+gOkY=;
	b=ixFgxvm09l6Idf81y+cxHzE4bZ1jGV7zLKiZ/mMUOA+pkqdhl0jjJw4NhDPO9Qqup4Z3
	 Pa6aDcc27uledu6YRI9o+El0QpK7wWt5oWuhvCDI02i5vMpl9ckVtu7x9vqmmCmkA9XRP
	 ttyjFhoLPuLZGwG7RbXh8l9xnb0paUZ8Lgf4bzyGCtc2eDPnP+/Jl29sZSwI7940GuvYs
	 HMcBODBamvA4NB2+xuFzF7KLs4JkLrjOcESdSgrl9JL2OZgPeKGy27dOnE+itvP9w++on
	 kP4yEM5avvofClHy2JJ2IsOXhpxSlYCe1msxuFuIVeNaBuzoWy+cvpTEH+eLMaCPsvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ltVUXmMm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9A7606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E9A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ltVUXmMm
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so525595e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:39:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796078396; cv=none;
        d=google.com; s=arc-20260327;
        b=oflEIJRdDkJP5VRGABlvPWz2Rn8jhUXx4uwiZCDZ9QLcJOSavC0Ga7r6fmlnXzrGQJ
         +svA7frKKRUWv6+obXP2ZVPNbnsNdk66rfMbZIgW+5U840AhCSN8C7sfL3ieVURBn7VJ
         X+cF5DPLEnIvjf6S01+pcsrurp4EDCCTyQzacJOHVWiCtYAp10j5X7RwNk7/snHSiwH4
         XN4tV4c6N3pcUw+BXWHZt7jFWgpB0vNDUdtElOYvT8NtmoqAbZQ/90XWzzt6R5GhINia
         dFvnHuiewZONFt/fV4w6ubbLOwOPVd4fQt7GP9r/N8VFw45RZr/MS2P1Boph5TQo1fd2
         L8pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1YE7a7t8cpTnHrZ8tIZl5HX7FGY1t9dJpCLa2c+gOkY=;
        fh=pg8pF9IUxBDKZbIUeUcatTP486bmKRFeJyuJiR5fHik=;
        b=U49LiGCrDVczapHmEzAZc0a3oSWwemDP7vgFWJ53rqKfevBnFyf/hW7v0ev0bpSOFu
         4nlmAzjAyKnMYCHF4Ca06ioKe6Qa+iMTfHn6BF+ZYRATtIvdSqjPEmRDm/FdWCbRyPAg
         KgX1wxnnZXpz3JWAH8WwAxAZffeauVV3hzrwKXbEv7yOYq4HfD2XhqK1OEaqQGFebT0X
         SWsdxiYwFGSkp85mqzqL2O8rZa3g3c8z+1gtIgAi11E1xVq7/KkXT18FRYScKqjZUwAw
         IB7NqX/d/jb5PDKSLzdQHRVPkmjUceVxdMoUWKlbU+QLZB4yC3NuvUDApjdIWtzWMm+H
         mdQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796078396; x=1796683196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1YE7a7t8cpTnHrZ8tIZl5HX7FGY1t9dJpCLa2c+gOkY=;
        b=ltVUXmMmTilpaHRv2Lh6jBd0nHvsfeQ4ErzfhgMnoUdJ/KAiqvcgFJy77bxGpg14qG
         H4QqmCzVvpUf0zmFAsY2010u3J9H8TfxmJlJMk0s1KJ9JGdtKIOFR8r8Q6piZzH5YcQC
         gT7WAX2fYNln20rXmMCTcHyc+J765pIdndwIQMS9mtC7O8DpqbEA0aXlqFAaAo9s1MZX
         9DsxXRMCT9nvnvoRcewAvr8NyimVYarExvDRYxA6enEhP0QHwjpxnZR29up3Lc80NHXs
         Z8wRKlDYePflxwwCh3sRB74avxdexJYDKLdFjExq388q5/6fAmY9EvdS039JfgncuLp9
         /Imw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078396; x=1796683196;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1YE7a7t8cpTnHrZ8tIZl5HX7FGY1t9dJpCLa2c+gOkY=;
        b=0p6XZW0eRe4bv+2dttEfSAtOZpaMe5uXs+5c+eYmgfA4ZSOcBDZMOBCabuRqhbVuFN
         iTjOqQbjR1B3tQfFjeIubuXv2TIbASPzEiEWwR3V3JI+clQ+001pVNu+FJKvcFykUQCV
         w04NYiauuwhcab60xNPzJh336bhHBK3zMEQdlTOJbONeeNb3vvE4vicwivEnZzzwlsA7
         aDoYBUsYdFTj3GxJbsx9G1APuWl3h8+/EO5b3SNkCdr1gj9P+KEynhBKp5PmWZOTuUBn
         xGij1aAU5vtMt+00YDjO54LJe/0pQmgCvITlKERmYe1DkCa7K82Ue/QwvKcSidZuWRL4
         Ib2g==
X-Forwarded-Encrypted: i=1; AL+hErHPhgjA68sVaeUCdag6151IG+nawMaGRW8aCqCOHPH1KinF0M+pSsMMQpTWPn+FF8MDjN2UmGFS9Jub7Fo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UK/WWB/5ewMH99MjsBG5hHVnGQLNV3KKpacH4HYfKQqXGnQAx
	9Vcv3TbogaTVjFYv7Zrl921UXRhmD8EihNSzuAtgYinh5Nz3w0CiWS0nQI7vzg5pB34gUjgyI1/
	N2YPRDJEOCxAtb1rW6YgxxYeH7VGTb2lvoK5Hip4a
X-Gm-Gg: AZFdTZcJreV2l9pEFLfVrDmx4oRbTmuvV47XCZvrFO2PJ+j27ffQokKHgHXsrpB0WN6
	n4rxqFUtijnRk9ZiNzOl0XAKlhMLb/8VAm/fuu0UQDpDeZYiQIiqdgSsTaPFFQFio6mg+gSrEqz
	A/oHz/8E2D+174jQgDZPUp82vZs2O1mjKNRhH/UmXgFiLgU+QPxqr/GreqC88A7NP54aRKxL4yJ
	JsSi7729PHhrlK8AROKgnaE4a9atSH6wrVDYLpfMsOhn478idHI7+Xf5MeHys09MYG1AqT6HGEn
	lbzS0Rr9US/ZIL/J+Nb8zc4gfj2qGu4UNJUVW2b2ioG28g9HnihfAfEPjSMbQ9aboFYkV69g9gH
	Is4nTJyrzlq2mFCEFdhtfRw6uE/S/QpEb/mv4tCIEV7p6QCnEYvwDrOTHnT4wbsbUi/JY
X-Received: by 2002:a7b:c4c4:0:b0:4bb:a9bb:ba50 with SMTP id
 5b1f17b1804b1-4bba9bbbabdmr3130775e9.3.1796078395807; Mon, 30 Nov 2026
 14:39:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110053331.2708996-1-jiaqiyan@google.com> <20261110053331.2708996-3-jiaqiyan@google.com>
 <ac843d8d-4415-85f3-6832-e3faf5cfd04f@huawei.com>
In-Reply-To: <ac843d8d-4415-85f3-6832-e3faf5cfd04f@huawei.com>
From: Jiaqi Yan <jiaqiyan@google.com>
Date: Mon, 30 Nov 2026 14:39:43 -0800
X-Gm-Features: Aa3M54o-iPwsuWlxoUt-LnRAfSzP7UIziB90JdsMqK9aFV8EV8addPQtwB4-ZHA
Message-ID: <CACw3F51CU9XQDfUkdiOnb0OOMaQ=c=3vdrOBbAGipHdXmG0SUw@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] mm/page_alloc: only free healthy pages in
 high-order folio
To: Miaohe Lin <linmiaohe@huawei.com>
Cc: osalvador@kernel.org, ljs@kernel.org, ziy@nvidia.com, willy@infradead.org, 
	osalvador@suse.de, jackmanb@google.com, hannes@cmpxchg.org, 
	nao.horiguchi@gmail.com, david@kernel.org, william.roche@oracle.com, 
	tony.luck@intel.com, wangkefeng.wang@huawei.com, jane.chu@oracle.com, 
	akpm@linux-foundation.org, muchun.song@linux.dev, liam@infradead.org, 
	rientjes@google.com, duenwen@google.com, jthoughton@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, vbabka@suse.cz, 
	rppt@kernel.org, shuah@kernel.org, surenb@google.com, mhocko@suse.com, 
	boudewijn@delta-utec.com, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 11:16=E2=80=AFPM Miaohe Lin <linmiaohe@huawei.com> =
wrote:
>
> On 2026/11/10 13:33, Jiaqi Yan wrote:
> > At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
> > becomes non-HugeTLB, and it is released to buddy allocator as a
> > high-order folio, e.g. a folio that contains 262144 pages if the
> > folio was a 1G HugeTLB hugepage.
> >
> > This is problematic if the HugeTLB hugepage contained HWPoison
> > subpages. In that case, since buddy allocator does not check
> > HWPoison for non-zero-order folio, the raw HWPoison page can be
> > given out with its buddy page and be re-used by either kernel or
> > userspace.
> >
> > Memory failure recovery (MFR) in kernel does attempt to take raw
> > HWPoison page off buddy allocator after
> > dissolve_free_hugetlb_folio(). However, there is always a time
> > window between dissolve_free_hugetlb_folio() frees a HWPoison
> > high-order folio to buddy allocator and MFR takes HWPoison raw page
> > off buddy allocator. Worse, a free HWPoison HugeTLB folio can also
> > be dissolved outside of MFR, e.g. when shrinking the HugeTLB pool,
> > and then nobody takes its HWPoison pages off buddy allocator.
> >
> > Another similar situation is when a transparent huge page (THP)
> > runs into memory failure but splitting failed. Such THP will
> > eventually be released to buddy allocator when owning userspace
> > processes are gone, but with certain subpages having HWPoison.
> >
> > One obvious way to avoid these problems is to always check
> > PageHWPoison() when allocating pages, which check_new_pages() only
> > does if page sanity checks are enabled. However, it is against the
> > past efforts to reduce sanity check overhead [1,2,3].
> >
> > Instead, keep HWPoison pages out of buddy allocator when freeing a
> > high-order folio. __free_pages_prepare() already walks through all
> > tail pages of a high-order folio to check and clear their flags, so
> > counting PageHWPoison() pages in that loop is cheap, as pointed out
> > by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
> > maintained for THP, this catches HWPoison pages in any high-order
> > folio, including dissolved HugeTLB folios.
> >
> > If any HWPoison page is found, then after all checks and
> > preparations in __free_pages_prepare() succeed, take a shortcut to
> > the newly introduced free_has_hwpoisoned(), which only frees the
> > healthy pages and excludes the HWPoison ones. __free_pages_prepare()
> > then returns false so that its callers don't free the folio again.
> >
> > free_has_hwpoisoned() iterates through the pages of the folio to
> > identify contiguous ranges of healthy pages. It uses
> > free_prepared_contig_range() to decompose each healthy range into
> > the largest possible chunks of different orders, which are then
> > freed via __free_frozen_pages(). Knowing the number of HWPoison
> > pages from __free_pages_prepare(), it stops scanning once all of
> > them are found, and frees the remaining pages without scanning them.
> >
> > Sanitizing pages at free time (e.g. page poisoning and init_on_free)
> > may write to page contents, which must be avoided for HWPoison
> > pages. So factor it out of __free_pages_prepare() into
> > free_pages_sanitize(), and skip it for a folio that has HWPoison
> > pages. Instead, free_has_hwpoisoned() passes the new FPI_SANITIZE
> > flag to free_prepared_contig_range(), which then sanitizes each
> > healthy chunk right before freeing it.
> >
> > Each excluded HWPoison page is treated like a page that
> > memory_failure() takes off buddy allocator: it is marked
> > PageHWPoisonTakenOff and holds a refcount of 1. Its alloc tag
> > reference is also cleared, as is done for an order-0 HWPoison page
> > in __free_pages_prepare(). This allows unpoison_memory() to put it
> > back to buddy allocator via put_page_back_buddy() instead of leaking
> > it.
> >
> > As a result, memory_failure() no longer needs to take HWPoison pages
> > off buddy allocator after dissolving a HugeTLB folio. For a free
> > HugeTLB folio, or an anonymous one that becomes free after being
> > unmapped, try_memory_failure_hugetlb() and me_huge_page() call
> > __page_handle_poison(), which disables pcplists, dissolves the folio
> > and then calls take_page_off_buddy(). Since the raw HWPoison page
> > never reaches buddy allocator now, take_page_off_buddy() would fail,
> > and memory_failure() would report MF_FAILED.
> >
> > So add __hugepage_handle_poison() for these two callers. It dissolves
> > the folio and then checks whether the raw HWPoison page has been
> > isolated, i.e. is HWPoisonTakenOff. It doesn't test any HugeTLB
> > flags, because the folio may have already been freed, e.g. by
> > folio_put() in me_huge_page() if it was a surplus folio, or by a
> > concurrent dissolve. If the folio's raw_hwp_list is unreliable,
> > __update_and_free_hugetlb_folio() leaks the folio and the raw
> > HWPoison page is not isolated, so memory_failure() still reports
> > MF_FAILED. As free_has_hwpoisoned() already holds a refcount on
> > each isolated page, the callers no longer page_ref_inc() it. Soft
> > offline keeps using __page_handle_poison(), because it marks a page
> > HWPoison only after taking it off buddy allocator.
> >
> > free_has_hwpoisoned() has linear time complexity wrt the number of
> > pages in the folio; the worst case is when the last page of the
> > folio is HWPoison. While the power-of-two decomposition keeps the
> > number of calls to buddy allocator small, the linear scan of pages
> > to identify PageHWPoison() defines the overall time complexity. For
> > a 1G hugepage having 8 HWPoison pages and if the last page is HWPoison,
> > free_has_hwpoisoned() takes in worst case 15x the time free_one_page()
> > takes for a healthy 1G hugepage, measured on a system having 56 Intel
> > Skylake physical cores. The cost is nontrivial but far from triggering
> > soft lockup, and fair for handling exceptional hardware memory errors.
> >
> > This commit message text was reworded with an AI assistant, then
> > reviewed and edited by me. The code changes are my own, but they
> > are reviewed by the AI assistant.
> >
> > [1] https://lore.kernel.org/linux-mm/1460711275-1130-15-git-send-email-=
mgorman@techsingularity.net
> > [2] https://lore.kernel.org/linux-mm/1460711275-1130-16-git-send-email-=
mgorman@techsingularity.net
> > [3] https://lore.kernel.org/all/20230216095131.17336-1-vbabka@suse.cz
> > [4] https://lore.kernel.org/linux-mm/8e48c288-2183-4d58-b69d-5f78344b5d=
a5@kernel.org
> >
> > Assisted-by: Antigravity:claude-opus-5-5
> > Signed-off-by: Jiaqi Yan <jiaqiyan@google.com>
>
> Thanks for update. Some questions below.

Thanks for your review, Miaohe!

>
> > ---
> >  mm/internal.h       |   3 +
> >  mm/memory-failure.c |  52 +++++++++-----
> >  mm/page_alloc.c     | 170 +++++++++++++++++++++++++++++++++++++-------
> >  3 files changed, 183 insertions(+), 42 deletions(-)
> >
> > diff --git a/mm/internal.h b/mm/internal.h
> > index 9b8864a8540a..3ccbf7e4439a 100644
> > --- a/mm/internal.h
> > +++ b/mm/internal.h
> > @@ -1195,6 +1195,9 @@ static inline int unmap_poisoned_folio(struct fol=
io *folio, unsigned long pfn, b
> >  {
> >       return -EBUSY;
> >  }
> > +
> > +static inline void SetPageHWPoisonTakenOff(struct page *page)
> > +{
> > +}
> >  #endif
> >
> >  extern unsigned long  __must_check vm_mmap_pgoff(struct file *, unsign=
ed long,
> > diff --git a/mm/memory-failure.c b/mm/memory-failure.c
> > index b215312f261b..b456e0996ecd 100644
> > --- a/mm/memory-failure.c
> > +++ b/mm/memory-failure.c
> > @@ -214,7 +214,40 @@ static struct rb_root_cached pfn_space_itree =3D R=
B_ROOT_CACHED;
> >
> >  static DEFINE_MUTEX(pfn_space_lock);
> >
> > +static inline bool PageHWPoisonTakenOff(struct page *page)
> > +{
> > +     return PageHWPoison(page) && page_private(page) =3D=3D MAGIC_HWPO=
ISON;
> > +}
> > +
> > +/*
> > + * Only for a HugeTLB page being handled by memory_failure().
> > + * Unlike soft_offline_page(), no HWPoison subpage makes it into
> > + * buddy allocator when the folio is freed, so take_page_off_buddy()
> > + * is unnecessary.
> > + *
> > + * Return values:
> > + *   1:   the folio is dissolved and the page is isolated with
> > + *        HWPoisonTakenOff and refcount=3D1. Caller must not take
> > + *        another refcount.
> > + *   0:   the folio is dissolved but the page is not isolated,
> > + *        e.g. the folio's raw_hwp_list is unreliable.
>
> If folio's raw_hwp_list is unreliable, I think it cannot be dissolved. So
> above comment confused me.

Ah I think "dissolve" is ambiguous and confusing here. For
raw_hwp_unreliable folio, dissolve_free_hugetlb_folio() does return 0
and deemed "success"; however, nothing went to buddy due to
raw_hwp_unreliable. How about I say: "the folio has left the HugeTLB
pool but the page is not isolated."

BTW, I am working on a change to free_huge_folio(), which can remove
__hugepage_handle_poison() entirely. See
https://lore.kernel.org/linux-mm/CACw3F53Q-h0jHH_JChMqojp6R_Zwx4DuD_Mte3Ve5=
CWc=3D01Z8A@mail.gmail.com.


>
> > + *   < 0: failed to dissolve folio.
> > + */
> > +static int __hugepage_handle_poison(struct page *page)
>
> ...
>
> > +/*
> > + * Returns
> > + * - true: checks and preparations all good, caller can proceed freein=
g.
> > + * - false: do not proceed freeing for one of the following reasons:
> > + *   1. Some check failed so it is not safe to proceed freeing.
> > + *   2. A compound page has some HWPoison pages. The healthy pages
> > + *      are already safely freed, and the HWPoison ones isolated.
> > + */
> >  static __always_inline bool __free_pages_prepare(struct page *page,
> >               unsigned int order, fpi_t fpi_flags)
> >  {
> >       int bad =3D 0;
> > -     bool skip_kasan_poison =3D should_skip_kasan_poison(page);
> > -     bool init =3D want_init_on_free();
> >       bool compound =3D PageCompound(page);
> >       struct folio *folio =3D page_folio(page);
> > +     unsigned int num_hwpoisoned =3D 0;
> >
> >       if (fpi_flags & FPI_PREPARED)
> >               return true;
> > @@ -1376,6 +1437,7 @@ static __always_inline bool __free_pages_prepare(=
struct page *page,
> >                       folio->_nr_pages =3D 0;
> >  #endif
> >               }
> > +             num_hwpoisoned +=3D PageHWPoison(page);
> >               for (i =3D 1; i < (1 << order); i++) {
> >                       struct page *tail_page =3D page + i;
> >
> > @@ -1394,6 +1456,7 @@ static __always_inline bool __free_pages_prepare(=
struct page *page,
> >                               }
> >                       }
> >                       tail_page->flags.f &=3D ~PAGE_FLAGS_CHECK_AT_PREP=
;
> > +                     num_hwpoisoned +=3D PageHWPoison(tail_page);
> >               }
> >       }
> >       if (folio_test_anon(folio)) {
> > @@ -1425,34 +1488,20 @@ static __always_inline bool __free_pages_prepar=
e(struct page *page,
> >                                          PAGE_SIZE << order);
> >       }
> >
> > -     kernel_poison_pages(page, 1 << order);
> > -
> >       /*
> > -      * As memory initialization might be integrated into KASAN,
> > -      * KASAN poisoning and memory initialization code must be
> > -      * kept together to avoid discrepancies in behavior.
> > +      * After breaking down compound page and dealing with page metada=
ta
> > +      * (e.g. page owner and page alloc tags), take a shortcut if this
> > +      * was a compound page containing certain HWPoison subpages.
> >        *
> > -      * With hardware tag-based KASAN, memory tags must be set before =
the
> > -      * page becomes unavailable via debug_pagealloc or arch_free_page=
.
> > +      * Pass FPI_SANITIZE to only free_pages_sanitize() healthy pages.
> >        */
> > -     if (!skip_kasan_poison) {
> > -             kasan_poison_pages(page, order, init);
> > -
> > -             /* Memory is already initialized if KASAN did it internal=
ly. */
> > -             if (kasan_has_integrated_init())
> > -                     init =3D false;
> > +     if (unlikely(num_hwpoisoned)) {
> > +             free_has_hwpoisoned(page, order, num_hwpoisoned,
> > +                                 fpi_flags | FPI_SANITIZE);
> > +             return false;
>
> There is free_page_is_bad check above this:
>         if (is_check_pages_enabled()) {
>                 if (free_page_is_bad(page))
>                         bad++;
>                 if (bad)
>                         return false;
>         }
>
> It can return early if bad is true. In this case, free_has_hwpoisoned can=
not handle
> the hwpoisoned subpages. Is this expected behavior?

Yes, that is expected and safe: the whole folio is leaked if any bad
check fails; neither healthy nor HWPoison page reaches buddy.

>
> >       }
> > -     if (init)
> > -             clear_highpages_kasan_tagged(page, 1 << order);
> > -
> > -     /*
> > -      * arch_free_page() can make the page's contents inaccessible.  s=
390
> > -      * does this.  So nothing which can access the page's contents sh=
ould
> > -      * happen after this.
> > -      */
> > -     arch_free_page(page, order);
> >
> > -     debug_pagealloc_unmap_pages(page, 1 << order);
> > +     free_pages_sanitize(page, order);
> >
> >       return true;
> >  }
> > @@ -7059,7 +7108,14 @@ static void free_prepared_contig_range(struct pa=
ge *page,
> >               /*
> >                * Free the chunk as a single block. Our caller has alrea=
dy
> >                * called free_pages_prepare() for each order-0 page.
> > +              *
> > +              * If the original compound page has HWPoison page,
> > +              * free_pages_prepare() has to skip sanitize at that time=
,
> > +              * but now it is good time to do that.
> >                */
> > +             if (fpi_flags & FPI_SANITIZE)
> > +                     free_pages_sanitize(page, order);
> > +
> >               __free_frozen_pages(page, order, fpi_flags | FPI_PREPARED=
);
> >
> >               pfn +=3D 1UL << order;
> > @@ -7141,6 +7197,69 @@ void __free_contig_range(unsigned long pfn, unsi=
gned long nr_pages)
> >       __free_contig_range_common(pfn, nr_pages, /* is_frozen=3D */ fals=
e);
> >  }
> >
> > +/*
> > + * Given some contiguous pages that have num_hwpoisoned HWPoison page(=
s),
> > + * free only the healthy ones.
> > + *
> > + * Used at the end of __free_pages_prepare(). Even if having HWPoison =
pages,
> > + * breaking down compound page and clearing metadata (e.g. page owner,=
 alloc
> > + * tag) can be done together during __free_pages_prepare(), which simp=
lifies
> > + * the splitting here: unlike __split_unmapped_folio(), there is no ne=
ed to
> > + * turn split pages into a compound page or to carry metadata.
> > + *
> > + * It scans every raw page of the compound page and causes nontrivial =
overhead.
> > + * So only use this when the compound page contains HWPoison page(s).
> > + *
> > + * This implementation needs rework in memdesc world.
> > + */
> > +static void free_has_hwpoisoned(struct page *page, unsigned int order,
> > +                             unsigned int num_hwpoisoned,
> > +                             fpi_t fpi_flags)
>
> There are codes for order =3D 0 in __free_pages_prepare:
>
>         if (unlikely(PageHWPoison(page)) && !order) {
>                 /* Do not let hwpoison pages hit pcplists/buddy */
>                 reset_page_owner(page, order);
>                 page_table_check_free(page, order);
>                 pgalloc_tag_sub(page, 1 << order);
>
>                 /*
>                  * The page is isolated and accounted for.
>                  * Mark the codetag as empty to avoid accounting error
>                  * when the page is freed by unpoison_memory().
>                  */
>                 clear_page_tag_ref(page);
>                 return false;
>         }
>
> Can free_has_hwpoisoned also handle order=3D0 pages? This way, the hwpois=
on-related handling code
> can be centralized here.

Yes, free_has_hwpoisoned() can handle a 0-order page. I can do this in
a separate commit, not folded into this commit, because once we leave
free_has_hwpoisoned() to handle the 0-order page, its end state will
be refcount=3D=3D1 and HWPoisonTakenOff. This is a behavior change from
today's: refcount=3D=3D0 and no HWPoisonTakenOff.

The end state matters to unpoison_memory(). Today unpoison_memory()
only calls folio_test_clear_hwpoison() as the page's refcount is 0. So
after unpoison the page is not freed to buddy. In comparison I think
the new end state is better: after handled by free_has_hwpoisoned(),
__get_unpoison_page() sees PageHWPoisonTakenOff so unpoison_memory()
calls put_page_back_buddy() to free it to buddy.

>
> > +{
> > +     unsigned long curr =3D page_to_pfn(page);
> > +     unsigned long end_pfn =3D curr + (1UL << order);
> > +     unsigned long next;
> > +     struct page *hwpoisoned;
> > +
> > +     while (curr < end_pfn) {
> > +             if (!num_hwpoisoned) {
> > +                     /* No more HWPoison page in [curr, end_pfn) */
> > +                     free_prepared_contig_range(pfn_to_page(curr),
> > +                                                end_pfn - curr, fpi_fl=
ags);
> > +                     break;
> > +             }
> > +
> > +             next =3D curr;
> > +             while (next < end_pfn && !PageHWPoison(pfn_to_page(next))=
)
> > +                     ++next;
> > +
> > +             if (next !=3D end_pfn) {
>
> We reach here with num_hwpoisoned !=3D 0. So next can not be equal to end=
_pfn?

Yes, we can take the block out of "if (next !=3D end_pfn)" and remove
"if (next =3D=3D end_pfn) break" too.

One thing I want to add: unpoison_memory() on a page whose refcount is
0 (its ghp =3D=3D 0 path) does TestClearPageHWPoison() without any lock
the free path holds. If that races with the free, the scan runs to
end_pfn. So I'd like to make it visible by:

    if (WARN_ON_ONCE(next =3D=3D end_pfn))
        break;

>
> > +                     hwpoisoned =3D pfn_to_page(next);
> > +                     /*
> > +                      * Avoid accounting error when the page is freed
> > +                      * by unpoison_memory().
> > +                      */
> > +                     clear_page_tag_ref(hwpoisoned);
> > +                     /*
> > +                      * unpoison_memory() will put_page_back_buddy()
> > +                      * for HWPoisonTakenOff pages. Increment refcount
> > +                      * to avoid VM_BUG() from put_page_testzero().
> > +                      */
> > +                     page_ref_inc(hwpoisoned);
> > +                     SetPageHWPoisonTakenOff(hwpoisoned);
> > +                     --num_hwpoisoned;
> > +             }
> > +
> > +             free_prepared_contig_range(pfn_to_page(curr), next - curr=
,
> > +                                        fpi_flags);
> > +
> > +             if (next =3D=3D end_pfn)
>
> Ditto.
>
> Thanks.
> .
