Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162708;
	b=011IKyX1Qz76DYtITNAhqiNsFqzlo/ENMxO3fGUll7EJMaqE5VlNQ3CoXXkVkuSqQN+r
	 BNrZlLz6UyzPHsUYwKShREa5921VbaDCsEA9DPjI03Z8ImzAakGgV9usEjdY2CjTiKFz4
	 aKm1IffsaxB/cifNEpWpHn/DUe1tT70Tp+qy2bGMllSsZBQG5OEXZ+fDiKgPddsoOlG2V
	 Q3NLLOWafSPmgyRIzWNrOQzkxR+E5pqALB4sbP62p43JvQw5bq/2zQeqQuCfE9tAvTdur
	 HsXfJVy2gihDTvKYoP1gjwQxJBvPOed2RJnv196IrblA2w4NcwKtFNnKRB5TWwArSJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162708;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2E03mCGARyAE8akHbyePNDJNgHP8eko74kzWEYU81HE=;
	b=QKgefS5qrxUc/cfYDEQEWeZzgaz6WdsPWuM0gfEAXga6ih6dXMhp18PogES6WDEhA01e
	 /N3TE9ac2kf/bj4MGQl1KOaSR8gWmBps7MiKlTyTnt6YFQvr0jC7tKLmcSva0v9xs8o5S
	 5cqF6WFw6zYZlnESTY27t6I/BfrFOcvwHkRoFDbiM6Ok77jgOdjwOXOZYq9Xexx52RBgL
	 gjnrWtwWtD5yeuxIWexz78mYM59RMCxzcywokWo00tzKsCIhlKKWIVKZLck/q48T37/5P
	 psHDZOnXJHzLna+xtUAKyU0hD7ZM0quQWOkyHpQ0yfKthSywqjjd74/i0NDS0eHQs0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AMlDFQHE;
	arc=none smtp.remote-ip=91.218.175.98
Received: from out-98.mta0.migadu.com (out-98.mta0.migadu.com [91.218.175.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB25606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AMlDFQHE
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RejZtLP49lDE5Y+TU0PTuj3bIcgT6ql/KKfA0lQ1lEE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798162704; v=1; x=1798767504;
 b=AMlDFQHEE9r2GPSVOIQ4XAIwwcHH2Mrdj7xovsw1Q7DdCvQyZARSzc40eZIfGVtTIzHc75df
 yGjE927eJENl/P5c5eeLmT1R6qPE/b2Z0YYT57jZiRYmAzu/csN1qkWPLp8aC3z/6TsfPrppW2Z
 1rtdZ3XoylYzkNv207pps4tg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f9629d2d1ea5b22b;
	Fri, 25 Dec 2026 01:38:24 +0000
X-Mizu-Trace-ID: f9629d2d1ea5b22b
X-Migadu-Flow: FLOW_OUT
Message-ID: <b71160f2-a346-43da-a600-107baa1a3fe1@linux.dev>
Date: Fri, 25 Dec 2026 09:38:16 +0800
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
Subject: Re: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Barry Song
 <baohua@kernel.org>, Kairui Song <kasong@tencent.com>,
 Bo Zhang <zhangbo56@xiaomi.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
 <632a7a60-930c-44e3-8571-67c0092d3eeb@linux.dev>
 <20261224031109.572022-1-liuxiang.277@bytedance.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261224031109.572022-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/24/2026 11:11 AM, Xiang Liu wrote:
> Hi Ridong,
> 
> Thanks for the review and the Reviewed-by!
> 
> Agreed -- folding the kswapd protection calculation and min_ttl OOM
> check into lru_gen_shrink_node() and removing lru_gen_age_node() makes
> a lot of sense as a follow-up cleanup.  Placing it right after the
> !sc->may_writepage || !sc->may_unmap check (before blk_start_plug() and
> set_initial_priority()) would also avoid calling out_of_memory() under
> an active plug, while still covering the mem_cgroup_disabled() path.
> 
> I'm happy to send that cleanup patch once this series lands, unless you
> already plan to take it.
> 
> Thanks,
> Xiang

Thanks for following up. I haven't done this cleanup and don't plan to take it 
on, so please feel free to send the patch yourself, I'd be happy to review it.

-- 
Best regards
Ridong

