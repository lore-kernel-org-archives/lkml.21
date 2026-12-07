Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630587;
	b=FPQFuIIsjJH3XSsk10VA1aFS1JBLd3WfVn8AeR8aakFmu7lnMEMHMhQiNyQ7jT4keEwU
	 00WrHog+ikqw9/BZGvlwbHel9htr/64El7BR7fcjN8HXkNXjSbsdUt3JyjRenMU6w7xlg
	 g0I9Nisiwi2OVLRG13h1oZin9oMsqmd3M724JeI9tI3B5/7Q62Vz1/oNlKYm1KBtu+eK8
	 fjdQw+kO/3AWkvCNLn36enQ/QSBXf0VYny3O/u+eg357nkJSG9wSMnj3Yrl/r9TMoSY5C
	 jfgiXagaoZ4RyIuhvJrV856LUzI1OjCNMBghj575Q2RP3mPopyGCX6dWQTqCHnUPaEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630587;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ai1okgHwC6TenIJ1NC5NRjrXnYGcEpsaI3z8eEyI+ug=;
	b=SjdoGlE9lRbtCD2iel8/2VW1kvX401JBHf5sDtIAat7PcJdp/Ip7SkdfYP9DJvnZv7Fg
	 Bg96kdw6iddhN+u3lw2rPjycYO5afBG0KYntwAb0t3gGUR650PvWtqGhM4Tf6e40v1ZDt
	 pONMzRZ2KudFsGWg4mghxlzZa/r3A3EPVbCYGhyMNv4xjw5ipBofLzayw0abWEPuS9aR8
	 G/LpTyzErf6IlEqS98ReyVO7fMY1SO7oK7xPoyol4d447/foIENmlsaz9CUYHZCIl2CUF
	 dhtpWTvvtagHz5fCQaQj2xjdNaRzoOU4H7cYKNUp+xAqLsXhhWfx3hUbrAcGYvBwx+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WhlrdcBH;
	arc=none smtp.remote-ip=91.218.175.30
Received: from mta0.migadu.com (out-30.mta0.migadu.com [91.218.175.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32F1606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WhlrdcBH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PgFImhd2lZ4ArgnKLFTyQ982zo1V3nx/HoGYCZfEwSM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796630584; v=1; x=1797235384;
 b=WhlrdcBHBp5EcTv0v9j/VF/dbBlmRRQQMeuBesfoMZ6iR8dQnlZD+RJgzp6t6GK7ya9fo7wr
 9MuEOVXLJFlSs4L05rSTBxNXToX6qt9XSO5DLfjuZ2Re9ZncNgE6HmXmUEb4mvEiFfYSS5ZrJ/L
 QIz8YibheaTXJpZ9gu2/WLKY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7cac7efbcaec2df0;
	Mon, 07 Dec 2026 08:03:04 +0000
X-Mizu-Trace-ID: 7cac7efbcaec2df0
X-Migadu-Flow: FLOW_OUT
Message-ID: <f600da56-af65-4b54-9ab6-e3763c26c969@linux.dev>
Date: Mon, 7 Dec 2026 16:03:01 +0800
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
Cc: cui.tao@linux.dev, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] io_uring: charge request async data and iovec arrays
 to memcg
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
References: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Hang,

在 2026/12/6 18:04, Hang Zhengyang 写道:
> Requests that wait, such as readv requests on an empty pipe, hold
> allocations that aren't charged to memcg, so a cgroup can hold several
> times its memory.max in unreclaimable slab. Patch 1 charges the async
> data, and patch 2 the iovec arrays that vectored requests import.
> 
> The poll entries and the data of a single futex wait stay uncharged.
> They are allocated with GFP_ATOMIC and GFP_NOWAIT. With __GFP_ACCOUNT,
> the first is charged past memory.max, and the second fails there without
> reclaiming, even if the cgroup holds reclaimable page cache.
> 
> Tested on for-7.5/io_uring in a KVM guest without KASAN or lockdep, as
> an unprivileged task in a cgroup with memory.max at 64MiB. Each run
> queues requests that wait: reads and readv on an empty pipe, or recvmsg
> on an empty socketpair. The table shows the growth of the cgroup's
> slab_unreclaimable out of the growth of the system's SUnreclaim, in MiB:
> 
>                                       unpatched      both patches
>   50000 reads                         12.6 of 28.8   25.2 of 29.4
>   2000 readv, 1024 iovecs each        0.5 of 32.4    32.2 of 32.2
>   2000 recvmsg, 1024 iovecs each      0.0 of 32.7    32.7 of 32.8
>   40000 readv, 1024 iovecs each       10.1 of 648    OOM-killed in
>                                                      the cgroup
> 
> The full liburing suite shows no new failures, on this kernel and on one
> with KASAN and lockdep. The charge was not measured for compat iovecs,
> writev, sendmsg and vectored sends.
Reviewed-by: Tao Cui <cuitao@kylinos.cn>

