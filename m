Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189883;
	b=oL0kN1vbkM72STG5F2BkcjGetHKdiZVyXJFYneMTePfDasibSw1TUlr/1wpAe9wmSsTq
	 G2ykPfTes8BQRMGO+PxbMHhwUhlDcyjoEvTslAVhIKDK4Kfai3u2KwFxbNJ3teA/E/AIF
	 jMTDuN2zej9XKMEGnHl0UsKgMfIv15/A+dQdS20+xHb3ztrD+3Kz3sIxjMo0mFcIqNzvW
	 qIx+P/GHpWLOeWC4ZlkpCeVfv8d464jbNInJhRQ+VQk6WAlKXxQylYbbfOSO2xtGGgLqG
	 phax8korVw/5gSi6BT6V5kfuPXSXy10IJTLI8WXzkGo8L1FcvU9Onqqwv4orsiZp4bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
	b=2SdCzCxxNy4jwavzCX9/rhzNxOl0yhTZ5+9vW5eSTp2MG0+KYUNv2/1Iua8Q8U8SPcYA
	 rtBKwLeMbuflpuMh6+ZenRiKw++m2Qju8akzqYj+s76Fh5Rqr300SrF7RwacT3y3kDesy
	 c2SG3BLwNFH75H8qfNJHsc4JrfCEDGYdeqGwchjWqL0wSfvH5jFX1ITuY9od8AXtxRYvW
	 jzpDVxVG1WDNpg3TbIobpnwbS2ATPn3LCcN0eOJeMk9gx1mw5DGPviB1yPPwEYIwOisZ7
	 LPeIsp/o7yg1wV9c7GMF3OlG4FZS2sIiyFzLsHqzzX1mKjT9xi+9RqOHnKsbPg371KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Auo5IoOr;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7872606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7872606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Auo5IoOr
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9213fddb596so98126736d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189882; x=1796794682; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
        b=Auo5IoOrDp/cH0x/yGmk6LqhYrgztJ/IaYwRE4mobT7gh3xUeJY/aZ3zMYkWbPJ2OP
         TCK06VGAVJLk8jJfBge0MkZb9Qm9T0uPBtBeOTXjANtkSwDMN8gWxr5zHVA8N3u2ANpb
         O1K7zPaIGIzHF5lRwsnmyFWzkmQ86549F2OflPrj2B9wOi+R0AF+cnHAoKybNP+xxAbM
         TmayGcf7oaMMeycrdZI2j7G54LVNCeYHraDoRmWxaY+2I8nDy8ID4nvhSl7686urRbAC
         Yk2JTz9zuy8tFlsGP3MYni1CgaIckcZvZDKLDvcw5/vaz6QClM02yvI/gE7bMxf0aP5+
         6Erw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189882; x=1796794682;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NdGrz8BV2ysyz/qafWUNLswoBXPsnaQxaBGksSSkJic=;
        b=QsTFS7HS9IMXyc1LcR67+N3tXvTn4g+O1yfmdqOJR0v7nRJTDWQsjz+TaqOSO11NYm
         cniDrNddsGj15X4LRr+oNzXXWvftbuAr+xbClxZ+RdlJyCY899hIIRVTyeIS80kkfQPR
         16WYrZF6+tkbTcEQreQHm1PgpR+RNGC8nimzCCYwHE9wqdftkkJDLsL9ft7/Phv66F9x
         1gkz+8uieeKY5IGqEF3v5Nmmt+OwHG5zFHEEn7YFGg810GQjLhHHKNBrZlWEm+lDdwr0
         iVROK2Ir5aPUQ1e3/QATMVqiEAnj/WfxLVQ49BVaiD/hmNTvS/BG/P89+rsIpnnl90Je
         Zp2g==
X-Forwarded-Encrypted: i=1; AL+hErE6nwmnfG1TAtDlqNgNsinJnOoPz09Q/2jCMZulSFdy3lEmHReRURWQC1+Cx7wDVXqsF9m9a84fz1ZEMYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z81Y24WhERJgFet/LnuLhq5XTAbhj2Xno9fEdGBgSyzO9sgxsy4
	mbwdClRJmK09i9j3plq3yFyBEEmO6Jo6YyqMmxtX9oQisX5kyPG3ohfy3EUXHK+Mngk=
X-Gm-Gg: AZFdTZeQeVQOr1wkpQvP3yQ9cUSmqe6o9C6jztDqvOpW7UWhXdfs/yXseNKThBnzrHC
	06C5LPpmLAGFNs+FgcI3c3anFFx6so8yaJbhJjq7svcMwj3dz6pxMfH+u/x+T2hu1qH2RAr+g1o
	UvKtk7UOR80+uNqoLOtYyW/zf3hE5SBA8wqmRkQkFa2wsp9RaLm4gDI1tVCF4D8FgeD97Axixhg
	qtEgErrVU6u1Mbt8ms5rWLhF9zJPGqJUC42p8Xw/V4KrhpPtfMfneZM93wIJMQq15VHmoPbOMdY
	k9LG6CUZeDggWUnovzR6nrKkkqUQ1yq3YtjltEUmqpPDAV6NMqSJQs/yII4OfjfSFLLD22W60Ev
	orGTPXjCKP8zeGIAjnKe7xCw0niNkYv3biVBa/LFZ6KNZP+6TReWGQxIh+05FBssWa0H75axIlQ
	AFhcXmrGMBUE1bRSmLSUdDat3z26roRMVHDL6fA7f9ok9q8GqgcUEtWHHe4/3hW1Q/UKzykFddO
	lSbwJ2PHCKxrJuCLXm3gumuICqq65sTM6jgf5Kw+1mxP/7Yrju7RmWdaqQlXW9lx1g2iSqGsXW0
	JSQXTUHChc1rU12lg/ndraoy7kGKKsr5kDQh69gjGCXbXO8ziVX5nFybe3o887ijExi7mq6BN1N
	6RCcRLTBRjWImFQlBhIgyi0ioeVsm
X-Received: by 2002:a05:620a:838a:b0:93f:3120:6c6d with SMTP id af79cd13be357-949ba9fe6fbmr6992320785a.35.1796189881707;
        Tue, 01 Dec 2026 21:38:01 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm3001625085a.11.2026.12.01.21.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:38:01 -0800 (PST)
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
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:37:59 -0500
Message-Id: <179618987921.1767256.8729691793498955965.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

I enjoyed this test.  mapped 16TB sparse and the collapsed it.

before: 4.5 seconds to exit
after: 86 microseconds

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

