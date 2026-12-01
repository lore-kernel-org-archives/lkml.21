Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149736;
	b=uDjlBBDjLuq7wwIgAkzKKcdw/eTo9iT6McpWDCPKiT9EyA4WDqSV6r/OJZI8nUV2pB7k
	 Md11u8Q5FEvoeKqrqNyH9ZGri52Zro5/3sswUd7mNCRpqTS6mkJAbzRXgVymMXMUE3Gu/
	 wSLAwAPgQUK9NKE/IGhBOEtflBgZhne4uELRBtJgEdTO0aen9soYYn3uJs8ub83Icw46b
	 nAEkhUIibgj/1wCv9A9gl+wJ6aXxfIaVCSkLplNoswKEdVBtu28Er1TOBchqTmVS4n5Bk
	 L1wTyE20J99Giifnirpl/0XJV6QyEsoHr3fts9HbZYKiDHGE++dJe8IqqpXBQU0IYZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
	b=zyuQbvGVXlybY+I1eAmakG0KeGbGrdnNBDshqfXUCQ8QPMmMTafT4NfLXTKmkUErI6GG
	 X6nPZLnCbtfU1+KaMSTXgdJ35qv3CB5i1/5IQV9RnedgNS1XIRQOpGmo8zbr5FwNuolg3
	 fj1ik3GwA69EBAIH+YQPKouAfeK35jzbrTfFqJH9Yk6QeqUmnbsLUVydQUlO+epTnrXQ0
	 73SJ3VvlvDD6flq3BeSt/Af5noD/Tl8g9/v7H17Kq7ypgMNRdnCsJRbIc1SZyqUGY/l2f
	 4kMEK5shxiqvUzWRa8eOa9+mz5Vu0wWkBYqa5VWfixYnNpnIEQTlJ/jqwmbu4B5z4sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBhZF5+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EB7606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EB7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBhZF5+R
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c51373ae637so940198566b.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796149735; cv=none;
        d=google.com; s=arc-20260327;
        b=chAyAmjJV3CMmyKx1lzlz4f44sGiumIcCkBaHhLzT5wE2VxVi14hKnu7OcsZ/P2THR
         pGpwf0y1xfHEhRS9mG5RMIvlKsTWUfBEI4S1b2BhuxJ7xYowxRkddDb9sX1mk/YP4edS
         puEkBN3rWbpXITb65MzvQCxIEOIXCBENhSNwwTEqC6/2U3E2JIR9JwHXvUfpi1+gjHQg
         KMr3QBkmH3WbjJfddIbreysCAisTavAWjB3IXAFkF7AnJfXYBB5ApzK83PRvT58VNFFL
         2rhgwBBvoXVcDms8RG8a/a0I9Wa6mDwqwvXKYBc317wwoVaRnaDMnL1K1fI8dWkcWBWm
         wxUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        fh=3ULcAXb3xs1Iml1aB/TSrwse32tTci6ce902WCj5iJg=;
        b=h+AT6SQbEr8P9yyxQaDRgf+V4x1yNcIQ4oaKB2DSbTZDc33poJzTmHDEY60IDBszFE
         AvX2CPXsiPb1R9PG+zBO2PCUBefE3tE9UQbmAjOxU7x6Fjcab/+/FVvs3W5x6XFwjFxe
         kRoVwdH6GxzOJbWgeIA82Ia/uGfr16viiHQjeLIO9Dugya2erruUHWWqfDy157p0pLVn
         OR0JJmqZwqH3jTia99Y8UkyxrZs8nRHERH0GBGw/y3F6BBx7GwBy3Egk/tzfjXyGPZB5
         NP+cYyQqgxPX1tvMYB06WDTeDe1iocxQCWNj4jIQYiomiXttPFJDtsmfHAnSmv+jv+O0
         DTSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149735; x=1796754535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=QBhZF5+RpDYoY6LjFMGBekJlWqVybiMAe3yXxCVBE24l36boIBinrGkCMYEfzHwjeE
         JYtEHjZrXRk6/YPG1K2lPbDmQvAxH8fwD+5aBi4kN9HOQVHkMPdSCJVbAyV2I66gtsS5
         LAPNLQVEM3yP/B+RSZ1Homzz7ZIu0PDGX1MQQUSL1AIBj0iZlrXxX7HHozOkvQmYfvQ+
         LjH8PU5hAcP4qyMVRizKCIBiUK5eK81urNMken1VQ6fPIBJIPhXCeWk8SFEQzyV63ojf
         09OeIlCalcmMIrUkJ8HxIiJ0rgMda6q2g//rPOq3Im8r06OaH159zYKcnhoNGf7sELQi
         LS3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149735; x=1796754535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZ6YW2kPyxM/tgiK9VQBbM9VBGVkPrAmGG/LAidDQ/8=;
        b=fiEn+rJa4tvLFI0HsIP/jfdM0pIh1gsFLmcjQICB5uFFK0vYmypqE1AiqxU7gkjo40
         03rm4y7TS9msHrdvUlvvqaDZBWG9WxPwYOEnoaiR/pf1XM6NF+zff3EbVj3iHbV+3pTh
         iE+mEtPhO2YRp6qJjqEzA7z8hunUJVh74farzZj3/KwL9C/oOJ/uZL72JNmK6K+GrYte
         JZwe+4fRz3q5nxsxHNgPSR6n3Hyjp4LflHl2NHXIfbQAJuYSDk9mVUNRp3DR8MZ043NB
         32NJWNIIQ/UecYaIzHPNXegZNPMyB5G/IByBzMkAY6LYUFxlsV3dDFH/OzBqByiDpAfc
         1Ktg==
