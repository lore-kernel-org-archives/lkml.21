Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526281;
	b=nNpohNerlOMqyBbhRTrIbZBf/NtaSgd7QrkfLbX5FdywyJYfV6jVpmANNH8tcWoIxViE
	 yrHEsj6eg1m7kRcBKESi7mJEAnm6NzyaCrQznIkdnTL4P4mu+bfrmgQbzstpup3S9JxgW
	 6x3ncuMW69rVMTS1LS5utRNpdha9posyTHWAcutMC2/w61vmrzd/cb0j/CzrFUSYOHrGA
	 Lff+0wskH3TOxalD09wnrfL8OUnw2N62qM2Q2Jvg1Zc0dww2fCfUhJ8RN6QyTgbZj4fRb
	 Ga8UH/bDkmFkPs3BCKWPiUmxd9nAuRKuCDZE9eeQQ51dIFkqmZZGJ3peOOoKGa9b/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=kfOA2J6Wl2YwstlLisDnkPBcuA9FKL+c8LZOOMArUdk=;
	b=nv9HLf2lUw9SSADN5YovUQYtywR7b7FDdRjBGbHjeoZzgJmn4Jwyhu8Up3gVpxwQu8sA
	 9oHexGoqZbSuPNhivSM2ZBKS1t3ea+Wn1yaZ/sIpQo4G+gZFBshxX6ybDLDdUTXFC2d8W
	 XU8ZCzFkqwW0oHo33Adp+934kNRcYxcRuhx+fBCHl/YgiyxDYTY/Z3znnxmEKqKYniPKq
	 KVQHwvPNQHzoPgL8Rha28HEqOacABZ4jiDQA1hRBzcsjrtZ9tRJqGEam1SFeVt50z3+ff
	 jFdXvqVVSOQAe/iiCuX55MUVa2GrDXLUMyFwiL4Ka4tUDwZV0YkRLvNqqPcuxbCU2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GoXww1zB;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DC1606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DC1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=GoXww1zB
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c96db5e9aso97177285a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797526279; x=1798131079; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kfOA2J6Wl2YwstlLisDnkPBcuA9FKL+c8LZOOMArUdk=;
        b=GoXww1zB2wv3z1nY8uzkneS66ZfGF5Bh6awyl320U1RnFuDlpYtL0UgtjQdexd/NSc
         bMD7HLkS7wZ/D3AZPd9MLSZ7rE3NQW7dxlgH97mFacKAuWCNBOwT67iidCBHYUs+Dq7Y
         9OrcSGJD7MraJon4101Eb9Lji8mhFe0vgvcPP45dilzDF0buhm5CuakimvPgZObelKW3
         tmabeCp6JSX6kf9BGBPlcQFEdNLir0f+qgWZ4O/uP9qw2SpK9szKGgx9Xz9uBLCcVPHW
         Z9jAdkwIkyZPj5mcRmFq9xfBmTSs8DPE2F1QAxEIykQgLt4TaOf1H4Gfl4HHR9vjJjXD
         t52w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526279; x=1798131079;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfOA2J6Wl2YwstlLisDnkPBcuA9FKL+c8LZOOMArUdk=;
        b=z94k4/xYoeUtnbs6/F92nfoDUjUN2NOCdKWyot1aS5uCg6QJK5j+nJjAu3vc0hoF+W
         EAgRkngymbfMM7OL3jT5ZLP8KKkSZa4WvUKTwegcCWBz0EeGrxnZJZYiIe+ku+OgU+G0
         MaUhh+Oxfc0LFIv5NCh+htLMXMMQeQOoKe5dvt4C2zgaKLcpAOrkkIMchAGb+QrFMyou
         QXTm9P6MngvAR4O7762lrrWvAwSrUsavs5uPuBU2dLNvaZghP9hJp92hc9Z3fFhHj/59
         4D8k8zQfJoGuek4GBdBbBcdPkLp2QBl5YyKHs5YY1TLRMHyZqx0ZX9MizO2pJwC4UarH
         GgqQ==
X-Forwarded-Encrypted: i=1; AL+hErGzIKG3a2mNbB2hlmxNoHOrVTzbpiaBpdaz6l6Z2fAA9UdT3EsNIVjGS7cIIZnuVB8gACrZ55WC4j+wqsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEPaLwlnnXmFYrBJ/50Hs99GlAe9P1ttVlBIYUcbeSUQMzzFo3
	Mm6PeMEEedklgMmHl1qg97WaIYr08prF7Ac4aQdMVxtg0DDRl0Tmr6tHopfvrTogbjk=
X-Gm-Gg: AZFdTZfrq438T4kKupGzbk6146movp9DQBFHshluuNtq21GKC+wBcisSqY+e1kpH228
	JExCf1hzYLUzn+SOLcic6hF7c0boIlIZ1DJ1XqkiIWWC27wM+4orzI8+hsdL0kqHcnZ6W64bG+c
	3mKUHqx9g/2c/Sph8MF4lmJe2JO2GLyPlUWy72Y0mtlO7LejVMravKQjxdUmsgJUQ0pafN/1TJy
	GOtnl36mxFh2BzvBsKCqw1ekMPASNF7a+T8MQga9XUGuYVUxP3gg5Vl/qEUt6fDUteIw/nPwISQ
	kOrw7sSBeIYirxB4qCDDbBzUsm3ngeQa3b40vFsNkIj4yb6fQdljVvv3vGuLTDho+hMLuYrzBlx
	rmuBHOaK1yqqJu1z/zYafRAB5VK5H0OC8pdvBv+n/zkMtlb+fplBTcJTRRn7PiAOGXH6F/JQq8K
	Dk5kct08TBPbhrkpU81VzIbBg6AZSruZXAYOh65JsDMh+SUUMFy8Tod9arJFJywuxB3C52X/Jq4
	tJTCN4+bWW5KenJox5kDf2pItzazoSbXhkQqVfcNngVLlvQCJhVL+OHy+geW6c7jYMDX7ugpA/S
	V9N2UYlNNL9Xi6wmJoHxYotXg5BDyGhSTur7WL0P+itW2NA9ERFWNBOuvOPCi/MRvbYI23wlOqf
	ru9NdGv+fXoeHWOHYGkf1uCT+2T8A
X-Received: by 2002:a05:620a:5408:20b0:949:a71b:ec68 with SMTP id af79cd13be357-94f0f41e562mr327448285a.3.1797526279442;
        Thu, 17 Dec 2026 08:51:19 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb7718fsm454219985a.29.2026.12.17.08.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:51:19 -0800 (PST)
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
Subject: Re: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261217124932.500509-14-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net>
 <20261217124932.500509-14-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 11:51:18 -0500
Message-Id: <179752627825.2329398.1424373411132672183.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 05:25 -0800, Joshua Hahn wrote:
> > Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl store.
> > The test needs a single mode value, not ordering against another field.
> > 
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147052ca
> > Fixes: 33024536bafd ("memory tiering: hot page selection with hint page fault latency")
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> 
> Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> Not to be all "this isn't caused by your patch but I found
> another bug"... but  I did run into the same data race in
> folio_can_map_prot_numa() with the same value changed: 0x3 -> 0x1
> warning as well. Maybe we can fold that into here as well?
> 

I'll see about adding another patch if i can reproduce, unless you
already have one?

Thanks!

-- 
Gregory Price (Meta) <gourry@gourry.net>
