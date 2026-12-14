Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232053;
	b=F4taLkMSFQ0Lxqjr7O0kUbNFpEm7QHv7S+F+9KJf+t5CVIQV+uDYqGuFsgG8rqIq2cK7
	 oh1ydzLS7gZYFD0hn+GF1vMKNnq6qTvEY4fgeRBy4jf3XDjuZgM0Uic/xGqMv4/y0LeAM
	 9an7o4KAV2MlU8xHhgJHhW1LyT3d7WNkrqnL2U1cGYsLfDRBhsHNb+mrWSXVKaOQ/FgRE
	 RpCHGaYAoWnTWX2gAHvJx7a7TGXZQ42hEsh9GcKF/6gbQ26sabauwmQExj1xKLJeCn3jS
	 4ZA2w9aWUV49KQOJx3G1FvzL/yvNlogsU/SYKyHmT9TskWZNnjhQYYoJNEpWJZnSMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232053;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Message-Id:Mime-Version:References:
	 X-Original-From:In-Reply-To:To:From:Subject:Date:Content-Type:Cc:
	 X-Mailer;
	bh=XFR0jkxmNedg5Q9cbyc5yMQDxTU3BfPl9wVMrfzwzh8=;
	b=krwdHYXSo2KbTZDNY7I1086RYSucfdgsW4CzfLDJp94W3HfwYbYOGiGWlorq5YOnQHb6
	 iGrn1V5N6xpT9CZ5EPYTmHVyV16Cn+y6ZDyK/MbuYaurOsqOKhI+GKuZIx6gXyQtbt2UV
	 M3SSFeW806BwoyyEulxN/muwfC599v+kIOhQ8GgfEpPu0TispwBl7YPKbh+pia6yBRMk/
	 6kxKYIljiR2HNpSW2lyr/ahwupcb5H+x1Kz1+y20AqTQogXm5FSLhL/oOofYVskBrC7HI
	 8B8WV5wfmknz4GuGHymzPbNqAWX632QS6+lUme2cNPkY1C7LFgV70l8Z33RmQFVB8Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=CeH6hBzC;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7690E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7690E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=CeH6hBzC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797232046; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XFR0jkxmNedg5Q9cbyc5yMQDxTU3BfPl9wVMrfzwzh8=;
 b=CeH6hBzCA8+DN3ax/18nve668dAKFyv8+N02uWv18L1Myyt4vuOVxdDMxmuM+/NimQgdM7
 lqTt4/nIzmfTEOVqTiqdQzKR4ci5PX4ggNkhTAkdtRudhc1tTf00SA0JgGiFeFb0owsVky
 41BqnnhFy8XCFQCqGfiSYpVYOgDNFntGa8pN86lGQVkXfBqa92+8Izs1jfzxIP9BN0RYer
 qZKUem/DZqKRUH/Tg0Be+Hf7K6nnYhdpxx9Xmut3lGbKym6sKRotWqlGNQx5M8xUm8N+ke
 nk5A3ComIppwnEzzBUBdlDNTANzXSZb15c2hECmA+GvJPjUyOv6SJpSQweHQRw==
X-Lms-Return-Path: <lba+26b1f95ac+e10eaf+vger.kernel.org+liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
Message-Id: <20261214070707.2990967-1-liuxiang.277@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com> <20261209143133.4163015-3-liuxiang.277@bytedance.com> <CAGsJ_4wO6MeMSabn83jbZb25Wbc2jiCNo8Qo25AfvUfMTsBh1Q@mail.gmail.com>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
In-Reply-To: <CAGsJ_4wO6MeMSabn83jbZb25Wbc2jiCNo8Qo25AfvUfMTsBh1Q@mail.gmail.com>
To: "Barry Song" <baohua@kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: Re: [PATCH 2/3] mm/mglru: decouple min_ttl OOM check from per-memcg size threshold
Date: Mon, 14 Dec 2026 15:07:07 +0800
Content-Type: text/plain; charset=UTF-8
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Bo Zhang" <zhangbo56@xiaomi.com>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
X-Mailer: git-send-email 2.20.1

Hi Barry,

Thanks for the review, the Reviewed-by on patch 1, and pointing out the
Sashiko bug report -- I'll add the Reported-by/Closes tags and quote the
relevant part in v2.

On patch 2, I agree with keeping the loose min_ttl semantics and using
min(sc->priority, DEF_PRIORITY / 2).  Since set_initial_priority()
clamps sc->priority to [DEF_PRIORITY / 2, DEF_PRIORITY], capping at
DEF_PRIORITY / 2 flattens that range to a constant 256 KiB floor --
decoupling the OOM check from set_initial_priority() and making its call
in lru_gen_age_node() redundant.  Below DEF_PRIORITY / 2, it still
follows balance_pgdat()'s decay down to priority 1, naturally avoiding
Sashiko's 1-page residual issue while preventing tiny idle cgroups from
aggregating to MIN_LRU_BATCH.

I'll re-test and send v2 shortly with patches 2 and 3 swapped as
suggested:

1/3: mm/mglru: skip lru_gen_age_node() during boosted reclaim
2/3: mm/mglru: drop set_initial_priority() from lru_gen_age_node()
3/3: mm/mglru: cap priority in lruvec_is_reclaimable()

Thanks,
Xiang
