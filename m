Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796203968;
	b=Hwpl5GNp0Ffc6p7ylSS5lYKafzjvBTYlwuNqVWozUUM/lWhHUbI1M9p99bkMmmKc0/mM
	 e31gU+DkXKuxbNtOAM2O5h8Yz9NhrQHpETC2rKyVmyf5YTdRbQDzWZAp6lUN9wS/lHqA4
	 eXgNcJgAgg33j2aXdgvXHXDRdIvz6XEsAh9IAg98W18diTsQxMrUkIkSWdSz9m4y60zI1
	 TROOfOaEvI7mbmmj4XPSTIg+0OTmEHHFj2jCWcskatn2yeA5PDYMmzfgnKLvueJap+MaX
	 bJvGE8p+aEI8PCTcFNninFHSBuJsj50fQtic/u1nwQdgGg8uw9YNB37tZjj1qDELIDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
	b=2CSc21m14MN2qPcfac+np2g/TQ019fAw8CnmhvihCUW/0PlzoPrHrdVQKMzPfLQQQhlv
	 UP/M3BlC7hO5riC+vsWNKKUA3gKRMm7AO9HccLqrNKQgXXoZtCmoLyZXkfO8Rm2eI6jSZ
	 XhgpU0yZKyUjssaH9kyXwKnepUabBwGVWzQmdmzJoPw3Oh3M3eqQTO5Xn3kTVP9JXwjvu
	 oB/F2h1Xpio12aARHs9gdAP6AXaz6LwkUvKy4TRUtWfZ2vmHRC0EqptH+BbTTKUYJXogj
	 eUKiZuzv7LohjeTwLIXC/b4Fho1o7uAQJpWY5SAnE0dEoQedmT/yt5hMFC1S/lK5njw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aO6mmK5f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F243E606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F243E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aO6mmK5f
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so107279905e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:32:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796203966; cv=none;
        d=google.com; s=arc-20260327;
        b=Cz5Lns8a2CN2S/jweOI05O+ecUEb+r4KCInNrTQgUG/1HR/f1I7wpYTFoDvXsHUNXt
         oHB6OfZNnm/l/zZKdjZwRGBGD9/W1uunEELsLUls/rjOj15Wr3U6bU9Ii2nKmByV4xkP
         JJLsU0JjJfExsUIXpFLyNzVoDUeu23PGuUDJNB1ww56uGNpvwXao0JgxfdWUEQSMHcsZ
         rFo0Qr1MP3VYntP66gU75Kx8WucNh7PuXjX67ERNCehAVxrbrdyUo3MsXtyZPuVPzhbs
         p5doDO6FqBc1bvbtjhUnzbLXMNHSd2lfOuSm1xol1dlklMCSjMcHMttxMdB6KkCF9GE1
         c82Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        fh=lMkYxcKfMS/xsbtNrl0JrKAL1EfxxoA4TRSEsXXnKfs=;
        b=RMpl8d1dJcohHsv5nPomQ6R4FNLJI+V2PtTFnaYDIZv+K79sVUwGYZRjodkxzphXWE
         cFMM8pgV1thCNo++yl9hib8aVSLZo6W8u++QTLsUMChs4clo+P3KGC34gNX8AGJQYRh4
         b1CRLT5P64MNNaabvMzoeqKDCWisL3ivlpPX6Tcib7xu22Dhq8zc8gTHd8Kx4tuqO9Wr
         B1zl7aYfK++m9wlt7LGtPntZGt4iBFkj5dolauU8YglBcs+bAFLKKs/RUfDYqvm9N/3J
         ivvEhtPbQ6ideWQMljtGBfl8lu3YZJJyC3UGQDLfsOisPhgVS8w4CvHLvj151P6/DvWg
         5NSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203966; x=1796808766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        b=aO6mmK5f7HyydVt+KLstG1TwnVkcbZsbc646+rfJ5Az4cP40h4SBvfiiFiqLCScQrl
         rqWeHWifCLad0udqZxgriCCyJBPVE/LGsN90diusSWznlJrJ5ZaJUWQTAtb6KOMqw2o4
         idhNAGjlKh2M22TzHzwSYJ5W0KjGbX04fiQi5WXPE4Alfa1V/z0QSuMMajqUzhxURGZI
         fBAJ8KCt+dKZ7ioPYjnLLO+yPwZTQwL7anIHHRgamLLrA7zL97nj3e0ZF8NlrywyWkxB
         60ceqcKRRCoS8e6qjT7qjGHzVv+17oSArmcVnDb+Z5GPMp6m0VVqdhiJvKnJz+GSioDP
         wQhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203966; x=1796808766;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        b=wEKp85K1Fs93Uq156TjfS/WNOzZz2d+pHaZu7/TUAOgK76FRLB8WywzWMpS9tUUkEq
         sed0EV98m5MAzdzNYQOR94kU3aMqcm//4w2nEjUUBb1NlpY/+55M27Z6eujkkE0DMvYt
         AzokGjJQXcwr4lx4S84kpDEOsJdx5W0ZEvymEWfDmKVrxMn9HrF68xz26p2bLic8PeND
         ydeNbQox6vvJ9phbJ3PdU9VdT19I+lP984m4X7N7S8co/fiMSQJRZiFqE5O42sZeRCee
         YItuh1JYPofbcLVE/BburHmAQV2Mxzg6vhwOKbNwvaW1plfd6E/lXiXgWOQPNdiuVAN9
         Ou4Q==
