Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796998749;
	b=LJ/nbMrpw7jaMJ7aGN6ILIj5t5AWhtcuG2st9ne+TLUfE42x6CvKFtcRZm2SlZF5iQBF
	 zrZvQELxRpKTVCHlkSxcFuJdq78PEW/mNRaZ5kAb0CIzWemEPaRvaY1kzcUSBuAHtmD9f
	 igcsaHCkbY9+O+Q7irAO4GerMmkCWA4rbiX2SvWMnRWlTu6ZdIcNKLdcZ+IEEPwd9lNdF
	 LHr5AMi2qpfFT4AOD0ew/E++FXsV9Yk4U6Gsc8Dit8+jgUKlv1K5BbnfzYMZPHbxi9jj0
	 qcG16N0mARhFcacsyj8+7fUIdT+9j1UUrixHCnJN+xZs//WiFoi6l0qVchf+ph3mO+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=/MuD4REIjQm9awGeXoA/zlfp7RytdpjaSnTZcdoLkd8=;
	b=jGtbVX78cCmFj4+k3hvSmwDhIID1+US+8nh8a2sMZkUVMEfD5gG6eBJm5F+VjIpSqJ2x
	 bmEpS7SJoSrul4ML+/vbWPZenEmXr7f15jafqBb/8rSoV7UGPQR67Xb49cuIjRM47QGAL
	 V+IAmQBgylnoPk01dBAzEKngv5SWdACDX5DnRf6EBu6vUTzbDf8FtAFcKg4pbF4/k07jP
	 icebGQyG8trlrMOoiJFMmW55e3tkHBGxn/Ij9GsvXDSeLLx2J0DHDi9YnT/n6frQHJ+n3
	 XmlL89r3VNs9fN2Z523O3Q29+g+PVhz0K87aqWwU8FR5gmvS+5g/i7/QH3R2PrTdDyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GMhSxG5Z;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB5A606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB5A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GMhSxG5Z
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BB8oXSW408434
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:19:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=/MuD4REIjQm9awGeXoA/zlfp7RytdpjaSnTZc
	doLkd8=; b=GMhSxG5ZuEJADiR6YM7jJv6uHygcqnPvNbOm8pw/0gTEN1riOXINB
	7rrIGfP/jzIIV/AanIu1o17pbqxdiqvk7YJx9JwE8V6XEtiIOpI2Gh2tvWW/R0lw
	SJ1XHwwZY7BsKUWuXIpGDJS1VGvgvsHghEfPU2ioizDpQYFUsWA3wiNkh5CawMa+
	kOY0K5I+eTlUTc88M9vbc75aQhKWrU88Nm6lyp3zD0EXgv/iwIeTS/MWQcq5vOVD
	GArv9hxoA3OIwf9mdrRRolhxxaiXamZw7vkwm2S/Z0jRQ1I53F/A3VV8S8ZNrhBw
	N8TcMp/Lc9Ap5rZy6Jylpt7pFZ0OAS5DA==
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jfm25tvtp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:19:07 -0800 (PST)
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c556c467cd2so133500666b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:19:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998746; cv=none;
        d=google.com; s=arc-20260327;
        b=loFX0GovqfEmbxTmDO/W68MFZnYJINUm8mvD55UHSd1iD7m72wDQqH/nTdTX/5Qxr6
         RuT+tKNUkdcWyZCskTViypBXZHbTBPxUhhxPD18AMbKzucLALgvHxqxrlLObRSex4Xfv
         kS0Y4sH3mde8bk3WNKx4pd9R3P/qD2BzqpB3lfqXneHp5OJgdqLhd+Hlon5xfW6F6wVI
         d7vLrWbWE3sk/WcXwjPcniDW08d3QqWomk9Q82LVPPNX6J43g/CD6FeMgh4OP/eazWsj
         hZIpnm4TI9J9t7MQ8M/bWVrI4pwciKjNWYqtI1kY/olxu4zEy35kybji8gw4LlsaqsLw
         QY8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=1kwMYyisTDPbQdsJZah5Zdywv651Lb7oFbZ+GawYiiQ=;
        fh=fb2Y2hVLeIJt+kZZEHbu6/WYpxbph6SprDHVaXF6JiM=;
        b=Yli+zH8rxc9qkOX0JHGS5F50ZqEOfQ/MDW9JELkj1KFXSAKiLH7lUzVW2Ukja/59w/
         C8YfcmM0+TxK5TxqaZKhI9H4iMdDrlz1phxCm5Zf+PIowemfH4+zF545bq7locO+6CIO
         gFggOyf2Hl9vgohCbKmcdWv+ddIKvhWAwZjhJMM9JPvkkjrhaD1eavfFpjcTuWPhwlKW
         pWuikEjD/ezHuI6O5SExV+ZgeDC1uV4/DBpWvkJkCEo6lPdxtJ5IkKJKfjEy/DCy4zB/
         oFTUQK6Sl7Z9hzdLgrXJRAcjbANf08vw9VZ5X2CP9QB8PxoALQ0Ohj6wsRsIFZany4To
         OPHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998746; x=1797603546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kwMYyisTDPbQdsJZah5Zdywv651Lb7oFbZ+GawYiiQ=;
        b=u0CUfcGMt9flCCF3Ij9k40wmq26WwLnmbIOy7zTOl2RMe9SXbPGGhz3UNmh95sr8V5
         AVAt1lBotyRpRO0VK9f1iFq5zNufsDOLBLd8X2s0KwjbQ0rsKitihZ43jqlDymFH9dbV
         JASzjdNQY/hgQA7tUoujJEOdzxr729FEWuZ+keCJGA3mZX9nz0dEGoBpHrlgUz8Z+0Of
         nY08bsx6ZkHD8BhulvmCOZtZ6JY39vh8DBeKOlTB8SEwpU2cEhy4QiUpgyI3yROjk9Hw
         hJda83cXQGozVEhVWbpj8Zwg2QPYrF2k9UuH0rZ9d8G4Af9A8WGylyNu1Q2/PrfBZz7g
         ya0A==
