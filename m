Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108900;
	b=mgNwCdkm8I1szdEmMhw0jZL2hiUFI+0r/xmjBWOajz390aBbBcf8g92lbDNYWK/Iihls
	 D8zoFUtPFri9fLQd/KdT4KUp3vYMpdeelsORE+iQRQwxml3Xm9Plvu4oQgO6nxphIZK6M
	 aulIWQ9G58ExCrwts6Sdow17daem4XpCrorgyi21G3A6FSBL3bUIdQP8GgEVlyc43VICi
	 5ZuWacRrRxyAL/k3vMmUTbv6d8BqGxfyASQc30qaQheMHqHDFjx7OgKOF9QYdZzP3y1Yx
	 W/H12omtnXEoepstTD3akXQppHOX5c7RbL+uZKxuQHO4p3FiSa6ADQIT5jE5yl7QiOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108900;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e/5J0vfv2CO0FhnEt7YsNBITmsvnc++RYav8F3gBubI=;
	b=eZMndSmndkq4ABKY+Fo/uym9UyvL5NDWWk+hS5nPOhUZ5oWaJ7MwTXp1unv3qcopwUDl
	 6H3IHWyEsR8R1LkQxA5fQZNrYGU55UeAc9JRRUxQTJsTzZPyz42qCoW23V2US2Z0Kmp+r
	 fGCDHkAqcAkoSDeN3oi6VDu8ONybNM2sniDLY6uCU7n2pyxWB+tWQB46xn8EXSYUdN9H8
	 ZZl30z+6yMyLNLu2Q/zZBvH7gBGyJUQ21+0Q5wXvdFV7PReIimanMsRHT+dc9kv6MFLF6
	 Z+I+3buM2GWDkqtcT5wuCaaDnQp2m0KePf3NeiU4olayULCQB5fFCL1fQcGEKg/nnAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QR9fqV0T;
	arc=none smtp.remote-ip=91.218.175.24
Received: from mta0.migadu.com (out-24.mta0.migadu.com [91.218.175.24])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987E660A2607
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987E660A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QR9fqV0T
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=U4yW6dzXXiTAnFtHvCmub/OaDcRsgPA79o8w8Icsahk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796108892; v=1; x=1796713692;
 b=QR9fqV0Tds1JPIoLO9r1u9gCd0L9I1NGAzTbvOnhIN9oU2P1/j5cswpxcC9aLkZG2hxs150d
 oCvIVr4CNgb3WTC1y3meRxtkVk9QmR9OMzDdpahfAXFBl80cd+TeGJ9VJhOJXL69KoHl/L/tuJx
 gcBbBQF6+XrHLS7LspTYdDW4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id cf95ef76ac9b300d;
	Tue, 01 Dec 2026 07:08:12 +0000
X-Mizu-Trace-ID: cf95ef76ac9b300d
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: ndokutovich@gmail.com
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	rppt@kernel.org,
	shuah@kernel.org,
	vbabka@kernel.org,
	Xu Xin <xu.xin@linux.dev>
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 15:07:58 +0800
Message-Id: <20261201070758.518354-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130173950.41003-4-ndokutovich@gmail.com>
References: <20261130173950.41003-4-ndokutovich@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> test_prot_none() stores a unique value in every page of a PROT_NONE mapping
> through /proc/self/mem, which is a forced write.  With the default
> CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports
> 
>     not ok 5 ptrace write failed
> 
> instead of skipping.  Check the permission at the start of the test and
> skip when it is denied.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
> mm/config, which applies once that fragment is merged into the kernel
> configuration; this skip additionally keeps an installed binary from
> failing on a kernel that was not built that way.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
>  1 file changed, 5 insertions(+)

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
> index 31c06c72203f..ffb25b250d2f 100644
> --- a/tools/testing/selftests/mm/ksm_functional_tests.c
> +++ b/tools/testing/selftests/mm/ksm_functional_tests.c
> @@ -629,6 +629,11 @@ static void test_prot_none(void)
>  
>  	ksft_print_msg("[RUN] %s\n", __func__);
>  
> +	if (!proc_mem_force_write_allowed()) {
> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
> +		return;
> +	}
> +
>  	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
>  	if (map == MAP_FAILED)
>  		goto unmap;
> -- 
> 2.43.0
> 
