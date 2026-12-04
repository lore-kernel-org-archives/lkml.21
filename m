Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380349;
	b=WDVeJrnGSWCdcTdWMU/8IXa6YG888DsyXmU/rVlm4M0Gz7on6driKkBW/TYATmEoDB0q
	 SpJnkHvnq0MhN5n0VbK4uD9tR38fhCDYRbbxe6WlIf7Xl4GZ37P8wGI+XX+qABdyGO6e0
	 NpclTpRnjuAxDrmQVQ5tloLxjuJaY+gv01/16eMhOujh1PuGFnQRJ3hMWgebRpjwryGHk
	 4AB9fdu0dwx7jtWDByOik5B8bf1EZP5dNpMSuUCPcjdxxQqifMhu/dty914eohGe8t81R
	 N+braeSw7a3cNuIJ5aNwyv+1VKkEIxj9y6CJtPMowUbt5kiv60jagdCbhjmKQLaUM6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
	b=Dbu8GXCnfD4114QYrccbeHXclnWqfsPcGNPcluecKQm9CABCsPDwnqWQQEErAVCo3K+B
	 iKKTVvrHlHhyq6oGgentLzKQdFBZghcgfB8CEsf/6743xxYI7PzaMEvuCFQQYS1Cno+qF
	 C9SuUiB0Dq6HEitZPeGNNo7NsbhBQo0ddmgSqmN2Eyh28gmX8f3FiZXLq8z/a/L+3CUN+
	 FnqsrUpXNSzwxgyWNX8/KpEF720s3oZ41SQ1FP1SD1Vpek/hrRq9e8Q7zaFKMVLUIw2jR
	 l2dljXQ3YIASTXRABHzt0ptPefR8YHWAwtV9SkrJZy7GvG43ngy5MT+Fg5B1apVEucQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pK6mWhkZ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2492606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2492606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pK6mWhkZ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6997425e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380347; x=1796985147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
        b=pK6mWhkZvGtI+mo2bYzkMKZVzSEwcVHaRsF54QRq1qHTHEZgFqg4Jv/PxHFsW2cP+Y
         6aOuSySv9GPb5BWlFMe7hKZuU616k/oo2uaHg/Cs6UGpeBcvij1mm5oEkiAaRea+w9DH
         DpKUMHPqwOdOPkNil0Xxy0EvyoO7kDFXUWUUnzGE/vabJiD+0iP7kQMPRMA3lRX2om0+
         eVxaNnsnbLSXOsjb4/b1Cc+w2t0GOlXMD4lgFMKApjghv7pSj1n/QAPxFYtylYme2ID+
         tDB0d2NQF5Fc9OfxKQ6n8eCIpoE5wyCsDcSoRR7ylhfHsF/f3lHS0h56D94CGctdlO+L
         2jHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380347; x=1796985147;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7Olk++pLkFjRSmN4bPO5XkSLiMXMGbSCTdr0THTXbk=;
        b=SdSvlM8QnrfJV6mHnf6BRybb+A3udqLJ3/IrAR2VW5bW1UYzaULb0owE1jwxa9fDAd
         aaCxtpKC06QDWrLSo/J4D7akgw+pQSeLMCWQ17GS0csW4ZUhIVFlaQatvXRa8ET8qKO5
         OtRCSeTUObArHXS7yuzsP0i356rY4bJJZfmDsRPpCVC/k4J/ZS9l0Z0z8d4K8jfguhSU
         j9KGXD3rTkdW3a/ByMSRymotA9Qb765kBmUdhT266Niv84ahOFrG7+UgeywcM8yaXof8
         kEVnZAOhuM03fNxN7Dv0RGgVumHOouzJHeiq4Zuptq3Kw+vRB21DeJGWSRzVHIlSNbh2
         7C+g==