X-Forwarded-Encrypted: i=1; AL+hErEoA5uMvm2vgtLlwUaakFqyuZSWxSXCIJ2dN7pBaJGjo9f/EblGkv5mP3L5DYAsZ1EjkN+3IpNOcJ8soNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Krd7i6/BEiFJ0iTQnssX792Bv0cYeos9rqC8FrFJQMjCV2BBE
	diC3Qbn5Eh2/jaZ4lyOdXGuJMJiQbdQqRO899C+m60qutwJ1s+TG3j93FEWF2i3hsZ38rTnPxPn
	2PUog/jzcpuTO7/NtMxGEsXkZMEScDS8=
X-Gm-Gg: AZFdTZfVBJ7KliCdakkh+WG782ZtonGfILoKub0zsOTvhsYawsDV3+DXiK62pSq/8GX
	8sxs3Ha7Yr3r3m+mpmp4H0BNQhY3ecJ15/ySq8Ct2u0oLrfZyQvWRjrb4zQPQagSb7zEhWqsWFi
	uux88i1F3fDX2TsrUNOSg01FNQ1BWpuMBSEKbJNDEpYUP1sMu1xqRA1xJoNbzXwXEw3Znom6lzi
	zsWN9c3rpbcoQ61IwkJHBOpHaj21OaK5M6oiVFmXpPa+WM007qM4GV6BTaqZj90gVxCK8qFi3bF
	ybtriyvbaXSoImi+CDNlKt7wUP7i+v/2R06t/LxiShNvM74+MY2C+cfHVVqtnH1iPxT7/0ywy43
	8UsJYw1oH3R1u4neXqspGyOl2ysdnli7F8eRVh16w/euDXbM/LsExqyukO1c6vRuBakQ7bC4=
X-Received: by 2002:a17:906:1c11:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c513ab38967mr2208813666b.49.1796149734380; Tue, 01 Dec 2026
 10:28:54 -0800 (PST)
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
 <20261124-mglru-fg-v6-14-8ffea39934a6@tencent.com> <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
