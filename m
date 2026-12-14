Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235897;
	b=uu4pwhogBcioS6pGQf6dLoBOsDh7lZX2UQvt6vJLFjWeHlkJzSAbM15Oob6nWt9FZgiu
	 I0xqsPyGa4TWdB+0a2GexLG5RlDi+pdC0Ul0pOH04thhgcYmmRqNTw8d/la6nSztyacwC
	 sw7dccnrfZyqii239nnRjh4boSQa6g1aVl/fyTq0Bn/6WhvbIKDn+ZOnjO4Fwrl23rbVE
	 UtoV+NmZ1c3ozbZYjHTJrFwvfY8cgL1OnHq+j6rhRJdjx/uzbRzzhQccI5CY2b7sV/aks
	 ShYxtn3IBoTLhmCNxS2U6u30gxtt/+RmZcXrxmK+CFJ6C2E0wZx9nUZTWMdvTzO04SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235897;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=deGp2j9iMO7o5sGolb0OTOxti+KEsMzA/PVwIKeE/70=;
	b=HbpZVHVksCa4upjEIYGMh1RXCAN5N+Yqo7YPhcPMSkTecKRhZ1ghZ/VtCgrfCuHS8z9B
	 f005cOy7TdN4r/Kt2qtLlD3UGmLom10OYLNGOazoF9iEcEdYGmcZ/GJTNHfU3dmkeayoW
	 KS1WE/mGVuyf260Ics4R0zckHKmOyQasU3F+fZ9eJrNDD36oEk4VTB2f0ZCZqKaJFmusv
	 hF/ub3wlvFCWeYTb7TY9dhaEnQqPKMLTpAXseFTsnGRo/uPcsPI380ue4oDLEzGmjtdaJ
	 YaKKwCk/dJK/zpCsgseFEKIOw0XlLZvWgb2SQYA6c0B4bOqSuT8muEIPD53kF2ccY6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="LPpP83/k";
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5787E606A6A1
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5787E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LPpP83/k
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797235887; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=deGp2j9iMO7o5sGolb0OTOxti+KEsMzA/PVwIKeE/70=;
	b=LPpP83/kBJx/H9spLapcM1Jvjihw+6+jnbOOElIxgXl/gV6vUdK4D3nYLBu2Xk3o6Ge7UKqk6GYIN85Xf4hVFXicFrTd4ijt85k7ruFTNK5KS1XemefveA9CtSR+iuwIG+u6TSGKFz+udtSQ1fjZMIuhGrEijWSugLNoYWE8YhM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XH7R1fK_1797235884;
Received: from 30.74.144.164(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XH7R1fK_1797235884 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:11:26 +0800
Message-ID: <4c75cd3a-b8c4-40dc-a029-6e23fbfdb6f0@linux.alibaba.com>
Date: Mon, 14 Dec 2026 16:11:24 +0800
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
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting
 memcg
To: Ridong Chen <ridong.chen@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Suren Baghdasaryan
 <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/11/26 3:36 PM, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
> decoded from the shadow entry matches the lruvec of the refaulting
> folio.  When a folio is evicted from one memcg and faulted back in from
> another, the refault is dropped from the statistics entirely.  This
> happens whenever file pages are shared between memcgs, and also when
> the evicting memcg has been removed in the meantime: its private ID is
> gone, so the shadow resolves to the root lruvec.
> 
> The classic LRU accounts the refault to the memcg that owns the folio
> now and only uses the shadow's memcg for the activation decision.
> Reading a 200M file in memcg A, reclaiming it, then reading it again
> from a sibling memcg B gives:
> 
>                                workingset_refault_file
>                             classic   MGLRU   MGLRU, patched
>    A kept                    +48648      +0          +48643
>    A removed                 +48648      +0          +48643
>    read back in A            +48648  +48643          +48643
> 
> Userspace that watches refaults to detect thrashing, such as Android's
> LMKD, does not see these refaults.
> 
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.  The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.
> 
> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---

Good catch. But I don't think the right Fixes tag is 3af0191a594d, as 
the problem already existed before that commit. So I think it should be:

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")

?

Anyway, with this addressed,
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