X-Forwarded-Encrypted: i=1; AL+hErG7QydC/axOozSSocp2wA5aG9Kl3CpNFmft94xrZbj1puuaLMYTUQtlIeNd8TO+BI6zZlNmS23xPmur99M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IAWAuwOCpX1LdYQbwoXS/uXc+qluc1qA0P0DNdq1+wob9sPb1
	KaQa2lwL5ATn+EPE5KqEstqaZ7Zq3NfNyOt+cHWGt2AlUq63qq9qtzAG
X-Gm-Gg: AZFdTZcraQqBysDhCKfj+LfJBcJ31tmnOThJEzHH0nqhvFZVzcEArf/sUUcS/AUki0V
	ylRVWc2syU4FejJ9xano/8UKml6Mm9WROc9nAi7xIRwu1/+JduqEuRJJKLxZIw23xxTjEV4YfD8
	ZFegYGENylURQSRnAuSd2G+R98d8ojPLvFyNAeXncL4fcy0Ui7+mZlv+3mE+kk7yGzgyrLtQR0n
	NVI5BFD0o5pWkB3+7MBH9BOkKF8V0fkyrpM660whIL0JxI4Taruy1p8DOdWlMiMu4Ff2HVum0Yn
	+LQNBNpnzgIkJVh0/Vldgl91rPRXNUs9ey8LeZCoFBYP+MVfVqXbbC5D81iBPzDdG2onieBSaes
	HCduG1cjPpvtinJjqwfYNWoXkjETaotbhATCBdqIDWCXPwFC/G8D1HgNOv8LfMhA/9P8fu6ctDE
	30XaTejgMbkV012UbWBnUGnyOprZxOIGzK8xO7CsJBIvds8IOAvd2QdwvaTIGHSrO7nlCp3yQTS
	1W9yQWgjFKJeIFgyAKyxdzufRdLClQtXZ++KH+4RihrPSHQUYJYo6eCMjQC5BzgzGFYl9ofpWmP
	xRSFuoT2iyDmPqJaMQVrSPhSL1s+xn9Cj8ytQo/ZyQEYwtF0224bZS9y497N+fBgnrIJjrS15X2
	V
X-Received: by 2002:a05:600d:82e5:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bbeb8afe06mr28985035e9.17.1796380347133;
        Fri, 04 Dec 2026 02:32:27 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm1029408f8f.6.2026.12.04.02.32.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:32:26 -0800 (PST)
Message-ID: <c8ca8c96-c9b2-4f2b-860a-3252fb46f064@gmail.com>
Date: Fri, 4 Dec 2026 11:32:23 +0100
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
Subject: Re: [PATCH v2 06/35] mm/hugetlb: keep HPAGE_RESV_UNMAPPED when
 forking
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
 <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-6-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> If a COW fault of the owner of a MAP_PRIVATE hugetlb reservation fails to
> allocate a folio, the owner keeps the folio, and unmap_ref_private()
> unmaps it from all other private VMAs that map it.
> 
> We mark these VMAs with HPAGE_RESV_UNMAPPED, such that future faults in
> them fail instead of looking like the data was lost.
> 
> However, when a process whose VMA has HPAGE_RESV_UNMAPPED set forks,
> hugetlb_dup_vma_private() clears vm_private_data of the child's VMA,
> including HPAGE_RESV_UNMAPPED.
> 
> Consequently, faults in the grandchild of the original process can map a
> page cache folio or a new zeroed folio without any signal, silently
> losing the data.
> 
> Reproduced by forking a child after writing to a folio in a private
> mapping, exhausting the pool such that the COW fault of the owner fails,
> and letting the child fork a grandchild after freeing up the pool again:
> the child gets SIGBUS when accessing the folio, but the grandchild reads
> zeroes.
> 
> Let's fix it by keeping HPAGE_RESV_UNMAPPED when clearing the private
> data of the child's VMA.
> 
> This has low urgency, as it requires a failed COW fault due to an
> exhausted pool, followed by a fork(). No need to CC stable.
> 
> Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
