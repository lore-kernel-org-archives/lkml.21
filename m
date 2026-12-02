Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247674;
	b=28gwcqZgT98a1zrKziWJ1tl6e6ZN1vpFMAgW+1hjMDkPxYHHa7vwkb2CS7mE+26shLiE
	 MG21cf9AHfdcau8zc7mNNIO8mxEGQxBtwEdWyLYKvPPCLPsqORzHtMToR4fjZSfNu38fs
	 hUkx2AbfB6KljiW5yvX5Re7dysThCNVb/9+7nPCALHO/+r4etPycIuR+UJezH8R9oTKTQ
	 qaQosEcKt4rPZBy8uihHc+XloMr4YESAZWvy2t1s971+XmR64D8zjclPLJVa4i1T5pMEq
	 Wz9RTogVhgUOQUrdeAcf2hVHPTqTGwlYNecVNzL2nPZBCQicYogASapqBLdDK+/KYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
	b=x/W8LkSLmq4wM5w8CmE+BmyQBt5fAOs7Bd2GE3qsMcIk/073i0q1HrXp1ZmfXHtYrxHN
	 nRuc7VkWCiPPGDeSddybJbRjrCLDWORwOHLhyEuKKNPbAGMgNfrqMRBDLkJXU6JiD4GUS
	 vazkganpdgWzyWFVnbhkm7DC7Ybv4VR0Iby6+e5p/IOc661cgiyOO4DBqjsKwdhjcW+T0
	 C8sYRGUiIr0OzGrxw+FDmitXH+WJYeWNoCAZ34J1SjCRtJsT6NB5h2bWUdXjbG25S5cRY
	 QeUsBtve4a414zg2wv+3lXECHvj6FOun3oly9hoLAwlhvWHj1f8y8jYwEeihDkWHFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TAIi23Ca;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D721606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D721606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=TAIi23Ca
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9495c633eb5so765507085a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796247673; x=1796852473; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=TAIi23Ca2YD4F1Rs72Z/KciWxyCU18n5MWIoFEAfqPRF7oyPFLtGTVJmcl2jmAZAvH
         3blBwan21c1YliAOazkOWgTH5SCFFWbV9jVSv0OeY0q8NDQRQuZdJiwcP4S6kCzcjNUT
         rdIxGKbOEqI3JI/4aCKIkbN0yoGaYDDECpvDkMaX0koWbir35DniSutEsIn7XM/Jt4yl
         qXaNYVIPwA/D11kkcJl2seW04EIXw2OwUmHaygqoIYoldvPsKA+sRF8hkR0GITxOwZZ4
         FUVKv9qVwc9No/4Ki2MOl4kLqAhXTihQHr0x2gexli20YFohrFx1ifO7IQO8HwNWpt+y
         XS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247673; x=1796852473;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSaQpShxk9EjCSZ2FBbLHl2g/kWDCJGAwav2ziMcQ1E=;
        b=V7dnQZufWT7CFcNX6lyY/BXTpifNM2GPWKBxfnSSirlSt7auGQ2m3mmJv6h+0IHGHh
         k4cJyWd5fh/VOeQcbd6ZsaG0QbyET3WorU34ihFGuSAg0pkEwtynnMeLIktChnx2iKjl
         +eapED6Mo3rLydhGLq4lZkKm7UG6F9COwiceZn1EZ7K2RF+gjOejTgKPnE/D4Xtxy1im
         XN2de5Ss3yq+zjGPJ2PUrhMRFn3d0Q2Z7CoplG9D4jUj8KwkGIqHFGV+F0mX0SptwxAa
         0PwxyXHNXI7DBJFWT3ZyWVLmnw92VjAMYkXd4Rg2AoCGGinaa+3qsNc88WkOm+gGBTIm
         wNNQ==
X-Forwarded-Encrypted: i=1; AL+hErEtqjWVnP3LaAw22OfJWZfMSKsIk1dqslCPJ7sg1GPryD/FnggZKCJGafaBviPv1KAjVw7LfUpuKQMOtag=@vger.kernel.org
X-Gm-Message-State: APuU4Z9swNSgN20+/PklFCQHs6p6Q74qyYCf9GfZJ2sKq+TgYcX8ASo3
	rpJgnKB0TvikzU19eCwzYL+JCLcidROuKUbRxThVJhMDSiSWx4cUQvmeMTDZzgFp6Rk=
X-Gm-Gg: AZFdTZdfNmoTp6n3YCiCMVvqkwUsv3+8Wx0LAUq4mlV5hwlL8zZTmnitJn6mbsDspKR
	x47UA6MdbOayPU/0neTk8ufpVsHZaEIG0YLtyeF52PkEJQCbiFX1cdDQ9epZTDxiApQ8aUfLKOx
	SQDxDqSEgFmz3p0tzI1tyDMDmGq6dPUBQIbZZd+uJx1llGEoTsBUzAiTrpcdcL85Y1219P7k5p+
	/6xNhL/JFIfk1Tsz/c9wY9QohxIXybMgwOLBDZGkMsZAAI4dPjkRL1IroZiPOsJB3YxdL7Is/wf
	/mFju4X9AWtTK8yaMIg/WREF6Q8iR5JtGFH41OoznfAGDZC4ZmKH1bQi1BVE7f39hbunwLqDLP1
	YOCaE44RyNV3/uSqYnvUIPN+8t4GlsPqNAz0ZTVM1ZSINHo/nBf9adySosoKIDmSocpTti773dY
	DeahA25Pa0KPBtAWAv4pkRWckQ5R5kWYX0iwQzQUZHA5PNZZdP4zfKcwGd5dw/imZeyorIwCs8m
	hy1FFNlL4qCrzvHhQcGEb04aVm0KrGv5iIABW5ze6FyKAvQk/Euipms8z4PMA/jv03ns0JunXJY
	L9WTFy413Y78IGOtbykA7RLisfALMYFnQ8kwGUovqPQSJd5Rh66KhB5vhkvUHVsJvUcSwfeOaja
	6bTbjKG7I
X-Received: by 2002:a05:620a:2b9a:b0:93c:62c4:e2e2 with SMTP id af79cd13be357-949ba8246e2mr7380654085a.12.1796247673001;
        Wed, 02 Dec 2026 13:41:13 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3bec3dsm3193207585a.23.2026.12.02.13.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:41:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 16:41:10 -0500
Message-Id: <179624767073.2841792.12585377635940907983.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
> 
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
> 
>     madvise_collapse()                ext4_change_inode_journal_flag()
>     ==================                ================================
>     mmap_read_lock()
>     file_thp_enabled()
>     mmap_read_unlock()
>                                       filemap_invalidate_lock()
>                                       truncate_pagecache()
>                                       ext4_set_inode_mapping_order()
>                                       filemap_invalidate_unlock()
>     collapse_file()
>       page_cache_sync_readahead()
>       xas_store(new_folio)
> 
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error.
> 
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced the warn, stopped short of the SIGBUS but looks straight
forward either way

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

