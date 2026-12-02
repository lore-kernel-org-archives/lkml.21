Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189782;
	b=mnlSH3WLRrUVLoT5dSPvIw6yv3jLWwWByd/5f4oOFi12jfDpGVGclQwXQK4POPrSdu6U
	 4um3sIe39qn7+qYh3XQURXhJM5sq15u0rBcm+ady2oag4tx6EVAGZVvMCNTU2kHltp7y9
	 OVWn7/fC/oLbNfKyuf7ITfBuL1yDGctqMkVSs78Jbe3g3YJzSyzMHKK7PFKZmr9hwyTXg
	 XjHFu6U2mUzvvqk4pITRSqplExg79gH9uPMz1ygsdnR1xDjt1q4TiKuhPRXssHtCpsWAP
	 FXoigG8rDnFOTPGKdKtAToZDJg359209Sei0Dzr1dQppR+y03MLlMQnqf//t1DSMUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
	b=Bv2kVnCEJO8EVTNaxm1Fy2BmSPzP2aIoPBYveDXwobQAaJLo2r8UNg2yjtO9+TNUaydg
	 wHA7vcPH2piYMZ4JIxEZI0zKB6hBVJzcE/C27YVXjzyU9L7/GzcbwowqNfJ2awN45vDed
	 v8Im4zhUHci0aazB2GzygaSiKMYFia1ePy2/Bf/MSvT34KJSuehi7cRoqEseZOtEaYaiN
	 mRfWIh0Hb2xGo7+B44unu3uoYCtjdA3jvB4Mr+osRNKVqAfCVKzi0Q2xk7eeKHR1rmpTi
	 L9P6XcAS36jlNjHGxXz+0RUgiyTUEHYME3AlXqZoqzKeoBBTpV/UnKAh5TZfbecr19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="cT/SZ8Gj";
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680A5606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 680A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cT/SZ8Gj
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53639b8903bso152704981cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189781; x=1796794581; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
        b=cT/SZ8GjVUZOq8mBd69DYBJ9Zxjt57yWb9NH7Ryhb8edJsRPPoDe3eTCHhkepfNp3m
         AkZz+Q7rkSh1hykjieHEe6IlRQp4EfqXm23tlrPFOid/jI5cN8RWfX2ePurjEyvA+eFy
         cXM/gs2zA6KHUm40LhZz9uAhXidCHnutUy7LmhjxyCZs7NsjMtvDjthCygdYLAvMRS0T
         bNYn3PVLh2HgjQdSeqmGunVapihssRFKxnyu6LNl3+VCQc1n3T8SYZz1eJ0IHngqRYPo
         LdgnMjATi4Q6fecYtHeOUGf6aYktKp+S8r0tdzxSVI3btQfG5Ulq7jmild4nDP9Lqjuo
         CODg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189781; x=1796794581;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
        b=xJBmYvolvTKtYW1mJFEDW7gt+hJI8jSLvO1sT1Knb2HNq+bF2asVjzkd1p6exyDk8r
         X/y46ItzMwiNQKTWmswrEmu7lR7ljy8tpUDQ0YaqLtmf0aIZxWnH4kK7UkTBuGvGIfht
         /9sihkhGPtI2yXLHfIOJXlJV04/UjGAClVK6f2EJl0k/wFdYQeyccWhAGFnofMTLISH0
         NIM2qkGycXLWUNv2B1Ed/s+g2Jew7R5dcn0z/76s5DcLP3slnw9mLirLyKBTs9vZYaBy
         bHWFjYP5ZdZA2cLs1KREsXc0+a0r/AXVE/4r8Z+EFMdsjiClTUqn3SLuPXbwT55WQviZ
         WovA==
X-Forwarded-Encrypted: i=1; AL+hErFcN/P6j2mWKR2iU1/vM91hwU9dznWerkSgMegVvLCw6G6GO+e1jTH3IMRlAcAGllXZiyoNv1jCuMfo3D0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VbL1x6bN0X/n1NsNnQ4Q8/bLyFV7Un2+z/NmaiJmmKCVdbaYy
	it8rerSCft7H2gLYLyF9qYk+o2THYOg91g4ttyA36ZdnFe0LeD7zhzjylwXbni/1Qt8=
X-Gm-Gg: AZFdTZcMttMe0+Q3lx6iH+zYTGmoTmo/ob60EmWWNEA3JIztJ4chSsT4GhNqG17fdlf
	W6t93qHJKAzhz+w6GlKpHcSqI+xdiIEIaqxbi6MP0jEUjkBbE2LdUYgSkFeUOKDPm0UKqUbCDae
	MbDiH4hOq3QvGcruzoa1aEGPVMLBR0DamTABgjxSR4K4+UJzvV0CgL35P//c4X2/28zim17Lzg3
	affgPh7ZdwOaLSV1z+RVTwMHjEc0zyNXXyr1Ge2CiMwjN3/8wJoiWxcn85SMcc0TWzJjGuF6ChD
	2RTNIZ4M1zZHKRRr67JZ344YAwqfFnA+4GZEEs40fewRm0R+KSRaqovlv9at0z3c6kS7Wdzob59
	e8kUA9ETjqfy0W/IPZugWDubYQHqrXibx1JTq9HKNLH/yZQ05dPobmFco8KLZm/8ALKSJ3Yg2mL
	nxJO+NH3bwJx0PqUejcxWoq/hzMaHsLAner7EiTk+RMwtnyNBzq6GgG8qF2wMHUBcvoQAx/9nRw
	Heyl4Jiv99sgwCm2KLfA1nEemEu6y4Aq4FH3xr/Adqo+L4yOGhvTYOKxvgFbL/K3WKqWlq7xIRQ
	IjguDufvYZN9tFv1wb2GP2DOWyB30n6zhpd859xdw56zXfB2Qpun0XNVE6po5ARpIZRWNhIVHLk
	Zap7w8J4=
X-Received: by 2002:a05:622a:a38e:b0:55d:3576:dfe1 with SMTP id d75a77b69052e-55d6fce27f9mr601919781cf.19.1796189781434;
        Tue, 01 Dec 2026 21:36:21 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm241148926d6.24.2026.12.01.21.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:36:21 -0800 (PST)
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
Subject: Re: [PATCH 09/32] mm/khugepaged: check for uffd outside the
 i_pages lock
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:36:18 -0500
Message-Id: <179618977885.1767256.10130010747849968545.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> collapse_file() walks the VMAs mapping a shmem range to check for UFFD
> missing registrations before filling holes. It does this with the
> i_pages lock held and interrupts disabled.
> 
> Consequently, a large number of mappings can cause excessive interrupt
> latency.
> 
> Let's fix it by moving the walk before taking the i_pages lock. Hold
> i_mmap_rwsem for read until the retry entries are stored, and take it for
> write when registering UFFD missing mode on a file-backed VMA. This
> prevents new missing-mode registrations between checking the VMAs and
> installing the retry entries.
> 
> Move hole counting and retry-entry insertion into
> collapse_file_mark_holes().
> 
> Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
> inclusive last index. Otherwise, a UFFD missing-mode registration
> immediately beyond the collapse range can incorrectly prevent collapse.
> 
> This has medium urgency, as unprivileged users can trigger it.
> 
> Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Was able to reproduce/validate that adjacent entries in that off-by-one
overlap can now collapse without EBUSY.  Also validated that actual
overlaps can still return EBUSY.

Hammered on the exact conditions dealt with here so decent confidence
this change is correct.

Otherwise seems pretty reasonable to me.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

