Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381765;
	b=O5bXg74tk/zH0W+ESlTgDwKlBqpQ8e3TEOLyv/SKBwqo+lRm/FeggL7jAihUdiz01bce
	 a0VJ+URVqJjgSvhebrBLBfljR1hZnaZx6djF4bBAL0dw87S3kY5QZZOms5aJs01hjc768
	 m8mJK/cwCmi6J+lU4WyW2u9mE7TVaO0qkZ7GfdrUIYs1rhLN6gcy0z1/oj/NyaTn+hmMV
	 BI8w7FdQVyYug6yPBNaqJT1Kd/CwjS/nqdA8lrhc1U0ysmTdZZmgvzGEvBkyIabP9a/G3
	 4oo7Fkkov1CbNZyc7R5kGNrbvP+nbkJ53hgVtcsvFXZ8UIMnFXBoqaNOKMm5ZV3Ov8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
	b=vK8NjX1RBr2L6tF7hpnmXikPkB/Y6aprIN0Z1C4gGV2JAbwfuf/RcySSp+K2CWyIao4a
	 Ylr1TUypQKYIcp/NaMzUhHWnRnK6BsKJAEhuSVEIFpsM87YfSvzOuIq8S95iTrDw5g2ZC
	 8MV80iBtPxEB0F3tz1y1eLaIANcNXPy/UGD0gQO39tolcQgrfxQyqTz7fFNp8GWCZAP2O
	 KM2VE6aa2lWSL8xYX1rfOwiTDoDdu7NU44pR/Q1rCIskdyX7nB8hQmwgf1ym0oGxUUEnb
	 fvWRBTkFnBK/4M1jTWmtMOMlJIHeqD3BBpmO4mVZTpRhj56Ym5zKbLXg4XQJg5FzSlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFwG1ZKC;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC668606A688
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC668606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFwG1ZKC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so729524f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381761; x=1796986561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
        b=rFwG1ZKCeheU1CMtyxC7bubg+Z+lgQB6MIkmS+T1/gmZSH0t+xTWIpblvGTc1I4tIP
         D27xua7lPT4bEqIw7d5xFlasBrxjuZ9QA41hersywls1EEGhE6FYWTSLC2iMFBw/PD3S
         rtwxGXpJebZCCzU1nwCEGsRIE4i+SDpIU5phFZcVEe8CoWEyYdnum5NOkwL9VNpi3am2
         MH7x4ebc3jQ3LQ317ZXV2W6nUuo21aH+lNI24RAnKSiuAfeze1IoZLtqOwh2NWPp1peX
         6atZsF6NtmGIvUGRKscExDhoCD3hJD3wm/H957wybkIaK5VkKLaSej3O/tXdWQwQJTtL
         iRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381761; x=1796986561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnC03R+0Bfa8dBj33KuCRsI2cyYv6om2Nm1Y/vMevQM=;
        b=hjaDZnyHHeA7LzTmsjj1aCOcb4aZHNRP9Hwh2SZVisoV12+/oYGBWOvFPKX3yVQA85
         whnqgWz1JCTj4P2W9VH/o6opX10/3VIbmMid2kgnoMy1IlWAKK4/6DAApRkhmlTAZLAX
         iXzzfZeaya1UnSlz0fYEWC+oSUNiErbFsN1Dt1ZG4JMA+8ONzKBL3cWo9FPTJgE5brU8
         1KLPNa/Ao1yU6FGzv15Jonq21hVDY31ZmM+cMUXVvsiP4kTPvxDpybzj6XLzukpRv98V
         IN20AI3aPk84sofHiu4IWLQzv7aUAC2Z19quxhVL15jyz8msjZHNCH57ShPkUd2fuwQm
         u/3Q==
