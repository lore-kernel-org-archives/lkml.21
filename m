Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808247;
	b=uQPkk1jTMKJv/1fqeCR/V23NUx/r8cXXbheeZG9ND9yjliU+EVz+UOjR2do5fIe/xZwR
	 5sFUTX/OGLT5ECZXvEVvNeKrV5zWMTQ02ovvSr2npqbH0/XiKRKo6V10/l3H38Vc/ou2B
	 vR5yndYMXyuxNaIMyPLMeMGN6ctt2qc71csP/3h/s0WTG78UmjkYqyxe366Aji0dGbgX8
	 HGLpKnV2ek4ZqIgvfCTRp5EVxe6xjmKrZRMa57yW1ajCmhhlK5Wml6YkPp1OdimN06vk6
	 7JRwpL4ilSFogfVSyH7d/KA2zB054u0JOOqbD4ee9Xy4cdtC2kQyy1HkJD02KbWj63Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
	b=S+AIBNr/0wWKSFLefqvUB2ntPvtn5MbaNmvPMZ9qn1HU6+sfFM7j07M1h064AZdC+KPG
	 8IbHUm7XAsSEC8XK+Yz+dzt6I81WrZSLsWGCZF9DXqekKfVYTk+de7UG6ltTIJDTj6zVs
	 SAQf/kzHbaImo+ezM2RR9FnlmWGDobiV/Bcap34u6yeo3HqAFxcuQf8Y6/Lo0NcPU5gn+
	 eJ75b20FXnOMGAxqjbjD+NgJcgcDZ0FDqqJiEBy0lOmJv7aupKH/Jn+yJFOu0kGNIwra9
	 FCA7waFFKT+3SJQGqCVl2yfvnRgieULmQIxFYL9oi47IXKe5b5V1H08x3EPdDoCVfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkseM6Ed;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0338606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0338606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hkseM6Ed
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso15851485e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808245; x=1797413045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=hkseM6Ed96IGScKgGEwspqww3CeBJGH5BZjfmBRb5mGJsUF3SPer1wFAVLQkZdYAqh
         0Y91uiDMn1eGK0S05rEC5MgJuU+M3lLWChKNysuSYsFSD5piirzao6SD7nt+a6ex7gVS
         Liy3rIGgN5wsX9U/DwoTooYK63s9s2ROq6EpvX2HFF5tNa3k4wpEmk0kQMW285B1hQpR
         QGkBvUWVdvs4cHqsn02ck+mgvJ30A1G5qd5hQ4TN/bJz0pjpmt5C1WV7zYYHsvBtznah
         JoOA1j3WS4z9bKheuAOU0YVxyoomAUv9BrKDH1yKr/2wJk6KdgqbebwaePL75tYVVTQI
         E+rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808245; x=1797413045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=475GpAh8Vf/GzPh8q/tpkd5RgH8GSo0mDbOW9O+6uwk=;
        b=u+IZLo9oPQWddtCPqLgqinssDdwo7ug9yebbpB/sDhtWKXfjQIVrjSgqEb6Wz6KQQK
         0d1GioNUB2pye6YZzCLTAV1wLKVJ79L7IwLYi1G31Jy68ggFA4CrFyfUHGfMEvL7p5cb
         /7wau95oAUNCzz8dIdlO1fO/Z4uZpzBN6i9Cfidb7ag03S7vERubnIai98R0cnmb2+VI
         yOKkaotacQFFE7N7Do45N69pKUy/SJ3yoiU4SxdUsePvsSOkNDRIGAZHrqyKm54WbKFb
         Ob23xVDdHQfDloJRZKgE8h0wHipcQJ4mXsZMQZhXfcsd2aDG1gS79Kpt2VguFjoKF3J2
         zQow==
X-Forwarded-Encrypted: i=1; AL+hErGNh+qfLPC+bE1arfaeO8Q+gEr+dovVWj26+NNs2012AZPNYdaDfQFa4tGlJrAWb8D+OpxbczLmqLn5gtI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zNxG4/21M/tenStxPQj3zgCOcW2I2e445G3e9N4ACQxigBXEY
	Na/4r1G/OF2veR+Y3fg18nWjZ+IAvdb0SAY5iNALs4Q6ZJepUdf0IkPu
X-Gm-Gg: AZFdTZfbuMFc66JW5LryZA2rymS8GTKmTpoqSwijO9nOsJHwiyxfL6HavIj12M6q3Zm
	vYRcDYA/k0ApWNoVJICvCKT482ajMiI1pyVT4yOSQ9J4fm0sEeZOlubPSjDLPdrj3+V+3ykRXMY
	uoG7ygZvGezqQfnmWs1PygRrw501ToUBIbck33DlfwVmgPq+SqwNpzNiay/JZyqLkMfT9k5D0M9
	bCWq5Vo1nF69Eq9BmasB4X6pr5Zq3vMLjHxgC38b9iRVc2JViq7dv4Tq8ERLGCC5UEDJsANq0Qf
	EoPy39TeXV0K2/E5WZEt6KKtB9QEywSEyTxjr06Jl8a6U5NjBA+05nn3i+MMLjCsmYEtCkkxW84
	zt3fDdXtCMa8Z0usxklndT7sbi7/WzqjkVEEcyv6sSTE7zNyJQpCn+fvcH4fQmekVc1OL0PiYjR
	KKjwqZLwd7QzbYXNJydYkkJAxhCEbV3VDVJXcsUm5X8VEiLaSJCdpJbScXucLGHu4jT6bqNtvc0
	8A0l+N/dAtXQb0k+cBWL1iTZRJZFGR4oT5Do0lhSc3btx9dTRtVHH3whJxqNCfP4/NPbsn4DWQL
	e7e1tXPpfOiejQaKbvIlpSNq34jK0VM/P9Azou3Gu12i3y2s0QoDt8wJGzl9wiNDZw3aHogAuTY
	B
X-Received: by 2002:a05:600c:198a:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc0ed0dd74mr34720085e9.3.1796808245012;
        Wed, 09 Dec 2026 01:24:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc66a1sm32988415e9.2.2026.12.09.01.24.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:24:04 -0800 (PST)
Message-ID: <6c69d72c-9dd5-48a9-8b68-09f37c95eaaa@gmail.com>
Date: Wed, 9 Dec 2026 10:24:01 +0100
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
Subject: Re: [PATCH v3 27/33] mm/hugetlb: don't unshare PMDs without PMD table
 sharing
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 3:50 PM, David Hildenbrand (Arm) wrote:
> When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
> between vma_prepare() and vma_complete(), and hugetlb_split() unshares
> PMD tables in the PUD_SIZE interval surrounding the split address. When
> we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
> unshares PMD tables in all PUD_SIZE intervals that the VMA fully covers.
> 
> However, on ARM and PA-RISC, vma_prepare() takes flush_dcache_mmap_lock(),
> which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
> mmu_notifier_invalidate_range_start(), which might sleep. On s390, user
> space can make ALIGN(vma->vm_start, PUD_SIZE) in hugetlb_unshare_all_pmds()
> overflow to 0.
> 
> None of these architectures supports PMD table sharing, so there is
> nothing to unshare in the first place.
> 
> Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
> might sleep in atomic context, and registering a hugetlb VMA in the
> topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
> time with locks held. It doesn't make any sense to try unsharing.
> 
> Let's fix it by returning early from hugetlb_unshare_pmds() if PMD table
> sharing is not supported.
> 
> This has medium urgency, as unprivileged user space can stall the system
> for a long time on s390x.
> 
> Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA split, not before")
> Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing mode")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
