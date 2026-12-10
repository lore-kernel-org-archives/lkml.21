Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888296;
	b=G3kYHRKhvvQKFNyvItkvV9LJuDTKK+5ZAdgD4QQhF9zjy99WrYLLC8ZehGx4UlPt9rjo
	 1U1hcQ688fw2lrwVGLZnWdSCVKlZuwMkpSZQQ8g7aCD9rxL/6C06bz8SWtLwd/aryf+hN
	 BZELJVcPrGxQ9yDM91fXmwrzcWzSQ/CQH85ZcydZB7LOY+ZwRr7Pu24yZlILgUTggzDxY
	 uC2ugJNKyZjBCuT7S1pRkcgkd9KDAIl4/P5qbi031px7Lw6NOE5vzBe9S3A60dgOqg3vH
	 6g7hED8RtditzhUKM/yLVKBK42BdfYPEl++o17+/x24JI3SBDYH/jB7f6c3WebwQDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888296;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XdnSVbQM/1sVFgWysKDQDHzCPF4anEipbU/VOjXobuE=;
	b=g/6l9zQsEOkmGGhe4g4FBZjdB5v1Mr2rNGfOxOsKKt7u4+dMcG/01pe6buVaQaEylKef
	 a32WJ3pZjInqwWx79O4LgSNxaA5Uw6rH3mIVLaDt7Z6zGW/iilj6/Wq6lbFWC3uS/6nQf
	 wjyqEj6ygpap4Jef/hMJTN4FgyoTJDXJOlGAqx71uUigqGD/pOBVkSunm/C3IYtPCKyyb
	 KAtaiVa1SqS8jgH1HDELJEd0SVnJ6KsmYcxkWgxvrNbJ/BvEKKu8BV7kKODcMKWfe/hIY
	 TjBKSQso2rh6OSDTJ1ibZmYXmyBWzcocLzTqnJ5vCkrwwgveERv/LM/B+ldkqZ1VZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L3rmab+q;
	arc=none smtp.remote-ip=91.218.175.99
Received: from mta0.migadu.com (out-99.mta0.migadu.com [91.218.175.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5976606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5976606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L3rmab+q
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=d1LSvKZtZGPzi2+2VIL/GrPp0uN2v5ShwnkmMCYpofA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796888294; v=1; x=1797493094;
 b=L3rmab+qRgVlDOFnUUmYf+meLzpLrB8EZoA94JWvGg6oxpIxEHMfgEXWoR7KvyuBLddy7dtP
 jTvQfrfBJzuYPhw/5ZqOvAiN03xJmbtxLcQXATHaWSrzHvc5m08FXtAqL/cpZyQZshJQUeHmIWz
 G8kcod/obLk+RvelDgKG3U1E=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 585aba0ffc7dffcd;
	Thu, 10 Dec 2026 07:38:14 +0000
X-Mizu-Trace-ID: 585aba0ffc7dffcd
X-Migadu-Flow: FLOW_OUT
Message-ID: <e3464693-9577-424f-a3ce-f13ef8c9cd6f@linux.dev>
Date: Thu, 10 Dec 2026 15:38:06 +0800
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
Subject: Re: [PATCH] Partially revert "hung_task: dump blocker task if it is
 not hung"
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Jia Zhu <zhujia.zj@bytedance.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Petr Mladek <pmladek@suse.com>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Aaron Tomlin <atomlin@atomlin.com>, Muchun Song <muchun.song@linux.dev>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Leon Hwang <leon.hwang@linux.dev>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
 <3c9b9c74-22c0-4f97-81a2-c2d80896b6e1@linux.dev>
 <20261209222642.9ae664db5cbd51681ea2684c@linux-foundation.org>
Content-Language: en-US
From: Lance Yang <lance.yang@linux.dev>
In-Reply-To: <20261209222642.9ae664db5cbd51681ea2684c@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/10 14:26, Andrew Morton wrote:
> On Wed, 9 Dec 2026 21:06:49 +0800 Lance Yang <lance.yang@linux.dev> wrote:
> 
>>> Since hung_task_warnings already bounds total output per stall, always
>>> dump the blocker in debug_show_blocker() again, while keeping the
>>> task_is_hung() helper now used by check_hung_uninterruptible_tasks().
>>
>> Nit: only detailed non-panic reports are budgeted. We still print
>> summary lines after budget exhaustion.
>>
>> I'd say "Since non-panic per-task reports are already budgeted".
> 
> This?
> 
> Since non-panic per-task reports are already budgeted, always dump the
> blocker in debug_show_blocker() again, while keeping the task_is_hung()
> helper now used by check_hung_uninterruptible_tasks().

Yes, thank you!

