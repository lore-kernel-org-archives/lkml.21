Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267574;
	b=vm4v1JtP6gEfkTsCE2O5RODBsdLuIM8aJVZ+5gSxJOfIfDOi2Drm+wYMZNn6YYatZCXp
	 11qJuRWVRfjI4RO1dsLF1lK898JuRWVK7jXWpjcNiO6hcHavSgsRdFX+a68gidUBcTZDq
	 OlkZvjun97m7en1I1iMq/8G26oaMrOldghOKM4JeLKvasdzVAJao3/3Nag7Ed1ULJ3+fL
	 0HKZipewJNKklNfCqLjRqdVXDzPeNILjMs2QoHkLDy6WfmJKHtrC5CQUT5DH45TfxENtp
	 c0Lg4T/EUvQ8wcKVsVfYIulCAoCCfI7JB/nj8Vcx0Yse5bRV0aEr/jxait/j5DKdyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=I74qjv4j2HBrRpL6z/Tl5eAuzst8RWxUjtdZIFRZDmw=;
	b=G3DBG4eZ06jWqp2OwLmQP0WfyZI2hEwoyk4ZCSD+TggKc6HjhC1621O4uCAhpZeES8Ks
	 CEbwCZgE/3vunsWLGT4VQIUkkTmeIfmJBf0b17b7gXnSNmBPUVSIlq6Hn8xvRdo8PDCkN
	 8v1vWu4GxQN/cuSs4f7DzgGxLXCKaIQ8bLsdJ9uDCKeT5I6WNFKm0b9eB2ilQ9qlZdg2I
	 ZRE3cqbVX4lQLGETQzO5xDohQZaxqcE0viggnm1wIVsjpXF1T6FCyufrAVWKpgWTDhWIV
	 iNUv8skFK0k076vLMuMbez5vL4cgLNdvFat5flwPeuKwr0RPkkIseFbGpMLMxwVQq7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=NfLZzJBB;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1E8606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=NfLZzJBB
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b503e2a87bso35034617b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1797267572; x=1797872372; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I74qjv4j2HBrRpL6z/Tl5eAuzst8RWxUjtdZIFRZDmw=;
        b=NfLZzJBBHrJs38bJNiWNcFFjYTo3yOuNrkR8CTk52LVv3uHLOaVw3lie3q/jmxqgAw
         JgCGbhdZ685kv68H97UwczycsUWnxnipvwsJDH8tyVDMNjLVEkOeaeDAcsptAzjuyJap
         W4sstd0RzFV2MBjzhZXE6ZjlXDK3gWk/s1E9Cep0/kX3PUTtlUqtL49O53dV25L/K01o
         ofpTwcSv10BYtbzb+Z7w05D6jToJzweAtL+jL5X8ADgp3ZgDc8X7WjEzIGmI451q4piF
         Z6Bf3M1sLKaBqrX3MJrHalzbnPpP+3qXic/Bk6roNFn2HcxEmRQlGO7bZuPWoFIplpbD
         YKpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267572; x=1797872372;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I74qjv4j2HBrRpL6z/Tl5eAuzst8RWxUjtdZIFRZDmw=;
        b=YkKShe3r/XZTHsUyRhTjC0YguAxSV/ZnpREEIW6ftMMBV3hpmvY5Ko1hOCytaRindd
         mi6qZ75edMVj8BDDXd/n2tGMqe8T1N3yFNSQqWgaIkSUa5SAqJBJIQKMJLqKBSgnC9wv
         WTdm4cGhXdqVaEkjn70z1JJ7Yh5+v6eeXeTQBlZYGptxOweDRgcpVHd2TLJnbnLTI6AJ
         tHctO3fRjDOLR8gMjm7GxwlY6JTsjnZrJEgu+J2Eju6lsml8hXR9lBBgWZsj0aMBptSJ
         IKTPj7uAbxvYX+prv8JYsSxJZQqW6lvXMiILBn32mB369fad27D6yRxThBKB1ZEqAxIg
         392g==
