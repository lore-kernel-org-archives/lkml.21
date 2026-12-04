Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383676;
	b=AfaH7zPUeHP85ud3oOis7Qba4zp0wyqZyxNNNvfq1izbDdUB2RwnXSpacU38ZrGYvQMh
	 ZKTUri1jf84v409KxukMMdLVanfNDnMoXlUuei/Xcclvw29f1x46dRDzHmAvQXeLLjMIT
	 922zpXzZ4/7OpRRBt5cau5GrqXaRAUZD7NlAKz3oFQpBW06mJytVdOP8XzM1pqaN+qdtp
	 mG5VUFORp0MTPzSckPERdkb9D9I6Nbt8vdTuCmnZdBDQ1Mm/0W+pNLmrpasByRuEw87GQ
	 C9p+ui2u8RHJZ6aYlxa7w35uFVfVy28v2e7ybuKk4otfaZK0t4uaax8H693kfGjKyVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mdB9S0IkE/VeMkEM5fyxTYSQuei6RSbkFR6gvlNy5Zs=;
	b=bpaHvlqN/3mEKUYEDR8srhva8sdY8BgoZSOUltSj9XBfzLAb3BvZrAoAXcpSgM7Wpxb7
	 QxA3n5++r8Tkvcw2ep3Mg5CszxxHonFDJFjmkiD5Z6aRHdJsckclyB7aeJCsZaotD5AFx
	 o9zqmFOo4ZGOZiJASyBmn90NvyAE5ejFnFHTBsua+bPJsnowBz5IfY0s3x2ZrKzIUMk4g
	 HKm2nM7zjd8TTqtko5Em8lkkJOsb4uJxLT5GRdfoz2U7CXSEH+Q7WUsiSfP8NZmnn+6TS
	 A0YQdPLKx9wsJf34jWjxr/uFswIPvAOFHCPLq+r6u1HxFzLMtlqgSqRrmZ3kNynsN1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Ylnojn;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADE0606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADE0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Ylnojn
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so6929305e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383674; x=1796988474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mdB9S0IkE/VeMkEM5fyxTYSQuei6RSbkFR6gvlNy5Zs=;
        b=c1Ylnojnry7uFZufVgmOhyAvisDvVGrhlCmJqm/xgqOkIsA5CFH1y3kGs1cVPPd1EL
         4+mztYWhncK7zvfIN1wR41RwGNvOk3VA6Refgm0RS75Q2f6lKPEiKjMTCqztZMsi+Qk5
         t1Qb+VXINBAqvX8qWbrkMGC8fZYqXOeHWG+oyxUFFvGaNN4nE0IgrZt719esLxdsbLRU
         eqjf2Y8CTBlRpXpuv+SNxNVzDLcskUzKtQYZgyljNEJCdrxR6YEngVtXPMRydYYjITDM
         /6AoGWNY/uGVNwMfL+vvZDmhg1Y28RcP94QzIddDocSYEa8kxfJfmnhQkvsPLoInvSJj
         YOKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383674; x=1796988474;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdB9S0IkE/VeMkEM5fyxTYSQuei6RSbkFR6gvlNy5Zs=;
        b=Yuyb8zDQoLG9wLpU5QCDTNK7T/+dDTQG9AuO7rpNnflDzxrBeaXr2c0qJ0uis2kd7v
         C7IFHlblOd6kZ3AXeqIOydpzDGJCL7LeOv+sWKcWnLmAr8cNlYhoImKw6w3cxioCs8ft
         nhcGD6efWUGyP9VKtEfasEmljmEugTw1pkUP3lTH2Z6mm6Sq8CWXGos6nRI24I4lOdY7
         jucKoi2xI9zIIevvGUSeAYG99JdXNbmvTxXgk/umBwIdLgzk/KpuPPtwdPtDxFPFSvuu
         wIpTOYrH8TI+zrMXKGYUnF5O/Rg0s2IL/OnbWAC0n2j4ze5cTgkMrh59K6FyydIS3G+1
         n8RA==
