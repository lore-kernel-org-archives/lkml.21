Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382053;
	b=gbzRSjmQ/0KntHkjVZhXkE0mv9rK6kxg2dOIqPhUWMBQwR8x8dc/vLjw6shOoEURhD+d
	 oUltxs7xKmeYADuvP+dzzmGDeLODGXJM8ObV+uot4us9grZf5t3ckZtmsSD6pfvp+UHcK
	 0ncOlCqX2TgV5IOHn+8WRZ01X5j7vQ9ZhsAOy4qm6XbjA0SREh8SelCmjR2065xtg7EhW
	 H5ehbFyiVnuTNPKgKjVjGTtpz8RKS5aPs6iGuQZFi+VkfU6l/DT24H2nH4VSUE3x3i4qd
	 51+kCMZHNbSBDvHE5G/hxr6bT5/EBWjDX78bDd8QyVhlu/zdSFJupfs/7gARx/AJJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
	b=sd1MzhM5vCUZa5EqjAMoi5/MieoMDK1kRCOLnv6610OB5O1mONlngcEgVwRXjddhLawg
	 1cDq9Fm41aTeSqc2WlRVvODLvB06xXYANniZt6U5e3frg6lEjyLwrBh5WXVwCuABi9vLU
	 qQBhLWl7vdMSnvRYidVMTXlgqKh1JY0ACdei1aI2DtEWtdAthf2iQKKPYQpzo8e3IfDJy
	 IHXjLewhKmoTiX7YA4/ch8xUh0OugA4LT6/s1HmSuFQcwDeQoIGz6OwYoZJQ+PiP9ZdTh
	 f/b+k41FQCRDAIYqLmqKPbhlDXq/AGdmEF/khCoicLYPToJLeTWIKC7MYxPpgfw5bIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sf4ESAQ2;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4030E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4030E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sf4ESAQ2
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so4276105e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382051; x=1796986851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=sf4ESAQ2dtx0uR/xJQ2eU8njUHrwwL1XfNJimMRpn5Ez3ZNZav87zMwJVSLw1gbLvB
         l+dBTzgQyE/16tO+aT55j3Y3tpCiivxooL9Kz1bVD4/0lU9JpQNCDINVIi/eK0YMrYBB
         Vmh5BY6isqCybiBfNr6+Lbg1uCeJjOmZjFDsB2/NF/12UELBsUxG6d5nkqhSSZHbl0kJ
         Bos68m3/g7hP8HXGI2GoXkS44GSlJy2+yMtM1nUXmgfLqckuehMZwA+DrtdJzQw8zv9r
         gEYtVTKbCd3Dydt6FnR0x6sevDIbYiWWbNpc/jFSwFRFNc//XzXN+ETj9g+1FOnmkiv4
         BryQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382051; x=1796986851;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4n5bwzbGBtEDRWqfxb1w2bfC3Hg3URG+L3o0VJaPJAI=;
        b=G2dCJ3Wp2uafDS0SKUJZ8YMErRXBSOVEinlJYtx/29WVVNCksy8/5sNkX3Abzdn1+2
         zT4Ile7Pxbsmmj00Mev7L3IzxLSgIqwLJNM61VI9Q0Lq+Fmio8iGoO/PYX4SM8nslYEZ
         IZvFbr4cH7p+KCO3hYHVOOPF6u5t2Mtbz865xFrmjUJeYyGO9Gt5Gs3kask8JpTvef45
         AG1lOwRXwHKoUqbcd1pdLYOrBKk9VRcXdrv0It57cVTHMl9nFw2PFYieMV6aw+mH7XRL
         eBJMcHlbG/ddPdJ/MzPrZEPs8EdxW40lM/54oTCSxg3cB6UZTxJcXhwYgegW4eMcLMAF
         fBSg==
X-Forwarded-Encrypted: i=1; AL+hErHCukCX1jsVsYF+H4qkXpZOCb/hpqcS7v8ttDPWLzJELTMWXamkLLOgxyAVupHyDQxuTuJ6HqPmTJQd+lk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pQdEIKrjJrnT/Ti5rhRh+8cQYB04njLoqUxGmvd4Grl44RyIQ
	WOUtYnTlsZP3w7plyUvh6WvIlDw7eQd3Hp7MMo3L1hlDwH76crAeKydZ
X-Gm-Gg: AZFdTZfbanFlokQxrHjrsTvWiJ9ZGiZz4+3TQUmmoFvNDSDeHxdsQ/ggaCnp9ZFgDE0
	dLQrgj9CWWW2qY8MdEkB8XLX+ZNVxrAvDEBHrIA6BNSLVQJvzfbC8PhlZ+cOSarPYpsTCNdvzeb
	OluAhnGan97QwsK5X2Bt/3iAVLaSCq1jX3WNmbV+LLFX+f5xTO6egtNmWt0M/rxAyqFhppn+5MA
	l5SOoWIvXA336CEXg4Fy5+p5EDv6kJY+rbS9Uqny/9Wz7Oqx8VQKoPxtj8pO5mXR7v5px7HqDKZ
	1w1QuH8rsTTObogvMMuv6/EChK5oakRlBsVHbXjhb37OQdwbMuJII8cFhU7MIAGQRSpgicoZg+g
	EKtoWYMUA17JvDbNP1TZbTi+80V0cF+tRNuX44v56zkKW/A/IsTCJSDSG8yzmprTdOwN+e2Ukxt
	bis1QB+aqXtk2k06QhxW3xJNIVMM8Gixf+qzXgUUPk+RjUIyG6ERv+yoeFDbMiB7YPAJloXoyBo
	aiCtQ4FnbOLBk69quvpeoP+SozcNq3w6r46/cr2Iun1OvLGruvMo9YfKcyilAkz0VqyCzT8v5/W
	OhnlhmchiF+w32defFrL0KpUsDYT29nm3w82fK9lclX+Xy8Z2z6B5/wJ+Xxi18FHzGWQOS6SXNd
	J
X-Received: by 2002:a05:600c:a49:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bbeb8cf03fmr28070435e9.5.1796382040253;
        Fri, 04 Dec 2026 03:00:40 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6b5fdesm24860445e9.2.2026.12.04.03.00.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:00:39 -0800 (PST)
Message-ID: <ae97edea-48a1-4511-8744-3f50b3a8b397@gmail.com>
Date: Fri, 4 Dec 2026 12:00:36 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 15/35] hugetlbfs: don't zero poisoned pages in a hole
 punch
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-15-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Since commit 8625147cafaa ("hugetlbfs: don't delete error page from
> pagecache"), a poisoned hugetlb folio stays in the page cache, and we
> must not access its poisoned pages.
> 
> However, hugetlbfs_zero_partial_page() zeroes the partial folio of an
> unaligned hole punch without checking for poison, which can cause
> issues like machine-checks.
> 
> Let's fix it by simply not zeroing poisoned folios. We don't really care
> about their content: the folio can no longer be mapped, and read() only
> returns data up to the first poisoned page.
> 
> Only zeroing the pages that are not poisoned would need more thought, as
> we cannot reliably identify the poisoned pages; that is future work.
> 
> Note that a folio that gets poisoned concurrently, after we checked it,
> can still be zeroed, and sync'ing with memory failure handling is also
> left as future work.
> 
> This has low urgency, as it requires a hole punch on a poisoned folio.
> 
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jiaqi Yan <jiaqiyan@google.com>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