In-Reply-To: <fe08f69a-0e62-4e4c-b87f-d4f3f9fb2a0b@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Wed, 2 Dec 2026 02:28:17 +0800
X-Gm-Features: Aa3M54pTpAoHfuW6dSgL8Rb2cuZFIL4fUwOgcuHVyD-gV1RVIVWRU_bFaAmHdFM
Message-ID: <CAMgjq7AX66wi8YPqrkqaPQ30YwBoULT6RUEBVY5B+vRLHafSEA@mail.gmail.com>
Subject: Re: [PATCH v6 14/18] mm/madvise: adapt for LRU refs based operations
 for MGLRU
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	damon@lists.linux.dev, linux-doc@vger.kernel.org, Tianyi Chen <hi@tychen.cc>, 
	Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 6:10=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 11/23/26 19:53, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > For the active/inactive LRU, madvise clears PG_referenced so that one m=
ore
> > access is not enough to reactivate a folio, and keeps PG_workingset on =
a
> > folio demoted out of the active list so its refault is still accounted =
as
> > a workingset refault (PSI).
> >
> > MGLRU keeps that history in the folio's refs count instead, which now
> > lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
> > those bits directly corrupts the count. The two hints want different
> > things:
> >
> > - MADV_COLD resets the count in folio_deactivate(), which also requests
> >   deactivation.
> > - MADV_PAGEOUT clears non-workingset refs and caps the rest at
> >   LRU_REFS_WORKINGSET after isolation, before handing the folio to
> >   reclaim_pages(). The hint marks the folio as cold, so the
> >   eviction shadow records the capped count and does not inflate the
> >   eviction/refault counters of the hot tiers that drive aging, while
> >   folios at or above the workingset threshold keep their PSI
> >   classification.
> >
> > PG_young is cleared for both LRUs as before, so the referenced walk doe=
s
> > not count stale history as a recent access.
> >
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > Signed-off-by: Kairui Song <kasong@tencent.com>
> > ---
> >  mm/madvise.c | 54 ++++++++++++++++++++++++++++++++++++++++------------=
--
> >  1 file changed, 40 insertions(+), 14 deletions(-)
> >
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index a36cfe98dd81..7e562e78d52a 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -360,6 +360,42 @@ static inline int madvise_folio_pte_batch(unsigned=
 long addr, unsigned long end,
> >                                    FPB_MERGE_YOUNG_DIRTY);
> >  }
> >
> > +static void madvise_cold_prep_folio(struct folio *folio)
> > +{
> > +     /*
> > +      * VM couldn't reclaim the folio unless we clear PG_young.
> > +      * As a side effect, idle-page tracking loses recent referenced h=
istory.
> > +      */
> > +     folio_test_clear_young(folio);
> > +
> > +     /*
> > +      * For the active/inactive LRU, a folio demoted out of the active
> > +      * list should have PG_workingset so its refault is still account=
ed
> > +      * as a workingset refault, and the referenced bit always needs t=
o
> > +      * be cleared even for inactive folios. For MGLRU, MADV_COLD clea=
rs
> > +      * refs in folio_deactivate(); MADV_PAGEOUT handles refs after is=
olation.
> > +      */
> > +     if (!lru_gen_enabled()) {
> > +             folio_clear_lru_refs(folio);
> > +             if (folio_test_active(folio))
> > +                     folio_set_workingset(folio);
> > +     }
> > +}
>
> These are all not things that madvise.c should have to worry about. Can w=
e have
> some call into folio/reclaim code that will take care of this?

I tried many times on this and found it's increadibly hard to do so
without changing the behavior of CLRU globally, as the whole if
(folio_test_active(folio)) then folio_set_workingset(folio) here is
actually a "workaround" for CLRU, and we have two LRU...

I managed to reduce the code left in madvise here a little bit,
though. I think we can clean this part further, later. It will be part
of the work to better seperate CLRU with MGLRU, or making MGLRU the
default one.
