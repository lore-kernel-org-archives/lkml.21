Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559630;
	b=0434GdfNyOjCXFIuTa0yuP8zcdZsxMV7wALF/Na+h8qf7Nw1lESJUxh38Z1dk7wB5d9M
	 e9f1iNo0ZdS+mpoPSlB5hQGeET/UX3x4K001n6cQhA+nrOzzSvYMiFsKkTbHjiaxBoXKm
	 GhVyn1p7dLtLRiKR+M3jnO7O1IH9s7p/K//FfbOaTUJgkwP1WNQRdpNQ61iOxL9CcNUZ9
	 1RqXmXYS9e1GOz4u7cws1alNCIik149z8ffTB6r1edmlROyXfrY8Sf5fu1m70pkmx4mgc
	 b3fB6Yf4wOgrdOxKpTCmJDrgCsylYrm56Vzhjvqlqhyu+Eu0YCxUmOYXR3ObByYaWfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559630;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PMhPsp6FByPh6Y6c+qeSLShGGhzOxeurdRgh9SPzeSo=;
	b=M14CvRoS4OslJb6G+7e/IdwMuchUrx+E0pIvdq8msBRLoKtDCFLrrkk9dByrjqciE3FD
	 FCtzuQrynwG6/f077zy9uec7ChaxJFGGytAB+LDdkp/2IZr0SDtIhbRfixgOqIg4mHvrM
	 foSAFpfrq5i5UsbEe1rGrTTQ19N8FlhJYfS/yim+j1T4CnMY0KE0dfK4ka4KenwcHB4cX
	 Abr2xnMVTVsFLMysf71kZqvtProMJPHfhXxkPwWZB8BndMXsf+fkR8iuNKaryPKbmKIbt
	 15cAdgNHWE5i6Zp9nLW9ro0BrsifTO80FKA92kfxBilcszoP+9hnLCtXVCKzZNUOR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Zi+zvfXx;
	arc=none smtp.remote-ip=95.215.58.100
Received: from mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B573E606A68F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B573E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Zi+zvfXx
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M83HxjK+iGXICw5QQxAxxKWkY437Gi9P8xWkpM6ram8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797559621; v=1; x=1798164421;
 b=Zi+zvfXxH0dfAufCnjDtIP1j7K7IwemYbSBIEp+/jPiBY4y+mkF7pHAL04cvRKn5NXSbL+KF
 qZMM9PPljm2ZT0pP+QoMfDEAHfvmY6f28a+kvp5bJ6iczvK/QJV6m0ZiOEH92kErlHKINSi5jQP
 GgfRclbh5X0biafdIhWFRQsA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b3bb17e1cbc7bbe8;
	Fri, 18 Dec 2026 02:07:01 +0000
X-Mizu-Trace-ID: b3bb17e1cbc7bbe8
X-Migadu-Flow: FLOW_OUT
Message-ID: <14211ecf-a2d7-4c04-88b3-33b9753a25c7@linux.dev>
Date: Fri, 18 Dec 2026 10:06:54 +0800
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
Subject: Re: [PATCH 0/2] mm/percpu: avoid unnecessary obj_exts allocations
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261217164853.3671152-1-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 2026/12/18 00:48, Suren Baghdasaryan wrote:
> When CONFIG_MEM_ALLOC_PROFILING is enabled but memory allocation profiling
> can't be used (it was disabled via sysctl.vm.mem_profiling=never, not
> enabled by default and not requested on the kernel command line, or shut
> down due to an initialization failure), every percpu chunk still allocates
> an obj_exts vector. If kmem accounting is disabled as well, this vector is
> never used and its memory is wasted.
> 
> Prevent these unnecessary allocations by checking if profiling got
> disabled instead of relying on the config option.

Fully agreed.

> 
> While at it, move need_pcpuobj_ext() to mm/percpu.c where it is used and
> refactor NEED_PCPUOBJ_EXT-dependent percpu code into helper functions to
> remove scattered #ifdef NEED_PCPUOBJ_EXT blocks. This cleanup is performed
> first and does not introduce any functional changes.
> 
> Suren Baghdasaryan (2):
>   mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
>   mm/percpu: allocate obj_exts only if memory profiling is supported
> 
>  mm/percpu-internal.h |  9 ------
>  mm/percpu.c          | 69 +++++++++++++++++++++++++++++++++-----------
>  2 files changed, 52 insertions(+), 26 deletions(-)
> 
> 
> base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