X-Forwarded-Encrypted: i=1; AL+hErE1Qk4sckSRNBL8Qt1372CbOLR9IRy+7nZnv0bct6EPjeKcxz1qaq3MAo8t3GkqjzL2FThWkXDJ85Wj7Go=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rju8vT+jZT9kmI6yjb04lo/DI0EbxXf0fgW+CsaLswNysJb8E
	W0lPUAJEIZJhVBmZMLXUkEqNxY4AjQn0gYipoEAPpCpdEPXGNGXEk/9cN8GxzkKaQOyo9wfC9nd
	ev6vJCztVAjGvqciu5SKVxndz8T1ZlFM=
X-Gm-Gg: AZFdTZfWrps4UtMHoV2nuZGNKDvCZEZEx58oVVqyA38k8lA88VzcEvPePObAsIDiIUG
	w5DXPHDvE8kj8mhOLyY1bpdvm+2F/m6ZfUVfRRf4Yvfc7GLhByYYwnzI399FKtcr6RHQmJw1s3b
	gFVxS0fPgBZTV602MdjmUyS+aIxQ/Clg9xiE6kWa4qeYEU0sHzvTJuWj2pDqzZJOx4ZfrmudD/0
	spyhMqXWlu98fwgHcZkueqw81BUUtdq30i4mGxqkB+T57bw59/pfhFWghelCosNoTbtdobhk4pK
	RbK+6EVI8W6kCv0NQIpMg6sbQMer/IOnM/XSumWDEV3+BhUq5AqMETROcKG+joiN8I9g/X9SpBG
	+oxBLFkMF7fNfRh1+dZotOzJEAyNKEsFP2uPSStexUOFfNrS3dz8U5oAdhMg=
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id
 5b1f17b1804b1-4bb88807d87mr796008335e9.7.1796203966261; Wed, 02 Dec 2026
 01:32:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
In-Reply-To: <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Wed, 2 Dec 2026 17:32:35 +0800
X-Gm-Features: Aa3M54oYpvH9I9hCyRFUrr_iFPvS2VatmYkfmy1-pUd1sL6OBstrytuKA0jpZ-8
Message-ID: <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, catalin.marinas@arm.com, will@kernel.org, 
	urezki@gmail.com, linux-mm@kvack.org, baohua@kernel.org, dev.jain@arm.com, 
	ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org, 
	leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 at 17:13, David Hildenbrand (Arm) <david@kernel.org> wro=
