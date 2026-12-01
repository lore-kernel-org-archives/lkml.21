Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109344;
	b=W4Gwp4Mb3dRunHj7q0t23Y/vYx8JhwIFZ+RhuUg9yabsqi1/TW02DQc/2nyltaDIrqSg
	 1mDm4jtSth4hjwy0pW61H913nd2nxYX36hNUaEtgP3X44opKGbeuHxVFU799XNxW2Ntsc
	 BKJdjeIfvZFF8fS1yQEmcKBlEmuJDjy1gpF7lmPDetpcPVI6txhB5GuBMxvh2YqYHY0R7
	 AcWOwT69X5o98LHz8krR7CcGJjGUWxBw6O1QR3S9x3s0gOYJ2lxHLYkMQ3Qt78rbQacyr
	 El6J1O89jKp2xoOAoauntTdzBAv65QM2wFZIbWHCcSO4XFCBrmHY2gyw0soYigaeBJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109344;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x8keu8x35l2agbEShdmi0RXcX2PMJv7yp7D5GzdiUK4=;
	b=LH69svXP+B5tIreXXbvH98/p4pm2mw7uxYTytl21TuPTpxzimppEQ5l8vRZSSZml4wM6
	 whRVsMrq3K8eFKEglxGqVH9YyvPrwpUweYWhtf87bjOXm9OGQrycja7rzpP62Gxr3KfB3
	 WSSPEx1A0HNjlXPJEVvyPW6qIXMGRnuOonfa3EUEVfvg4fYts8Qn+4JccIoftiEKincvv
	 siXKFghJmHJMlrYWIE2CdmPD5Ta0RtpqZMU1lGUCQjCUbQ82/X/HJwqGWGYblnoL4fUbO
	 uSxni4KfjgnTqC8PcDBkgskepq3O8V8RvYV0eNs5MnGiIHFjuSZOn3A0HOzScEqodgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fFTLljph;
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E0A606A690
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E0A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fFTLljph
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MiUC6QQDd+bsJEP70mSCxK1GJE7ruFg4RnFUMNbIlfc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796109341; v=1; x=1796714141;
 b=fFTLljph1eYZmcN+R2/Qji2pMn7Jv2m0jvR3SCSVEruF5CW5qAJC0V6EW0PCKmPBOavumkrb
 +sTMUOZqA11f+iELS0N/9I6KmzxwsbUMbk6XhnEpTO95ocfcCN+/Vg9F14do6aNQavr7KP2P0kY
 CM5eiUPgQiOuM609SDUEDzco=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 46d7966dbecb82d0;
	Tue, 01 Dec 2026 07:15:39 +0000
X-Mizu-Trace-ID: 46d7966dbecb82d0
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
	vbabka@kernel.org
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 15:15:30 +0800
Message-Id: <20261201071530.523346-1-xu.xin@linux.dev>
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

How about "FOLL_FORCE write denied (check CONFIG_PROC_MEM_ALWAYS_FORCE)" to give a clearer hint?

>  	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
>  	if (map == MAP_FAILED)
>  		goto unmap;
> -- 
> 2.43.0
> 
