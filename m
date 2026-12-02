Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191885;
	b=CsIgjGOifACy9yzpkHCQXam8u490l3Fx5HSOfaRR1iWOEt/96gkzeLpBkzwxywiFkBTA
	 +9kLzwtUtqr+BDtjwkAj1DCZugYc51ai22DqxJq4OlKe+j3ING7uv4B1ydPD9H/KsfdUR
	 +grRoaQvlEIMs5bXS3j2nOdj+qFbSspCau89CfYtk8YMNWiK+PRSioDAMYMLNwM/HIFZz
	 LvKZhFg345g9+QnYzC7m77bCRhA/sPrV0/X6DP7MCJdP7tB3j4BWvx7Xift1SJeUh+mGK
	 ffULCbhyBk/FfrSCXbtK+rIyfuYjTxJjpKJ6yl1dccHkQJlqYGfOIFSJIfAmgkKAXcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=+DDSuT9JtnEpfN3/55M7zaUHmfC78TPj2jN3HPwixwM=;
	b=5HtBsqJscNSsJGykT7iuAiRy3aOp94iy8aD8G/agrroxNg7govl4Z6XgkyIMgeoRI6Tw
	 8G7mraL4fbdOtne0od54Pq87qlSsKTKkA3+q+op3YsHOzluquaHjmsyt57nEI4S7icVb0
	 UV8yQRJAl3P4+xjrZFJiXu/Nd6J9VrfCzLxgsDq0GChQAz5ODAGPpLVTUqwa6YtPefXvL
	 BBE4K2/tPENHMVuEJDBRfx8CgiFK1MvL3PUUq2D1KiHiFHqrcQkr+gxogDOhiZu4KKZY/
	 psyxHLNp2+0uU5s6a5MkhnOLJqUmzgYQpRimAr1DK0xQq2X8aLEJRS7BpBOT7LDIDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VDUoAOgn;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B57E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B57E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VDUoAOgn
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92182125ec0so69850666d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796191883; x=1796796683; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+DDSuT9JtnEpfN3/55M7zaUHmfC78TPj2jN3HPwixwM=;
        b=VDUoAOgnTFnfYsJw080tgreFDll0XaKjlMCWJZUjoUYXdHMIIZBbGA44H5XUYbHqpo
         CYuzpOcY9NHuvVAQTNTZM9JMggIZZHPg7R6tfoq/uaU8gi4bJRu9PpVT5fcSdN6iEhC5
         LOQFQG/YtQJMUym81+JorSxTCJ1P2LrzEx5DFyVHhhC1TOJ6Hb6IrnfaTSTpab9eL3Rq
         bWpvOJS5TPBEJjJXi6yuvtbhBoQQ72vg0tfDSeRY4i88BPmJ+xljV28bF/xXLAgjW8uD
         j3oHrwyXFu9DoPCnut0ilxGHHWNFgOSGQGsrYiaxqSR62I5bazTtyw36H1s2BKs2G1SX
         Ltsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191883; x=1796796683;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+DDSuT9JtnEpfN3/55M7zaUHmfC78TPj2jN3HPwixwM=;
        b=aIMd3TdEU4FMdS8Ybq00tmTmd9ywiwCQujtjvLTjlbSCAKnCzSOtO74xeDV6eZP45Y
         Dn3qUABHt3drHT8/r8D3EN8iaPOF57ihVwOJPKCh/fo+kxXbLm0m+ZCbseR5vhkgrPAK
         jrEl+tRLyGNHc2RarwMy1vQaGw8LChAeE8AjrvR0c18WYSOWCYENJdayv3fnxGSdgJH9
         6y1MAbxzsncRQJ/wSYj1hh7dSKU6RIPibsOB4nzcT7HNOE/uzGi3lVHGTOH7b/9noyR+
         VmMqG7cBzpArTJxlWR1yMBG3c+GhqMvTUykFcO2/hd9tYZka/rpjy786kRkOYSQrJ2Lu
         qdrw==
X-Forwarded-Encrypted: i=1; AL+hErGm7EsxyIR/+AQplfvbwl5Z6SegitaspCjH7QT9yHf/zoqU6tgb3+4N6nRGcpv+V7xSbdp/aKBrEGHw5M4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/MUbQgEF9/VvXtKrXptQwh3v/QyFL7O+9LCdbZRd4FXiRIaQ0
	x9835DWAWLwEZGofyrLxhdmV+sJVcaySEr5VNhmU7SKfE9hsUnxTfUoJ9ULBTk+Ku2s=
