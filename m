Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728029;
	b=0nCFDJxLW7IOQ2VdEVSfwE9oCuU34qEwmZmwOip4GG4fBM9Y7ppjgL5bFMaNG29ep2HQ
	 Dy/vpIAaE2ROTZj5DcFLOGmoshX5Bby8sM9a+IYqzJ+erLg/EIY+RRg+nXq3ATUaG7xbb
	 sT5YzbpzUETBq3oiY3EobZjsPYBiRlym32EAP3M1FYxLHEf8yeW0B7tPCpH75Uz2wg0h4
	 tCwQ5yvk4lkYkYppAo2xYPPghQeDCQUrdDnywOdBj3qyHAZwYgCcb02NpIEz+IKVsSMK3
	 Yn+fzeSg26OO9MxYVxWJffUdnDcLENG8Q4VNm9jdBu54Vmw5xigVyhpMWRGkXtGFxPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728029;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xfqxwxOs7+3RrpyltcolpczNcena+WbFZY/fMy3EVEA=;
	b=DImLLIGFL4o42i4TCDjCnaOR5D/fdt2TQjeeXzxzWZFrUSh+6Je1KaoEX2PI31J/sSzD
	 5YNw0iefVdlqj+zRLuma9Ehz3lyNHgFIb99wcrOKSKyy/FISTQe0JqKEwy45z93e2N064
	 Uveonuwlt80kjPR8l7NlkG2RTaVMJAZxllKphuhAcvp6i/i8navdpfYqJPTxN9ACXWSOj
	 knM3OBounyYgxrUcrTM27v/UKvEy+X2OlGzMRaMyJQaBeqtIDSyaL3hIcwZIxihvPCB6o
	 gfWsNobEcFaNmO3X7bKCiC3AwOUjHdKUAyaAbCn+WNUdwVV2Isdn8KMuAJlrK1pe+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JO4PZ4Q0;
	arc=none smtp.remote-ip=91.218.175.102
Received: from mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DC9606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JO4PZ4Q0
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+XH8DxcgXkl2B4SseIKPEQcMY9csge4ukrIOB2O2WXk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796728024; v=1; x=1797332824;
 b=JO4PZ4Q0ayny0euas0J/6fz8+CahwRMuvLy4T5G7P72JgrbAeOMVdBj8VZNcTkQmYzCu+9xl
 //HwU3LcodxpsMxtHEa9yl2HDw7n2+AHGuH9NI1eRy711Zaslv5AQbDGAe1ubExrpeLqCE5Qh91
 9rwdm2rXY2/O64uRaoMdzRLU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a5a988bd05e761bb;
	Tue, 08 Dec 2026 11:07:04 +0000
X-Mizu-Trace-ID: a5a988bd05e761bb
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: zhujia.zj@bytedance.com
Cc: lance.yang@linux.dev,
	akpm@linux-foundation.org,
	mhiramat@kernel.org,
	pmladek@suse.com,
	senozhatsky@chromium.org,
	atomlin@atomlin.com,
	muchun.song@linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] hung_task: avoid losing hung blocker stack on budget exhaustion
Date: Tue,  8 Dec 2026 19:06:54 +0800
Message-ID: <20261208110654.9369-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261208095658.55907-1-zhujia.zj@bytedance.com>
References: <20261208095658.55907-1-zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Tue, Dec 08, 2026 at 05:56:58PM +0800, Jia Zhu wrote:
[...]
>We rely on DETECT_HUNG_TASK_BLOCKER for hung-task analysis in
>production, and losing the owner's stack once 10+ waiters pile up
>leaves us without the root-cause trace in the very cases where we need
>it most. I just want to get this gap fixed. How would you prefer to
>move forward: a small pid_t list, reverting 1440648c0fee, or another
>approach?

Ah, I see the regression now, fair catch!

Please do not take it as a personal attack, but I have to say, might have
gotten it way sooner without the LLM essay. Long walls of text are just
hard to follow ... and good or bad English *does not* matter as long as
it is clear :)

Okay, still not keen on a pid_t array or dedup cache. No good size for
it ... and no cheap way to cover every case ... no?

How about a simpler fix for 1440648c0fee instead? On the last warning,
when hung_task_warnings_budget just hit zero and we are not panicking,
just dump the blocker stack anyway.

Should work well for your case, where a bunch of waiters pile up behind
one lock(?) in a short time and burn through the budget all at once.

Something like (untested):

if (!task_is_hung(t, timeout) ||
	(!hung_task_warnings_budget && !hung_task_call_panic))
	sched_show_task(t);

Waiters 1 to 9 still skip the hung blocker, no duplicate dumps, and waiter
10 dumps it right as budget runs out. Not perfect if multiple locks stall
at once, sure, but it fixes the gap with zero extra state.

Works for you? If so, send a v2 with a short, plain changelog. We will
happy to take it :D

Cheers, Lance