X-Forwarded-Encrypted: i=1; AL+hErGHX1LNsrcnyDSttoAzuZO7SfxF9e3KWo92MLL7BjI9l6eZgeei71Ci7FHg/h6T0JjDrPTzm7CH5P+RrrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZx83DhzDjVNxzJWowSeeOPhANfGYELT5RJmgm/IiZaTcyBzxZ
	lVjagk29vXzOY0ETuiKSwdeeTVkalCx7r04ty0I/OefN/K31kdK7UHjNeXYFmb/Z6na7s8AqHyu
	G4KhnJXnojr2e7yHcZdzECvVNQ0sS/CHm4yWDIWzJjYI94GZtES+Y0biiFN+RNsiDBPf/JABk4p
	rvnMKGNtTTQ60avBBKScD+Lg3HvffElh1ASkBkiyw=
X-Gm-Gg: AZFdTZdFMvlkulbaZ+7ahsZjoB351dZRYQQtAKZePkoqvi9MUR4cmcxU7u20DeLIVLj
	+5Z7i3VkxhfCqyBnrNfLqbqVqyOEh1t4LaqU3UExiJJiuIWmRfOxHB7xcTgQoG54MraFfm+6EvL
	vBDVCeMk8JJroB8SmipGTsJEBkvTnCbjkEl3SZB0Kcux1QkbY099xsYKebZkMcZeACQdID1eAKt
	GyxchzDeC21Ga9S+g==
X-Received: by 2002:a05:6402:2347:b0:6bc:a422:faa5 with SMTP id 4fb4d7f45d1cf-6c16d556ed7mr1973210a12.42.1796998745829;
        Fri, 11 Dec 2026 06:19:05 -0800 (PST)
X-Received: by 2002:a05:6402:2347:b0:6bc:a422:faa5 with SMTP id
 4fb4d7f45d1cf-6c16d556ed7mr1973173a12.42.1796998745309; Fri, 11 Dec 2026
 06:19:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr>
In-Reply-To: <20261201175729.790028-1-alex@ghiti.fr>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Fri, 11 Dec 2026 15:18:53 +0100
X-Gm-Features: Aa3M54qYVISvu2qTlbiXc-7ZmnHsKG_etKiBdlFR0wChhjT8JJ_JRjHGD5FMbvk
Message-ID: <CAEmasaVh8R2MW2Wm_xJWU5Obj5nANms8KcgED_0gZGKPtVzJsQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
        Nhat Pham <nphamcs@gmail.com>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Kemeng Shi <shikemeng@huaweicloud.com>,
        Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
        Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Axel Rasmussen <axelrasmussen@google.com>,
        Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5VYMhSn0MV5Z
 x0CQZYFH3voSGqlRd/OvIuHK1gwO9X1lfYSgH2TImrRp19mOurc5aIflmI6hlszNwFr4sYAjdEZ
 95NOeRJdcH6lgvASAfw02ZykHJLQ0hqqzCA9UbYYtnosS6vI6cEWkTvOY7nQRqrFulgq6FEllzP
 1rws+kRn3kfvpPVOeZz3nWigvMp0QT9Oo6Ylsztc5y4IXTEbJx+SPrrPSE9g4CP10gvl+7MJgtr
 rX+JMvphoseun3YrmPr4erN4T8J1j3MayI7XhNTY72HAhzDf/j3Oyhr1z1JJ0yNSBiIbAc6XVrQ
 2D64OduVCULs+fAS3tYk1GBu9rPmIpmXGXlg3swka35dDj8ni747uKtybL9Q1RueWeqIHIhIDCf
 Ad+0hfnplTIajBjbpLutBSmNtV/h5kr7zabdtr1sNGcMUmQOCQGAObDRSJvzCSv/06ES1m1B8jj
 TTfprnrLjYFRckVrABA==
