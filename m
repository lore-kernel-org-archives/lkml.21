Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426134;
	b=c6RSiWtE1LqZT/c50EjtcObbHhAxQbPlhgKPmyqFo/COz5U0gieEAk5lAi7U7OY8ZGx0
	 diGhG0ZXnuQBj5XAUU9RH+FnxuzHaHPp2o3bjWlsTJ8q3e8maIqsUIGcTMDMLL4ABKCb+
	 sprmjPw1c4Uc5GVoOOG6LDYB6mwZ8Y51MEWwsq/VIGiqloqe/AGgSPasJ4Dg1iIP2qj1Z
	 7cVBTvXRttSZocR9usUED0P6tOxeva6qADtQzpv0ZeUjwJVERzEXV6AoFgEuscf8vNyB8
	 lcPBzLPBmSJPRhS5FkjTdxYfVk7T2oSJkMKyBf6fJQZwyTGpr+F3jQNsVBRWVM+NCIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426134;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4JtOAO4aUgdNsaNFDQaqRg1+NRsEpdPsMK9rFceq0uw=;
	b=YrcsqG0wbW7BTT7xDJ+loIMnCednhTRxYvcPXI8DKIU3r3Sy3kttJ6JYqVff/byVoB3G
	 3OhdWkUqZVe6f0c/2uCOdhEUO9ahE1kbKFOqJDw2rvsixi9Nkw+Lm5YUq5S2gmpMVan/N
	 xLaH/rqiLGPRYVFiXDCwdxk7zZNn/4ZcHPc0mkTTJ5ur5hP4QfLYVdGS4OgNfEWfwObfm
	 aSScrXXgjK5bO8lEJd2uDJCtGPgLd6zGXE9Xuv9qS5eDI/IfqeIurfx6GQOTlHTfsyXwL
	 AlE0T9RTTILj06JkuiDCg0wHOAy+QnC3nN2bzLh/YszFCilOImU03vqRRjcY7Xi0Tgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s+bgji2o;
	arc=none smtp.remote-ip=91.218.175.127
Received: from mta0.migadu.com (out-127.mta0.migadu.com [91.218.175.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCCD606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s+bgji2o
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4Zz6F5DYAx1TfvXBvXA/g5SFKG3UgvTE0zAQtO2PMs4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797426132; v=1; x=1798030932;
 b=s+bgji2ontDsvCEHD+/SOmEV7Q8dsSZoleDRUG185CVbIZI7tG1pzTf3EZ2S2/FY4q4aCZ3T
 Hlj50FVi/unGYwq2oli5PnpFTDtF1WZtqwOqei/CtbwAjFXOctjffExeXzh2LccbepJ/C6r6Q9q
 T70EMdmDRUIuTuMxg7s56dV8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 13556c474ba1d1bc;
	Wed, 16 Dec 2026 13:02:11 +0000
X-Mizu-Trace-ID: 13556c474ba1d1bc
X-Migadu-Flow: FLOW_OUT
Message-ID: <4c8f73e0-fdd9-481e-b452-0e7ac5375e00@linux.dev>
Date: Wed, 16 Dec 2026 21:01:59 +0800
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
To: Lian Wang <lianux.mm@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Michal Hocko <mhocko@kernel.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Suren Baghdasaryan
 <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
 <20261214041540.81329-2-lianux.mm@gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261214041540.81329-2-lianux.mm@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/14/2026 12:15 PM, Lian Wang wrote:
> Hi Ridong,
> 
> On Fri, 11 Dec 2026 15:36:11 +0800, Ridong Chen wrote:
>> Account the refault to the folio's lruvec before looking at the shadow,
>> like workingset_refault() does.
> 
> Makes sense to me. This also fixes the accounting when a folio comes
> back on a different NUMA node within the same memcg.
> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Tested-by: Lian Wang <lianux.mm@gmail.com>
> 

Hi Lian,

Thanks for the review and testing. Good point about the cross-node
case: the lruvec in the shadow is per memcg and node, so that refault
was dropped too.

>> The per-tier refault stats and the
>> workingset handling still require the lruvec the folio was evicted
>> from, since they feed that lruvec's PID controller together with its
>> eviction stats.
> 
> Separately, have you considered feeding recent cross-node refaults
> back to the evicting lruvec when the memcg stays the same?
> 
> IMHO, this could help with memory tiering, though I wonder if we'd
> end up protecting pages on a node the workload has moved away from.
> 
> I'd be happy to run some experiments if you think it's worth exploring.
> 
> Thanks,
> Lian

Feeding recent cross-node refaults back to the evicting lruvec sounds
reasonable to me. The refaults would still go to the lruvec whose
evicted and protected counters the PID controller compares them
against, so the numbers stay consistent, and it would be closer to
the classic LRU. Since it changes reclaim behavior while this patch
only fixes the statistics, I'd rather do it as a follow-up on top,
with data from a tiering setup. Experiments from you would be very
welcome.

-- 
Best regards
Ridong

