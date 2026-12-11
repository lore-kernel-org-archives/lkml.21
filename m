Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958569;
	b=kAqJ0fsYUkGVz28G1MYHPHH3/k/x19BwCv1LqiAo3DSz1gqK6YvZBlDlKX3yI5nc8bmO
	 ONAOxnsJ5Y1/C4ISqVCHVVdBGQ4UUv4ZXXnqm0vf8NeGNelfY4qaYM7vqcj/GBx4UYm77
	 meJ8xTPd0qm+nkp51VEFYyRkU6GKHFWHpIpcEQUFekSlCTt3AdOlK5uWBhunggD35M12k
	 C5InO0ok2i59VCpM71nIy5XcUdDq0vVWVBnERPfUaLmagqDoe8NJFyEr4OVb9h5FZ6NgK
	 7wgMk27dO/owP2meQapweJ6wdEHrmpnWkodXsCrQEsFSnIeai64z0ClkP5ZygoGmlzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958569;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UlR96DXnJAl8n5GI0VMRzDlDbdAMOJjOtUWhMtCBUuI=;
	b=onw7F8kb/uyD9TGZXT3j6l1MthpmvRIr1pBz9TNgOJpSOn3nNsOgymJVb36SU1Cr2Vxl
	 brCHfKQ2O5ZN/nysXpP9R9OmsmZI/+5WILvzyPn0H54EhkI7veS4ZltELDPGGxZV3vRzU
	 0pcPRrMt1/ISyCTYhtDOfNhrbr3TqgeNamcPbZkyEQbLa3ENkYEN8UYgOB4aeJT5dl1hC
	 LTxnNznWf8yuChRYUNqepCmxURJ9cZ19E/SsfklYiIFMkY/iU3fv4BnDfp2BNMa4OtBC3
	 r+BtqSu6OG8SJt1KNnVOW41L5R94pCbRHQymILrt4Iae0u3+vJ56XF1tFf6lS01xYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bW70kzbR;
	arc=none smtp.remote-ip=95.215.58.57
Received: from mta1.migadu.com (out-57.mta1.migadu.com [95.215.58.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45A0606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bW70kzbR
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jqJm6IaRTcLkPlRmCMfJNaGy7oPNG95LS+5YY/VFTH4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796958566; v=1; x=1797563366;
 b=bW70kzbRxnG237fvCKyjZLsdWrQMjSKbLiGWQhJNq1ejMmAnwhtNz5+I8CPKYFt3xcSrlKfb
 imbhmX9B18/XkuU2zaQ/wPy28ppWn8+5QprJmCvaz7Fhizo7bLPC4KsJhkq8K2+kJj7SV0ZtSN2
 WNEPYUYuoHaCCJuXZeBe5I/A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0ee0d19e47e325c7;
	Fri, 11 Dec 2026 03:09:26 +0000
X-Mizu-Trace-ID: 0ee0d19e47e325c7
X-Migadu-Flow: FLOW_OUT
Message-ID: <cd6039ed-6357-4d36-8a52-0551ce9be108@linux.dev>
Date: Fri, 11 Dec 2026 11:09:22 +0800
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
Subject: Re: [PATCH v2 0/2] cgroup/cpuset: Limit v2 sibling checks to nonempty
 exclusive masks
To: Chuyi Zhou <zhouchuyi@bytedance.com>, longman@redhat.com, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com
Cc: linux-kernel@vger.kernel.org
References: <cover.1796886868.git.zhouchuyi@bytedance.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <cover.1796886868.git.zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/2026 8:39 PM, Chuyi Zhou wrote:
> Changes in v2:
>    - Rebase onto cgroup/for-7.5.
>    - Split the v1 and v2 checks in patch 1, then extend the v2 fast path
>      to any empty exclusive CPU mask in patch 2 (Ridong).
> 
> v1: https://lore.kernel.org/lkml/cover.1796202058.git.zhouchuyi@bytedance.com/
> 
> This series follows up on "cgroup/cpuset: Skip sibling checks for v2
> members without exclusive CPUs" [1]. On cgroup v2, validate_change()
> skips the sibling walk only for members whose cpuset.cpus.exclusive
> stays empty.
> 
> Ridong pointed out that the walk can be skipped whenever the proposed
> exclusive CPU mask is empty [2]. An empty mask cannot overlap a
> sibling's exclusive CPUs or contain a sibling's nonempty allowed CPU
> mask. Only the top cpuset is memory-exclusive on v2, and it has no
> siblings.
> 
> Patch 1 separates the v1 CPU and memory checks from the v2 CPU checks
> so the hierarchy is selected once before the sibling walk.
> 
> Patch 2 skips the sibling walk for partition roots with an empty
> explicit exclusive CPU mask and for cpusets that clear their mask.
> 
> [1] https://lore.kernel.org/lkml/7b9ec8acd1d5fbc2e977ac08450aaf5de5952ce0.1796039668.git.zhouchuyi@bytedance.com/
> [2] https://lore.kernel.org/r/825c0c94-8565-4c4c-82c7-9c0f5872e6a9@linux.dev
> 
> Thanks,
> Chuyi
> 
> Chuyi Zhou (2):
>    cgroup/cpuset: Separate v1 and v2 sibling exclusivity checks
>    cgroup/cpuset: Skip v2 sibling checks with an empty exclusive CPU mask
> 
>   kernel/cgroup/cpuset-internal.h |  6 +--
>   kernel/cgroup/cpuset-v1.c       | 36 +++++++++----
>   kernel/cgroup/cpuset.c          | 90 +++++++++++++--------------------
>   3 files changed, 62 insertions(+), 70 deletions(-)
> 
> 
> base-commit: 13fbbf5706029fbf10c00ca9b85774e88ba8e22c

Thanks for the update, the series looks good to me.

For the series:
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

-- 
Best regards
Ridong

