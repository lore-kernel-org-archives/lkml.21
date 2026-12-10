Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870611;
	b=iKMBU3IiJvJ0MXFpKRrMMDtszK1ziXqDcNzsKMFhek/njv6qhEUAgCrB3PelIFhrJp7R
	 s+63elvsz7R3hM3WTPWIPSA5ZX9Dn5qgGxFodCmz6ysC6P8RN7/6jdZ05/JczAUoirCBj
	 iiP1pI1JJqTW+8wTCL0ZBpm4p5smQCzfqvcFQ59TcMhO0pCqJkOjEcq8TTjuNhj1EAPGZ
	 ONSQCXp4ZUktoOB9rh2ZISwI72U+/yWb/q2bSgIaWdhZ8vWHayl6CYlNZBxCgmknq69it
	 nLuvrtRJi3QnE2seug0mPYAb7TIru4THdyOL01OzHVnMo+e3FG00DlqxLJYX14hv+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870611;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=L/6PJ5C3+mhyWBx2FWaQ3OEcoodmUjDbW0QKAOVRkKU=;
	b=dypdVHeR6XukxFOXG7sdenKvMU+hn6MUW8jKJ7MUzP89cZPyXNP25pgXh8Z0x96AaTuP
	 HffTKZUMC02J4H+ngjUhw3T502cJUSS8+W1CeVO4NPDBSMY1k70NVKFIxJ4mZ/AwXsnNt
	 qUTq5FF+dS6ZmBzdm97eImwJaNJF/SlHnqX7cMtAj2iYZhxRBZdYSQfy+3VrRclxd4ptM
	 LFXdiR9yLPe+LPk2fr0F3m+F8cpF9hw7hQQfwDbKnppphKz8uBpKa/veRpYxJoeKz0Vdi
	 AZlsCOmxSOlxEknjrS/947eeHYIHQOYpx3Tm1Unw9K0h7zgIuDs8TRZA7akKXKPzCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="PUGl5aZ/";
	arc=none smtp.remote-ip=91.218.175.148
Received: from mta0.migadu.com (out-148.mta0.migadu.com [91.218.175.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFB7606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FFB7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PUGl5aZ/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yNeAxiO2UdQ6Znkoul6FpZJAIv2KRvJLRMhITgRMJQU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796870608; v=1; x=1797475408;
 b=PUGl5aZ/NyrJMICr8LLF5XSeT0Cqm4aA+kB6TJhiHbFUUKBiolv3GIL34ZzEA1ODfsn4PfSF
 wCrgRVa9jQiprtcwKfH+et6y26NDGH59z89Fp3M8mxbpOltdFzGETJZfrfXYl7f9AffCZ+raRPJ
 NuI/yCIZpSQcp/DtHPPkCDEM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f38101f2f8d447ff;
	Thu, 10 Dec 2026 02:43:28 +0000
X-Mizu-Trace-ID: f38101f2f8d447ff
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/4] selftests: cgroup: fix unsigned comparison in the 50M
 charge checks
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210-for-selftests-cgroup-v1-1-b433dc24dcbe@kylinos.cn>
Date: Thu, 10 Dec 2026 10:43:08 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: 7bit
Message-Id: <3A5B0C30-DE3B-46A7-AE43-6574D31EC8F7@linux.dev>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-1-b433dc24dcbe@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 09:25, Hongfu Li <hongfu.li@linux.dev> wrote:
> 
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> alloc_anon_50M_check() and alloc_pagecache_50M_check() compare the
> signed long value returned by cg_read_long() against size, which is a
> size_t. The usual arithmetic conversions turn the comparison into an
> unsigned one, so a failed read (cg_read_long() returns -1) is promoted
> to ULONG_MAX and the "current < size" check is bypassed. The test then
> compares the charge against an invalid value and fails for the wrong
> reason.
> 
> Keep the comparison signed so a read error takes the cleanup path.
> 
> Fixes: 84092dbcf901 ("selftests: cgroup: add memory controller self-tests")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

