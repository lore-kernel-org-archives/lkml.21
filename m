Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383757;
	b=Po9zwHGuRDk0bHjmlOoZEc5VShPZweEk9rlwsfRYVH07EAq/XQl1Dqn5lPkzgkEpPM3B
	 +j6f4nNJmoUXmrCurd3YwHbLfssCPcWR3IPRSCxeTT9d5BZjOdx/PFffJ5hQAq8xGhWZB
	 m2i0ULuz2p1AbxvOuZ7uvFBimBaIbwhDzbqSyVcXoiqtzlxTccfw6kbcdopgSWWmSf6V0
	 ghu7SgCiAl43o2Ox+PU9FocBBDnzcDTqJ8MpnBaqHft62aIQWr0ZSRdTZ3k07Bw+XnKx7
	 yJIy9vsP077Ilvb0hLJpl/pfKHLM8iM9kH+JaLD1708obNr1HVzVQlqjnwxQobdqT8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wRpTC07X3Qf/Q/SMmvK9ZGdUtPhrjYNVYcT/uOQ7voc=;
	b=E7odzMfMqoldXD6t6yQUxpT7qTH/JWmlaGWLuZW/yuh5EOoVsgrbZx+dFd4lOn/XZljm
	 Dx1D1d86fCopP7Xp6WKoCCrCnNKn8c+V0Vmqb92pq/igSFYhF/wiU+TFRaO5lN2YlTW+v
	 0cHYVHyEv/um0E8TuZnhBPdK9VzLIy78MPQwPCusJRXA3FMJfCrdBiLCPwaUgt1DnYKtq
	 /TnkZmFg65f1dvTXt58oTP9uV22MwvnfPlj6SzNPFrXtIuKk1ecWh6vccX33JzWphiet7
	 SwDKMWrKL/5kEW+nabMq2qxlvI9NHFmDj8E2HVKKC/VV094Rto+EmuIwwWac3kwS81g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8+MiDdo;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6201B606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6201B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8+MiDdo
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so493738f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383755; x=1796988555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wRpTC07X3Qf/Q/SMmvK9ZGdUtPhrjYNVYcT/uOQ7voc=;
        b=J8+MiDdox11yUmQkvBbsdZRxn0n2OwX0mpLis0achIPWrvvqkpeZi9kIk0wzrLlVQO
         EeFuQLsog9CHww2ErWGMkCwilQmGV81MsSQihevy0EwZUfxR1Sjbbwht0zaxMBz78MBk
         hmGgPzaagUIt696amU0rL5zu/PekkdPUyM6Pt33UpTJQQ2nJRO6Xprqwlc6X1H+1Ra8w
         UGmorjwltLzKJsVzH/MWc0pWP2vpxXuxQsiHYNnUIuqmdEkiPkgRdejMZFaG1XK+ecoy
         zCjRbUyLnBLad9FsYsnt6qbNs4nyVJWKI5EY6daLiQC6WPvzgIiN62bgRzeGnY4Bx/eS
         HuWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383755; x=1796988555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wRpTC07X3Qf/Q/SMmvK9ZGdUtPhrjYNVYcT/uOQ7voc=;
        b=Hf6sMDg8JdK4rqF1AMYty0IHc0ULNZZUKY+uzHtYdaTwDcgUMkHzpgbL7o/S62NTc0
         /Z3FPap0EmAwtorzYRysBSIXW7hG0PRthX8NSh3CjdHhtdYvTnmszQdhJLPmrMov/53M
         e0ivTaUX0O1TjaCClRTEhV6mJv4fokRNFOmAYBOwmno8Zv4m6m/tL7j2r85JQ+kJrMPa
         Ir50XrQkH3+M4vvgkZopg2Ig2QD4nfZwppd7OA6lKkEg6nY5gKeo2IBCwDpnMsYy/8Mr
         tFsve3ST8nVVxQq9YA27c/pvwlgxS7rXgpOJ2bkNFbTRrSwOVkuAffBNZ4MooLXbyFPL
         B2RA==