X-Gm-Gg: AZFdTZcMlMK9AmSLgK2qEj70jH9s4/4naP4PYM8+VmoupUd5Bgi4KWkRwsT7NE7xPDc
	tdce6wfsGa5RPGEq/Hf4vIbQ0xUgEbFKaMN7iD4bKrdLZ4Y1x7VqOQNm/gQ8kRxNXUr2j8tAh9t
	E5W5g4w8M8+ZmHTn553amGVjnGwGeG68I/Q17Ub91FY3v8+q9dVngaTEZfxkWpVRfLV/bAJX6mM
	E/2KrwuRBRlhpTC6e7s04Y9jQBUjXJrXNUktJ/96UfGvqyzbzPTV/IrvKFQFtfrpGrW3Hh1Onfs
	lMMjdx59qrm9prwGbt/sPJ9ZHV6e4ouahRjmYceNcpVMq7+qQMom3ZSCJwR44DSMCOteXGI+AwT
	9Nl2cibEayiTWM2I0AtGg+8KHhvOy7nCK1xbrNjDU8e1kTmezHaURSFM+GxxdJAqBxQA2DEvrht
	+m1NKLZnFTle5iFYQrgAZYtlWjWBBcI0R2x1sHGd6583hWrHTbSqVmRpl2+QMNT555t1wD3YeRW
	XCFM5nVbR+AZgaTRMVsRoaXtWC+oIimKw8BIogKtpS85t9UJi2ojwr3OtQxRhmKefLUk6zk7QtE
	j0k1tR58pHoi8fMTp5pWGwnGAUNmiFfWrFfXO0eQZKcxo7ry+YeZ1uPmLmHcUOac04f+8dWIVbf
	6CWkvXvE=
X-Received: by 2002:a05:6214:8616:b0:921:1ac1:34e4 with SMTP id 6a1803df08f44-92134aefa1amr744136846d6.27.1796191883530;
        Tue, 01 Dec 2026 22:11:23 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349ec64csm344214616d6.28.2026.12.01.22.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:11:23 -0800 (PST)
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
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <acd04edd-0f97-43ad-92c9-326f0272519a@kernel.org>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
 <20261201193049.294531-4-joshua.hahnjy@gmail.com>
 <acd04edd-0f97-43ad-92c9-326f0272519a@kernel.org>
Date: Wed, 02 Dec 2026 01:11:21 -0500
Message-Id: <179619188155.1767256.11684456330742947919.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 21:12 +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 20:33, Joshua Hahn wrote:
> > On Tue, Dec 01, 2026 at 06:58:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> >> Over the past 12 months 282 series touched the migration entry, drawing
> >> 1,328 replies (182 series, 772 replies over the past 6 months).
> >>
> >> Byungchul Park - no replies.
> >> Joshua Hahn - 5 replies.
> >> Matthew Brost - 23 replies, 3 over the past 6 months.
> >>
> >> Remove all three as reviewers.
> > 
> > Hi Lorenzo,
> > 
> > Yeah, I think I was definitely not reviewing as many migration patches.
> > I've definitely been more active in the numa placement section
> > (migration and numa placement used to be one entry) so this makes sense.
> 
> I think I just recently split these:
> 
> commit 711d886fe76e28854814759f51ee175e279ef8c7
> Author: David Hildenbrand (Arm) <david@kernel.org>
> Date:   Fri Sep 18 18:34:24 2026 +0200
> 
>     MAINTAINERS: split up MEMORY MANAGEMENT - MEMORY POLICY AND MIGRATION
> 
> [...]
> 
>     Let's split it up into MIGRATION and NUMA PLACEMENT.  The latter is a
>     better fitting description for mempolicy.c.
> 
>     Make a best guess about which pieces existing reviewers are interested in.
>     Move the split sections to keep alphabetical order.
> 
> Maybe my "best guess" was bad ;)
> 
> But it highlights one thing: we have to be careful with reviewers just added
> recently haha
> 

eh, there's enough crossover with numa and migration that it seems
reasonable to keep them lumped.  spreading it out too far has its
negatives as well

fine either way.

-- 
~Gregory