X-Forwarded-Encrypted: i=1; AL+hErFLUU4LS+Ymie8uG+7ZAE0fC975J+MjBv6C7l7wu2GARDg3OHw9rywlX7ZIpV1kJaIlEtfRb7BIF2EqY2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9j/ufUuVuzi2SkqZzrjejKdS3wWnPd1DBU+SNvsIO58mP1HfL
	6FPC/ot8MCXrs8nSufZ9eVw761+Ncjn6fX3htsF/m62vq9m06k93dDVM00bQFK/kRNY=
X-Gm-Gg: AZFdTZe1dN9QtLZsotOQJsWAxmIf4aWt6LZno4tDn/o4ztro9D1q8L7zXH22lzL8/Xh
	YBPFwzNVLGOtNuthEc0W6ZNIwQDc7fwwAf51vXHCx3Cyf4dKl3SimUjsqR8SlZiiugTgSznejix
	bDEQKd7aEd4PM1f+Y+sluof3STP6ogEXb4Zk0x+tcE9/mluASQk2NMTgLejpKUUSOuK2cY3NgBl
	VnxthHS9IN6qIR/ms7RH1tpJm1RqcZJhh1SXPXBf3ZUxaOLOr5VlEHYJUDFMKBH6+L7xmTFD5LZ
	wzKTlUM6tAMUlvTP7bYy1ISdfYHOB3y+fySxUlG/R2JbhxbyoWGD8RywFJGP5z0rVJyY9vvBUYb
	rkKmr1FRRS8b9UQ63sYHYvgbymTnoymd0iwrv/7qKuJU45DpZXziXADkw7Lgdlq+bN7+mXjOMB2
	6S6arld7yhx4R41Z3McvKSCKrPNWYw7bT/rbpguk5Z5gUaR8TT7XlMsMCnjQlmTByRxTV//orLQ
	B4dw+CZ5ktg2kIyCL9ifFcN/5YhtHtTh3KUMrgKFFGRTbJKmpO3F+WvURlXbzMlpy/yF3eqyDyX
	ZPTwJENv3ljihIFF08njP2v30NXpW7qB2/aBsCudu9fjBefk7fcQ4dk9XZsuK1exaVPbTQ==
X-Received: by 2002:a05:690c:60c6:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b7726f5cdcmr34411027b3.28.1797267572374;
        Mon, 14 Dec 2026 08:59:32 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b84112dsm27573837b3.30.2026.12.14.08.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:59:31 -0800 (PST)
Date: Mon, 14 Dec 2026 11:59:28 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
Message-ID: <ayAgcJRaH1a0eI_T@cmpxchg.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org>
 <ayAS-KtHz67wcL-3@gremlin>
 <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>

On Mon, Dec 14, 2026 at 05:45:32PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:07, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Dec 14, 2026 at 09:53:35AM -0500, Johannes Weiner wrote:
> >> On Mon, Dec 14, 2026 at 10:13:17AM +0000, Lorenzo Stoakes (ARM) wrote:
> >>> Over the past 12 months 189 series touched the zswap entry, drawing 893
> >>> replies.
> >>>
> >>> Chengming Zhou - 2 replies.
> >>>
> >>> Remove them as a reviewer.
> >>>
> >>> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> >>
> >> Chengming is very good. My understanding is that this is to prevent
> >> the situation where people send patches that go unanswered. Since that
> >> is no risk here, I would prefer to keep him on for a bit longer.

Sorry, let me elaborate. I know this isn't about judgement.

> I don't understand why "that's not a risk".

There are multiple people on the zswap CC list. The risk of a patch
going completely unanswered because one person on that list is
low-bandwidth (right now?) is very small. The cost of keeping them is
small.

The cost of removing them is potentially missing out on the odd chime
in from somebody who is very qualified and competent. (Plus the
social/motivational cost, as per Liam's email on this.)

I don't quite get that tradeoff.