X-Forwarded-Encrypted: i=1; AL+hErHbYpN7LZl03KDdaa9lO2KFPrxdZ6N3DBahHumPlYZQrqvgUT0EiQ85qlqBnT0esDRxUU8w9Ys9KPuf8ZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cJTinmR1fO0Oidz4M6z+OGHjs2kzA58Gzi0UZV3Msv7aOEBOO
	E6wAb5Ryln7mRw2Y78I1T1JfAgQNl4leiYkdMfus717bHpT1HTGO+hma
X-Gm-Gg: AZFdTZfpSpmFiJYTQsNQ+nRSRCw0NonQN+HgoVqWCfvvQQ8OmKpLeYzcSM4zg9b9DpN
	HXeDzsdPe8bNSJATyr9O46MQ6UpBdu8XMFj0sO/4K7uaIjTwpd82TxzP2WFzheAn4tSt/0CoGsL
	isUW3itxZV7FGZB7lFjoBh6hLXuMEq2gawaUhdCN6H7+dugljacKB67/fBiXiNFLrEZGQKhkQ40
	yTb85k2GLZdha378D6AVcCuU73hR3+d1GSdtHyP3EaAnbvfmbqJ1wWqp40T4pK6sT/D8LtZ2hnx
	o1lHXMegO84s7fI71v4u/QMyrxsG5N8k0uHbjIbZGxqE0DTPa/7aNimS0SdWo0oZfVlrC3V8II3
	GQDWPwd79dxFple8n0vUYqNBCguOarZh5ifaXSsU0G8+rz5yVQDN7Ms42Lf3KhvwfdQvFyZfpAT
	rUwCzvwyb65aapgJyb3RPy404Dfj84kk9GGg3zs7A0DvXUCW07s0OkhdvPM6QNVb9CeM3XwUiHh
	cBzM7QoAPAlgmnz1oPiX4wmAARYd/ub1bOoOEkS3HKWawFMEa/0yyKTLYdPcYQNlClsyydvLN53
	NeEn4bq7s8hqI13shkGbA7EZt6mYUOM76p8EuCcB9IQjhBsFrMyYCXk=
X-Received: by 2002:a05:6000:2011:b0:4a8:cf12:6f34 with SMTP id ffacd0b85a97d-4d1e236036dmr3652946f8f.4.1796383754713;
        Fri, 04 Dec 2026 03:29:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm4380050f8f.14.2026.12.04.03.29.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:29:14 -0800 (PST)
Message-ID: <fcfa0220-a91d-41cd-b222-a8ff373b3808@gmail.com>
Date: Fri, 4 Dec 2026 12:29:10 +0100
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
Subject: Re: [PATCH v2 25/35] hugetlbfs: zero all hugetlbfs-specific fields of
 new inodes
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
 Sashiko <sashiko-bot@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-25-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_get_inode() initializes the seals of new hugetlbfs inodes, and
> the hugetlbfs inode tracepoints record them.
> 
> However, we don't initialize the seals in two cases:
> 
>  (1) For the root inode through hugetlbfs_get_root()
> 
>  (2) For an inode that alloc_inode() destroys right away because
>      inode_init_always() failed.
> 
> Consequently, when such an inode is evicted or destroyed with the
> tracepoints enabled, we record stale seals, and KMSAN reports an
> uninit-value.
> 
> Reproduced by closing a hugetlb memfd with seals, and mounting and
> unmounting hugetlbfs with the hugetlbfs_evict_inode tracepoint enabled:
> the root inode reports the seals of the memfd.
> 
> Let's fix it by zeroing all hugetlbfs-specific inode fields when
> allocating the inode in hugetlbfs_alloc_inode().
> 
> We can now drop the manual initialization of resv_map in
> hugetlbfs_get_root().
> 
> This has low urgency, as it only affects the tracepoints. No need to CC
> stable.
> 
> Fixes: 318580ad7f28 ("hugetlbfs: support tracepoint")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
