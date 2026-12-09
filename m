Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803929;
	b=es1dMWFkASI8CrzTRgLsFFalzozzw4fV2hAFCzjxajlYHyWKbQuGyViDNJPf51sTaLf1
	 SQ3MSL/7GObAOtT6zxtR+lbGSASbNrNbnbj2dXTRLma9Y52rQpFCrCN5QTC3QKXhv+uVv
	 R7RX9auaiYc6izB2HX6w0IfY7R9C94UBeiow9lILm+1+TU/8tkB8mW7YVYYXDTgbZh+M9
	 v2/zWxCbm8LOm5lD69P5SqfOE3NfD7mICZB64Q95mu9/J0CPXAHuW3svtP7ST1PGGA4vk
	 OZxJno2s0d9mLxkx4kzMpN/XWXuODyCy8U70DczbA0DVzYPT9Q2nvMiLcLnHsamdd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803929;
	h=DMARC-Filter:DKIM-Signature:To:Subject:Mime-Version:
	 Content-Transfer-Encoding:In-Reply-To:From:X-Mailer:X-Lms-Return-Path:
	 Date:Content-Type:Cc:Message-Id:X-Original-From:References;
	bh=R3ATW4V3GKt7BCTLoVl7hUDSv5o8BWS7hla/z0fxKsQ=;
	b=z1DIgPckcr528d6nyrC5C74dSWTdVulo87WEcDz4iHc15lGjG10NN7lvOY221Fua8z51
	 B2svJAt244umaTdYkfgtIyYjIRQ13FwhgTykOiuLOL1XSLljjH+57gLipZEXbWo/RuJkx
	 nOJvvqmzNhyhh8lNV4UqPq/Dyk0QEDHqABHtJmWpa2rk124tK5KpIEyZ/NHr19u/Zay13
	 +AQE3oJfeFoaKb9eFOM+WFgIqeEujeTI9sXf0hVxUfmPJJWg91Ei172H8Xkdio1gzCJbm
	 qqrKXflwmMz5d6csx+6dutLsRPMK3+kY6EOYVUw+PlfOPHO9s5kSLGjIZUuPi0zFYOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UUgkZ2Mq;
	arc=none smtp.remote-ip=209.127.231.111
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F43606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F43606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UUgkZ2Mq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796803923; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=R3ATW4V3GKt7BCTLoVl7hUDSv5o8BWS7hla/z0fxKsQ=;
 b=UUgkZ2Mqt3s4G9ce0qsP0MwGYseYbzAgz48g6PW5LtSO566YQlyhRy5bpa9B9NYo/w7QDO
 I9YJwN12sgFC4dh1OfqBXVUbdFUkiHpRJAi+7/IjttJoE0AKl/llWiS3KwawvFcSIXdXhD
 tujsdG0h9QuWDwGsg0HblUVQn6ptsIsILFI4FgzvAx/VuS7uLq0UNzyI6pdm1G6WINNJBh
 bsNw4YsY+ECxMRqZU5+TMjBbU66pqv67hlTUzHAbu9A8mkspSjuLcVTh1x9PugWRN2VhJo
 OMDGCvBAygcBkCCdJBz4QSlRtG3LAevkrJ3ShnCLbXnv5oSbtpWS48VMWBL4KQ==
To: "Lance Yang" <lance.yang@linux.dev>
Subject: Re: [PATCH] hung_task: avoid losing hung blocker stack on budget exhaustion
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261208110654.9369-1-lance.yang@linux.dev>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b190d50+e90a6d+vger.kernel.org+zhujia.zj@bytedance.com>
Date: Wed,  9 Dec 2026 16:11:55 +0800
Content-Type: text/plain; charset=UTF-8
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Sergey Senozhatsky" <senozhatsky@chromium.org>, 
	"Aaron Tomlin" <atomlin@atomlin.com>, 
	"Muchun Song" <muchun.song@linux.dev>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
Message-Id: <20261209081155.66197-1-zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
References: <20261207051706.25100-1-zhujia.zj@bytedance.com> <20261207083438.84769-1-lance.yang@linux.dev> <20261207122422.23923-1-zhujia.zj@bytedance.com> <20261208063851.94364-1-lance.yang@linux.dev> <20261208095658.55907-1-zhujia.zj@bytedance.com> <20261208110654.9369-1-lance.yang@linux.dev>

On Tue, Dec 08, 2026 at 07:06:54PM +0800, Lance Yang wrote:
> Please do not take it as a personal attack, but I have to say, might have
> gotten it way sooner without the LLM essay. Long walls of text are just
> hard to follow ... and good or bad English *does not* matter as long as
> it is clear :)

No offense taken at all, fair point! I'll keep things short and plain
going forward.

> Waiters 1 to 9 still skip the hung blocker, no duplicate dumps, and waiter
> 10 dumps it right as budget runs out. Not perfect if multiple locks stall
> at once, sure, but it fixes the gap with zero extra state.
>
> Works for you? If so, send a v2 with a short, plain changelog. We will
> happy to take it :D

I tested this against a week of our hung-task logs (budget=10). It only
catches ~58% of the regressions from 1440648c0fee. The rest still miss
the owner because task #10 often blocks on an untracked wait
(task->blocker == 0) or a different lock.

Given hung_task_warnings already caps the output (and non-hung blockers
already dump up to 10 times anyway), how about just reverting the
!task_is_hung() check in debug_show_blocker() instead?

Thanks,
Jia