X-Forwarded-Encrypted: i=1; AL+hErFymNglmTPpQsg/QPudAKbNNr1J69F+7el+xdcV0/DhBAGRuJMFMBObgDULFu5P3vVk7xCBSyHK92ZgyU0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WdV03hbfMvk8YkGVlCgEOgCh5AoQicKmdoF2B0EM+V/1CFNhb
	BxpZ9c2KMECqFqTGZaC+FmSLk/jYBUCQXkiuC94i6nW3FTT6TihBVLNx
X-Gm-Gg: AZFdTZcu9wkKp0fL+FVKNui4oCBoeEB9t2+LlWL1zHJbylZz0IlqozWSWsMsbtxfjkH
	Yjve1hBX3zGclwR8r9WSM3C18k3r1dI+nmeiW8ZNdN3wtGDRehXS9jIH32GwybCjAoN8KfM/5i4
	VwwjTIYJXa2xcv3AlhayhgEcTAi3Pd0wsrr51JicovMFzVWOqqmm02JuyDggoeqOFOA7n42EMTs
	muaK2tYgeV5OPbmYPjamZGEOvIP2AqPHk9Sx3+WdbVrL+2yuEJOilQ+XbPHY8XqM+Er0y8bBv0+
	lQ5JOYzx/YEs7yFO1nT+2JkxDrODeKmWQQ8K40LR/s3NbzYWMq2+gU0E6GLIpvKSUwKBCjk3QCL
	N4Xu0IlEw5wcsAJcf+UV1tCeYy1lqyLvaWcaEasXCiBeOR418DjBmAya4WKllI0j2QGAn00k1LA
	9xliSqBjGBRqKBRPkRZefqGPTB76YGQdgeBS1UdFAKoDiDZevgKuyJvuUfDvaGA3D+coYaAtl/R
	+h8VgHXmBt0j2LUlnA0FxTT0KV6kJOOM55L7GMSwZNst4zjIcRo+iE0d0+9+BUjmq3ALycEjM0c
	zjaR5anN74EvidF6aS5sv00v3nVq8hZgvTG0xxcT69xWH13x3GkMy+w=
X-Received: by 2002:a05:600c:c16a:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bbeb89cc31mr23838595e9.20.1796381760828;
        Fri, 04 Dec 2026 02:56:00 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm140385865e9.1.2026.12.04.02.55.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:56:00 -0800 (PST)
Message-ID: <a1ad6b0d-976f-4709-b642-bb6180f9add4@gmail.com>
Date: Fri, 4 Dec 2026 11:55:57 +0100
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
Subject: Re: [PATCH v2 13/35] fs/proc/task_mmu: don't clear VM_SOFTDIRTY on
 hugetlb VMAs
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
 <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-13-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb does not support soft-dirty tracking: since commit f96f7a40874d
> ("mm/hugetlb: fix hugetlb not supporting softdirty tracking"),
> vma_wants_writenotify() ignores VM_SOFTDIRTY for hugetlb VMAs, and
> clear_refs never clears the soft-dirty bits of hugetlb entries.
> 
> However, clear_refs still clears VM_SOFTDIRTY on hugetlb VMAs. With
> CONFIG_MEM_SOFT_DIRTY, a FOLL_FORCE write to a private hugetlb mapping
> without VM_WRITE can then loop in __get_user_pages() until the task is
> killed, with the mmap_lock held for reading:
> 
>     __get_user_pages()
>     retry:
>       follow_page_mask()
>         follow_huge_pmd()
>           can_follow_write_pmd()
>             pmd_needs_soft_dirty_wp() is true
>           returns NULL
>       faultin_page()
>         hugetlb_wp()
>           set_huge_ptep_maybe_writable()
>             no VM_WRITE: the entry stays as it is
>         returns 0
>       goto retry
> 
> Let's fix it by not clearing VM_SOFTDIRTY on hugetlb VMAs, so we always
> treat hugetlb pages as soft-dirty.
> 
> This has low urgency, as the loop can be killed.
> 
> Fixes: 052ccfbcc6cd ("mm/hugetlb: support FOLL_FORCE|FOLL_WRITE")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