X-Forwarded-Encrypted: i=1; AL+hErGrETnew4U4kHb2CG6KyNTjnGrAoEqSccYyFRfeVuyylQ6d+3e8EqyfMSoaSzyMBUkb6hjGjqTStvahNBA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/p5ugadfbAVTe+aw06365hJLF56uESZWhcNw015QPYJh0wjypg
	wzOOPxEzIAYoiOxDa77QO5DNegPPZOU6kP12Oy10/Nygn4DIwI9IJLxe
X-Gm-Gg: AZFdTZeW5jWjCFmTGHdKIz0ONgYUa/ms1GZWKL28J1mQQi5q9aFNyhsCz1FU3Gxs5La
	Todni+loqKPi+7n4zzlUq8yCYaFZGmTeH3PFLDL1uM4f2hLKYf/+pHF+H1+9T9sufCEa3LomwtK
	JiqPacpcS1J1Jd0U9/t8e4+IA8tVb/AlQ9qeMOgEvdTPhjeYb5KGlaWU5DRliilNkaZSNzqAs/u
	ga7Q+QBNbjAtN9QXTGZ+oCw3sBgF0aelR2PiOayogE4ajLL1qowvKOs7LoSNCq4MN+j3B0feH0w
	/5uTD+EE10aejUYwlT2GI+yTSUwqGHuwe3bIaAixczUIME/ikSSilq7wauWy+yGu5pg2u6weyrW
	MoJ8W6ZeR/48kMAHFbEFSUBGWBeDFqB95vBurazOMysmXejULAOZoap3WrqjxC0YLKkMU3qCXKH
	k96ulFphAgjx9RmxGh1dbYm0E8LLX1Hw07qHgFld1jV6YICFnuF2uOoUk7V7fBg+05c1Au/I5wX
	+YRvaJvnazsQ4DUMXHlLrOfmqu7pvRlleJYkYrBBxnYLL5OxcE2RY+l2GIArcdsJ6ruA29RDZ2W
	7pQF1Gho/hSN6lNfUTMFtSbOJudBL4NB+U2zSwbTDNIxX3hAaiaXngs=
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr34398915e9.2.1796383673950;
        Fri, 04 Dec 2026 03:27:53 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm141132935e9.15.2026.12.04.03.27.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:27:53 -0800 (PST)
Message-ID: <7a4cbbf5-f12b-4f3f-a555-9721aa1ae00d@gmail.com>
Date: Fri, 4 Dec 2026 12:27:50 +0100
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
Subject: Re: [PATCH v2 24/35] hugetlbfs: seal SHM_HUGETLB files against growth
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-24-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The size of a SysV shared memory segment is fixed at shmget(), and
> do_shmat() relies on that by mapping i_size bytes of the backing file.
> 
> However, with SHM_HUGETLB, the hugetlbfs file can be grown through an
> fd obtained from /proc/<pid>/map_files with ftruncate() or fallocate().
> Also, remap_file_pages() with a pgoff beyond the segment can grow it,
> because hugetlbfs_file_mmap() grows the file to the end of a writable
> mapping:
> 
>     shmget(key, 4M, SHM_HUGETLB)            i_size = 4M
>     addr = shmat(id, NULL, 0)
>     remap_file_pages(addr, 2M, 0, 6M >> PAGE_SHIFT, 0)
>                                             i_size = 8M
>     shmat(id, NULL, 0)                      maps 8M
> 
> Later calls to shmat() will map the bigger size.
> 
> Using /proc/<pid>/map_files requires CAP_CHECKPOINT_RESTORE, but
> remap_file_pages() does not require any privileges, so we focus on the
> latter.
> 
> Let's fix it by setting F_SEAL_GROW on the inode when creating it for a
> segment. remap_file_pages() beyond the segment still succeeds, like for
> shmem segments, but accessing pages there now correctly results in
> SIGBUS.
> 
> This has low urgency, and likely nobody ever ran into this in practice.
> Let's not CC stable.
> 
> Fixes: c8d78c1823f4 ("mm: replace remap_file_pages() syscall with emulation")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