te:
>
> On 11/7/26 14:49, Wen Jiang wrote:
> > From: "Barry Song (Xiaomi)" <baohua@kernel.org>
> >
> > In many cases, the pages passed to vmap() may include high-order
> > pages. For example, the systemheap often allocates pages in descending
> > order: order 8, then 4, then 0. Currently, vmap() iterates over every
> > page individually=E2=80=94even pages inside a high-order block are hand=
led
> > one by one.
> >
> > This patch detects physically contiguous pages (regardless of whether
> > they are compound or non-compound) by scanning with
> > num_pages_contiguous(), and maps them as a single contiguous block
> > whenever possible. The mapping order is determined by taking the
> > minimum of the contiguous page count and the pfn alignment, allowing
> > graceful degradation when pfn alignment is less than the contiguous
> > range.
> >
> > Pages with the same page_shift are coalesced and mapped via
> > vmap_pages_range_noflush_walk() to avoid page table rewalk.
> >
> > As users typically allocate memory in descending orders (e.g.
> > 8 =E2=86=92 4 =E2=86=92 0), once an order-0 page is encountered, we sto=
p scanning
> > for contiguous pages since subsequent pages are likely order-0 as well.
> >
> > With large mappings, vmap_try_huge_pmd() may free an empty PTE table
> > left behind by an earlier vunmap() and install a PMD while vread_iter()
> > walks the same range without the mmap lock. Set VM_UNINITIALIZED on the
> > area until the mapping is complete, as __vmalloc_node_range_noprof()
> > already does, so that vread_iter() skips it.
> >
> > Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> > Co-developed-by: Dev Jain <dev.jain@arm.com>
> > Signed-off-by: Dev Jain <dev.jain@arm.com>
> > Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
> > Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
> > Tested-by: Leo Yan <leo.yan@arm.com>
> > Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> > ---
>
> Apparently this thing here fixes an issue:
>
> When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
> called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
> cause a NULL pointer dereference in show_numa_info():
> CPU 0                               CPU 1 (/proc/vmallocinfo)
> -----                               -------------------------
> vmap(..., VM_MAP_PUT_PAGES, ...)
>   area =3D get_vm_area_caller(...)
>     alloc_vmap_area()
>       // publishes va->vm into
>       // vn->busy.head without
>       // VM_UNINITIALIZED
>   vmap_pages_range_batched(...)
>   area->pages =3D pages;
>   area->nr_pages =3D count;
>                                     show_busy_info()
>                                       spin_lock(&vn->busy.lock);
>                                       // v->flags lacks VM_UNINITIALIZED
>                                       smp_rmb();
>                                       show_numa_info(m, v, counters)
>                                         for (i =3D 0; i < v->nr_pages; ..=
.)
>                                           v->pages[i] // NULL dereference
> In vmap(), get_vm_area_caller() allocates a zero-initialized vm_struct
> without setting VM_UNINITIALIZED in area->flags and links it into
> vn->busy.head via alloc_vmap_area(). When VM_MAP_PUT_PAGES is set, vmap()
> subsequently assigns area->pages and area->nr_pages without holding
> vn->busy.lock, without using VM_UNINITIALIZED and
> clear_vm_uninitialized_flag(), and without a write memory barrier orderin=
g
> the two stores. When show_busy_info() concurrently traverses vn->busy.hea=
d
> under vn->busy.lock, it sees VM_UNINITIALIZED clear on v->flags and invok=
es
> show_numa_info(). Because the stores to area->pages and area->nr_pages ar=
e
> unserialized and unordered, compiler or CPU reordering allows
> show_numa_info() to observe a non-zero v->nr_pages while v->pages is stil=
l
> NULL, crashing the kernel when dereferencing v->pages[i].
>
> --
> Cheers,
>
> David

Hi David,

Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
area until the mapping is complete, so show_busy_info() skips it the
same way vread_iter() does, and clear_vm_uninitialized_flag() orders
the stores to area->pages and area->nr_pages before the flag is
cleared. So this race is covered as well.

Thanks,
Wen
