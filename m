Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805656;
	b=XyJTjlMLaZe/yWihLanOM8YL1N07TWfhrIR+kCqkEraX30XwQt9mAA2wllHHgml6zvsI
	 IEmODjLdDbN9bCkWjEKDcspB/5JhaaU/k9IZT0nKgGr23/UqHt08tFIwfivwu4zA2tdqm
	 M5v/TLCdkq5KOgQSx2dnitSaqPe3GkA2dnnaADhwuB86dA9d9vZcIhe9XqUikHd8rBTom
	 selwXTvDLc8wfoFwH83/lzVaLO5LUeLdJ32IE2NTGgPSjr9O4KdKHY5hwHwb3dtIJQbN9
	 dud+qv0m1/Vk4hoIMSuUMV0h1JHWGv8x7hPxW7cQ983reCgyNSgoibqStSvZ73fuqZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805656;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=R90kJ9AS6we7YQDTcppmJcVHaF565TKlcapr+aqOCxU=;
	b=vVWiWI/IjOQ9vQbYTSd1bbaPR04c+VSuP+AzK5D83u+7N7jIAxEeljHFsV2AdxJyy6si
	 k4M71Qh6vWe8IXe1p/plk5ZTm2ZMJj2lvtnHIVYqe0L6nG9OFfnOZsJjXuZm8b/YzxjJG
	 2uEA1VLiYccel5+pO3LZdANKGliXCByHFECzKhjsdwHYHnFPTewza6iivYtnpQYUSjHMb
	 bijxn4R+UOLabfX65Jnd6kFPUkCfjJebLR4QGduusiDe9DbCmt/lGDbkdsWVeyuxnU+K4
	 xWjAkXyRUmQN5dzgCrqdWubLGe4AxuDRHvipik6OhLhWCvJZ1RpxC4P8EnAXNdJ5ynQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MOxxcFva;
	arc=none smtp.remote-ip=95.215.58.183
Received: from mta1.migadu.com (out-183.mta1.migadu.com [95.215.58.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B03D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B03D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MOxxcFva
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=knJpNZ7nlbeqdWRJ06QelAmSoGaezp5JVbi+Q1/85b8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796805654; v=1; x=1797410454;
 b=MOxxcFvaMCYHoR+zlkC5vHxHDsJMG3z5Q0604HAlTtDNnmyhFQ/sag5JhnCwLdAU+0Bq5fFP
 DKXw0//T8YYtdsnqbIaOhWUTe5fQkkfjDAqfx4Sx/CyPcuIzAGnBHN11Ph+R2wBCuJlFunf6EK+
 8veZJXOcxXP7yPRFNtXFK9G8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f27a1c87f8d8d5d4;
	Wed, 09 Dec 2026 08:40:53 +0000
X-Mizu-Trace-ID: f27a1c87f8d8d5d4
X-Migadu-Flow: FLOW_OUT
Message-ID: <e986853d-e3ab-4322-98b3-16d4f5cde790@linux.dev>
Date: Wed, 9 Dec 2026 16:40:45 +0800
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
Subject: Re: [PATCH] hung_task: avoid losing hung blocker stack on budget
 exhaustion
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, Petr Mladek <pmladek@suse.com>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Aaron Tomlin <atomlin@atomlin.com>, Muchun Song <muchun.song@linux.dev>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Leon Hwang <leon.hwang@linux.dev>
References: <20261207051706.25100-1-zhujia.zj@bytedance.com>
 <20261207083438.84769-1-lance.yang@linux.dev>
 <20261207122422.23923-1-zhujia.zj@bytedance.com>
 <20261208063851.94364-1-lance.yang@linux.dev>
 <20261208095658.55907-1-zhujia.zj@bytedance.com>
 <20261208110654.9369-1-lance.yang@linux.dev>
 <20261209081155.66197-1-zhujia.zj@bytedance.com>
Content-Language: en-US
From: Lance Yang <lance.yang@linux.dev>
In-Reply-To: <20261209081155.66197-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/9 16:11, Jia Zhu wrote:
> On Tue, Dec 08, 2026 at 07:06:54PM +0800, Lance Yang wrote:
>> Please do not take it as a personal attack, but I have to say, might have
>> gotten it way sooner without the LLM essay. Long walls of text are just
>> hard to follow ... and good or bad English *does not* matter as long as
>> it is clear :)
> 
> No offense taken at all, fair point! I'll keep things short and plain
> going forward.
> 
>> Waiters 1 to 9 still skip the hung blocker, no duplicate dumps, and waiter
>> 10 dumps it right as budget runs out. Not perfect if multiple locks stall
>> at once, sure, but it fixes the gap with zero extra state.
>>
>> Works for you? If so, send a v2 with a short, plain changelog. We will
>> happy to take it :D
> 
> I tested this against a week of our hung-task logs (budget=10). It only
> catches ~58% of the regressions from 1440648c0fee. The rest still miss

Good data, thanks!

> the owner because task #10 often blocks on an untracked wait
> (task->blocker == 0) or a different lock.
> 
> Given hung_task_warnings already caps the output (and non-hung blockers
> already dump up to 10 times anyway), how about just reverting the
> !task_is_hung() check in debug_show_blocker() instead?

Okay, let's go with that. Please send a proper revert.