X-Proofpoint-ORIG-GUID: UtCzbmk9iCduW0_5JAb3N92UxAJCaODE
X-Authority-Analysis: v=2.4 cv=WN3qzXsR c=1 sm=1 tr=0 ts=6b1c065b cx=c_pps
 a=edIAN7ErZTGbxav20d8A7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=pxH8_QAg_2qbHa2zJ_gA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: UtCzbmk9iCduW0_5JAb3N92UxAJCaODE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXw0tNRkQ83jeJ
 G6DSjDB9LBTejw/IybttluaTfbXbz86EFLvwHgIg1c0myQjaU851y7PwM7JhUZ8fP1MF7EHHX7E
 /im8alyzG6gTszNrDTDrTcDrSV7Jodw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01

Hi all,

So I have just sent an RFC [1] for folio->index on which I have spent
a reasonable amount of time, probably not perfect but good to know how
much code that represents and what are the gaps of this solution.

@Chris Li I started with this solution because it sounds clean and
short, but I will revisit your idea if this one isn't deemed
reasonable.

Thanks,

Alex

[1] https://lore.kernel.org/linux-mm/20261211141555.1093608-1-alex@ghiti.fr=
/T/#m51e71538437de2911509410c94c7841cf625077e

On Tue, Dec 1, 2026 at 6:57=E2=80=AFPM Alexandre Ghiti <alex@ghiti.fr> wrot=
e:
>
> >
> When an anonymous folio is reclaimed, workingset_eviction() stores a
> "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> can be recognised as a refault and, if the refault distance is short
> enough, the page can be re-activated. This is how anon workingset/refault
> detection has worked since commit aae466b0052e ("mm/swap: implement
> workingset detection for anonymous LRU").
>
> zswap writeback breaks this in two independent ways:
>
>   - Over-count at writeback: the shrinker allocates a buffer folio in the
>     swap cache, and the allocation path counts that folio as a refault.
>
>   - Lost eviction cookie at reclaim: adding the buffer to the swap cache
>     overwrites the slot's shadow, so the original cookie is lost; when the
>     buffer folio is finally reclaimed a fresh, inaccurate cookie is minted
>     in its place.
>
> This series preserves the shadow within zswap itself, without any new
> swap-table or swap-slot state. At writeback, instead of erasing the freed
> zswap entry, the captured shadow is parked in the zswap tree in its place,
> so it outlives the writeback buffer folio.
>
> Finally, the refault evaluation is moved out of the swap-cache allocator
> into the swap-in callers, so allocating the writeback buffer is no longer
> miscounted as a refault.
>
> Results
> -------
>
> Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup sized
> so the dataset and InnoDB buffer pool both overcommit it, with the zswap
> shrinker on so entries are continuously written back to an NVMe swap
> device (classic LRU; MGLRU off). Anon workingset counters over each run,
> baseline vs this series, mean +/- stddev over 6 and 8 runs (runs where
> mysqld aborted, which happened on both kernels, are left out):
>
>   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M   -29%
>   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M   -71%
>   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k   -79%
>
> Normalised per transaction, the reduction is -34%/-73%/-80%, while the
> swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so the
> reduction is not from doing less work. The run-to-run variance of these
> counters drops as well.
>
> Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- 94,
> within the run-to-run variance.
>
> Changes in v5:
> - Patch 1 of v4 ("mm: swap: move LRU insertion out of the swap cache
>   allocator") landed with the zswap writeback dropbehind series and is
>   dropped.
> - Rebased on mm-new, which has zswap writeback dropbehind: the writeback
>   buffer is no longer put on the LRU, and it is freed when its writeback
>   completes.
> - Sashiko found that a refaulted writeback buffer was not activated with
>   MGLRU. A swap-in now takes the buffer over from its writeback completion
>   and adds it to the LRU itself, and the completion drains its LRU batch
>   after putting a buffer back, so that it can be activated. The drain is
>   rare: 2 out of 48.8M writebacks over 16 runs of MariaDB sysbench and
>   kernel builds on NVMe swap.
> - workingset_refault_lru_managed() is introduced in its own patch.
> - zswap_folio_is_writeback_buffer() and zswap_lookup_and_clear_shadows()
>   are renamed zswap_is_writeback_folio() and
>   zswap_get_and_clear_writeback_shadow(), and the swap-in handling of a
>   writeback buffer moves to zswap.c as zswap_swapin_writeback_folio().
> - zswap_is_writeback_folio() now walks a folio's offsets with a
>   single xarray walk rather than one lookup per page.
> - zswap_invalidate() now leaves a parked shadow alone rather than handing
>   it to zswap_entry_free(). A buffer whose write failed is redirtied and
>   stays in the swap cache. If it is all zeroes, which happens for a zero
>   page stored in zswap as part of a large folio, the next reclaim takes
>   the zero-filled path of swap_writeout(), which invalidates the slot.
>
> Changes in v4:
> - Usama pointed out that patch 1's changelog referred to "the next patch"
>   and to the "upcoming" dropbehind series, which does not work for a patch
>   posted in two series. Both references are gone.
> - Kunwu Chan pointed out that mm/swapfile.c still refers to the function
>   by its old name in a comment; patch 1 renames it there too.
> - Usama pointed out that reading the slot's shadow in the swap-in path
>   before allocating races: the allocation can sleep, so another swap-in
>   can install a folio, have it reclaimed and leave a newer shadow behind,
>   and this caller would then win the insertion but refault against the
>   stale snapshot. __swap_cache_alloc_folio() now hands the shadow back
>   from __swap_cache_add_check(), which captures it under ci->lock at the
>   point the displacing insertion succeeds. zswap writeback took the same
>   racy snapshot and now uses the same output.
>
> Changes in v3:
> - David pointed out that the boolean added to workingset_refault() in v2
>   makes the calling code hard to read. The boolean is now internal to
>   mm/workingset.c and the callers use workingset_refault() or
>   workingset_refault_lru_managed(), the same way remove_mapping() and
>   remove_mapping_reclaim() do. The three existing callers are left
>   untouched.
> - zswap_writeback_entry() now restores the shadow into the slot on the
>   error paths taken after the buffer was allocated: the allocation had
>   already overwritten it and nothing was parked yet, so it was lost.
> - Dropped the "if (!shadow) shadow =3D ZSWAP_WRITEBACK_NO_SHADOW" fallbac=
k,
>   which can never be taken: the swap table already marks a swapped out
>   slot with xa_mk_value(0), so swap_cache_get_shadow() never returns NULL
>   for one.
> - Rebased on mm-new.
>
> Changes in v2:
> - Sashiko pointed out that v1 evaluated the refault after folio_add_lru(),
>   which picks the MGLRU generation before PG_workingset is set. Patch 1
>   now moves the LRU insertion out of the swap cache allocator so the
>   refault is evaluated before it, as it was originally.
> - Sashiko also pointed out that a failed writeback redirties the buffer
>   and leaves it in the swap cache with its shadow still parked, so a
>   later zswap_store() on it would hand the parked value to
>   zswap_entry_free(). zswap_store() now bails out for such a folio:
>   writeback already decided that data belongs on disk, so it is written
>   there instead of being compressed again, which also keeps the parked
>   shadow intact until the folio leaves the swap cache.
> - The buffer folio a swap-in consumes is already on the LRU, so the
>   refault there cannot activate it by setting PG_active: that leaves the
>   flag disagreeing with the list the folio is on, which shows up as an
>   mm/memcontrol.c lru_size underflow when it is freed. Such a folio is now
>   activated with folio_activate() instead. One still sitting in a per-CPU
>   batch cannot be moved safely and just misses the activation; a counter
>   on that path measured 0.0007% of the activations over a 10 run test.
>   This is only needed because zswap writeback still puts its buffer on the
>   LRU: once it stops doing so, workingset_refault_lru_managed() has no
>   caller left and can go away.
>
> v1: https://lore.kernel.org/all/20260817144622.137133-1-alex@ghiti.fr/
> v2: https://lore.kernel.org/linux-mm/20260821093606.2231216-1-alex@ghiti.=
fr/
> v3: https://lore.kernel.org/linux-mm/20260825172604.3243589-1-alex@ghiti.=
fr/
> v4: https://lore.kernel.org/linux-mm/20260911092012.92399-1-alex@ghiti.fr/
>
> Alexandre Ghiti (3):
>   mm: swap: refault on swap-in, not in the swap cache allocator
>   mm: workingset: add workingset_refault_lru_managed()
>   mm: zswap: preserve the workingset shadow across writeback
>
>  include/linux/zswap.h |  17 +++++
>  mm/internal.h         |   1 +
>  mm/memory.c           |   2 +
>  mm/shmem.c            |   2 +
>  mm/swap.h             |   3 +-
>  mm/swap_state.c       |  51 +++++++++++--
>  mm/vmscan.c           |   4 +-
>  mm/workingset.c       |  64 +++++++++++++---
>  mm/zswap.c            | 168 ++++++++++++++++++++++++++++++++++++++++--
>  9 files changed, 284 insertions(+), 28 deletions(-)
>
>
> base-commit: fc6d9d5585a0d285bb857d11ef5ac1b972507d08
> --
> 2.53.1-Meta
>
>
