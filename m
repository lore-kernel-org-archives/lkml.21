Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017494;
	b=rPShB8Jvks5fTM+padWB5n3Fn+EoNbkY32+W2qn4V83x9trp0Xw/bEk/Jr6POrVMzIOh
	 6iGhGDHYK5jc7WKmnN2zbnPS9x69KPsc8CYRI+FP0pGpPrNw5Oyt/JDceYOx70g+jdbU+
	 RLFgUHz5QS+lnT6CtokKBYwHij2FLwIfBth4Kkpk4/TUiLc7IF3flOjpxJX4oMTkSbSBK
	 0E9LDUwLapOVeCsiZ05cGbGPnpF/wuXf6BBpsN2fg0mvravQzjjH4JS6qL+oGf7Yy5g76
	 1hTCMxDKiH1R8FMgU16BVvltvzw9KCYdTnlVbDEaCu2QrVMFDuDiGNfFc5LsOfNfmRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017494;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qo4i4F/y0ooFk2Xsupji9L43WmSJgvHeHH92Joz4//o=;
	b=e/N/0AXJnn4wS2K24kNEcV3kopbhqherVtYm+bvkpiwD+b/eXlSNcTMnEXR8qk77SlaQ
	 2QO/OIpLvtYZaNbmyqoj7wVt5zpD0aQ8fiUZpT76RfJqNlhXHismqug5l62RCuixHjenu
	 qjpjqQi+LPN0Y7eiRmP1Wg3w7wAfcg6HDErbKhsChaZ/Gfoe1SJt/Xi8AdTssXQvuzJc5
	 2fH9jmaVGxHRiiHWHw0ayyV81HuBNyCNY0KoQsS7DIGP9I9s1fOh75UA1YZcCPAm6r0BD
	 mmv1rbVOyiEfpPsfJbeFn64vR8Y+2icehe8HwPQmEhpSMIuHPQxuz+t6ddYHkBTKnGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QOEtRowE;
	arc=none smtp.remote-ip=95.215.58.13
Received: from mta1.migadu.com (out-13.mta1.migadu.com [95.215.58.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D6A606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QOEtRowE
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jZAC3z+syiY02fMRivyLJ+T32PYy0S22AAjdRAkv0hU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798017488; v=1; x=1798622288;
 b=QOEtRowEi5ACKdRrHYNgz1UikwL1rV1b/fQyjSOP23oIpX00iM6Rt7sM84fh/7SkSO5YJaIK
 vr3mfnxngqMojPrPJa+CPay1T2jKRuKBdAhDK0EaOSHtVuzqBTdGKv0hWKAMitnwoSVE0tMUuvV
 Fr07yruuGCQLtCf9YVVAocxE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2c1cf6bad23d29fa;
	Wed, 23 Dec 2026 09:18:07 +0000
X-Mizu-Trace-ID: 2c1cf6bad23d29fa
X-Migadu-Flow: FLOW_OUT
Message-ID: <8630ba2b-0b0a-4f67-a653-a8866582ea25@linux.dev>
Date: Wed, 23 Dec 2026 17:18:01 +0800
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
Subject: Re: [PATCH -next 2/2] mm: move multi-gen LRU implementation to
 mm/lru_gen.c
To: Jinjie Ruan <ruanjinjie@huawei.com>, akpm@linux-foundation.org,
 hannes@cmpxchg.org, mhocko@kernel.org, shakeel.butt@linux.dev,
 kasong@tencent.com, baohua@kernel.org, axelrasmussen@google.com,
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
References: <20261223085442.2106710-1-ruanjinjie@huawei.com>
 <20261223085442.2106710-3-ruanjinjie@huawei.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261223085442.2106710-3-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Jinjie,

On 12/23/26 4:54 PM, Jinjie Ruan wrote:
> mm/vmscan.c has grown past 8500 lines, with roughly 3500 of those
> lines being the entire multi-gen LRU (MGLRU) implementation wrapped
> in a single #ifdef CONFIG_LRU_GEN block. This makes the classic
> active/inactive LRU reclaim path harder to read and forces anyone
> changing MGLRU to navigate a very large file.
> 
> Move the MGLRU implementation, along with the referenced-count
> feedback helpers, into its own mm/lru_gen.c, built when
> CONFIG_LRU_GEN is enabled.
> 
> No functional change intended: the code is moved verbatim apart from
> removing the enclosing #ifdef and keeping the entry points called
> from vmscan.c non-static.
> 

No objection to the change itself.

But the `MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)` entry in MAINTAINERS
should also be updated.

Thanks,
Qi

