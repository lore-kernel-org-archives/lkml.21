Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821621;
	b=goBYqwZQavAjGnRnoa3velFZztBDoUUZnyzy9M07BToPY36dbfPczb4puup8nf9hZiHw
	 2bOvI6aABlWVcsIFNADAA392vNj162zCNI7MefrbkaRjGCNVmMD/NQQXye57oD2T94Afz
	 /f3fqvAVmc3kSHUUH6hwED3K+07xyyH3ytK1npIHjV72CPk7ZO1R0MiVzVLrlim6Tc018
	 HeBt8ug8ju2JUcnXV5GYY308/cmG3toPikaz1tSPlChByYVHrmiraPLWYzibKzsu3mgDC
	 GjSTbsQAFI1SDoZx2wo2gzj9lS+chNL6Z3YAbZEs+ewBZ4guXqX4lU263VdgtYyptDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821621;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TDyedNauQY7Xg4kdqvnomRChVsEISttdX7a00hc9DWQ=;
	b=nWnlfM+mwDCCHIRlkIalf9DmjGX+7dfMaC72O31dj7mYkyYNfjdJ3uNNwFUolAmSheVu
	 qM3FMwR7ZwUUWEZax5H8IqUrSCBSEU9cMw6hb8wEsVERIs8qWCr4YpM5glEq7FDa0uLCm
	 5eqDmr6cQW/NkCiO4FlQv+FFnC/HQnvs64KXMVqhwzBa6JofmF5mCZhxWDyWSZjbi7Arb
	 GIy7ZQR/qLIoZgs+32qH+KcqLiSMyIesI3X/OLzPZ3u3oqxVt8rwCuwKJYBvwICnfwjfk
	 Qgni6m+q2ZQi3WxHxvB6/g3OGKwYSOvt8TphfuQHrhzHr5C8Im5mHTKuT7dkFLLU85w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TpqfqyIE;
	arc=none smtp.remote-ip=91.218.175.12
Received: from mta0.migadu.com (out-12.mta0.migadu.com [91.218.175.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E903606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E903606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TpqfqyIE
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eAbWQwkZiyeXKDFfrznhB/HDtGhEoE4NNXgWLp5LvF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796821618; v=1; x=1797426418;
 b=TpqfqyIEqTO15X9W+dau6/FxwJX/3+SMB6U5d19hrCwZPVzvN7/USML5lb1AtZ7YoLfU4TkE
 xSXBLYXnZcNpFU0Lh+NTgd7y+00MLar6mFll4vPcTAeFtVSROUXKOu1x5JmVo5G3sAqT2hnj50U
 S43aCeNMblo+vznWF6NK6TXQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e5fbc1d5f7a422f;
	Wed, 09 Dec 2026 13:06:58 +0000
X-Mizu-Trace-ID: 0e5fbc1d5f7a422f
X-Migadu-Flow: FLOW_OUT
Message-ID: <3c9b9c74-22c0-4f97-81a2-c2d80896b6e1@linux.dev>
Date: Wed, 9 Dec 2026 21:06:49 +0800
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
Content-Language: en-US
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Petr Mladek <pmladek@suse.com>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Aaron Tomlin <atomlin@atomlin.com>, Muchun Song <muchun.song@linux.dev>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Leon Hwang <leon.hwang@linux.dev>, Andrew Morton <akpm@linux-foundation.org>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
From: Lance Yang <lance.yang@linux.dev>
In-Reply-To: <20261209115056.58598-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/9 19:50, Jia Zhu wrote:
> This partially reverts commit 1440648c0fee ("hung_task: dump blocker
> task if it is not hung").
> 
> Skipping the blocker dump in debug_show_blocker() when the blocker is
> also hung assumes the outer scan will report it later. However, if
> earlier tasks exhaust hung_task_warnings_budget first, the hung
> blocker's stack trace is never printed (~21%-60% of hung-owner scans in
> our production logs).

Thanks for digging into production logs!

> Since hung_task_warnings already bounds total output per stall, always
> dump the blocker in debug_show_blocker() again, while keeping the
> task_is_hung() helper now used by check_hung_uninterruptible_tasks().

Nit: only detailed non-panic reports are budgeted. We still print
summary lines after budget exhaustion.

I'd say "Since non-panic per-task reports are already budgeted".

> Fixes: 1440648c0fee ("hung_task: dump blocker task if it is not hung")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
> ---

Otherwise, looks good to me.

Reviewed-by: Lance Yang <lance.yang@linux.dev>
