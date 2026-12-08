Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723830;
	b=IhOo7EXlyqOjKU1c6Z1WHtvcVxxGXN+g7TT5ctdCi/hn8OeitDd5ZsbvDF4BTFLWWKYX
	 CFHQW0C8f+TYBG/9pprPgnxbEU/mWnH+1BQMkW9NdiEm5G/3HXjoigh7uKVEQpp4jo75L
	 9EYNInK8sGhKGmvOiT7MJfUgYbaFryuyz9bvzKUtTrOZs1aSP5MF0i3NrVrVVguzi4Kts
	 iG3KZQrUIcoe5IM9YA/DNxuedDzd/m5Q19tHL5PstK5I/lDlKRYCjL3fvmqM/4CU3OG10
	 vPF746gLFRL6rit9sXc1LWEcD27ptEGONTP8zHvzELmfx7wFerPpE2U8bJVCE8brWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723830;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:X-Lms-Return-Path:
	 X-Original-From:References:Content-Transfer-Encoding:Cc:Mime-Version:
	 X-Mailer:Subject:Date:Message-Id:Content-Type:To:From;
	bh=F2/8peDe5X6sdjHoKf/bvyh+vkHHK2MQNDyLJATf4jc=;
	b=BLLzaDwejjsYXOmoHXmaKhEF61iEw5pn9xLCnyvXTX4VhFRjkWX+bQUSFVYqFTldOsYx
	 fsNaaIYzZwBMFThc0OOeNce++kPpb+T0EDSjp7s6NRzZBTXB7DcsnfkBVrCiP9e7iTSfA
	 h/0AXXMFQha1FtvlMpcFf0sTmMznds558c0mnEUnyBz1NS5D1fdsxXSbjxJgVB/t8gj3R
	 5ZMN7uQtlUCMVXkIyCmn2sYk21dcInMFPZbnLGdu3oTscNHxkPa/xR0N3WAvebOUtDBwj
	 5N8asLffHQv8SwVUsWUs1Q5dwcHptPuT4P+eYzKZ8xb0Aqig1E1tnudBYiN8cpzveiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lj6qEkUe;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3B1606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3B1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=lj6qEkUe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796723823; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=F2/8peDe5X6sdjHoKf/bvyh+vkHHK2MQNDyLJATf4jc=;
 b=lj6qEkUeSAQ7xqw7uV3RMJU/OSOsSxXZLBauKMrUK5biEWHBq07w0RhAVDcmsqJ1ItL8Rk
 hByEM6hOHjCnypFKd+E78v2h4ND1HF0el2lZ9sZb6z0bG7TwOh/GdP1VSSQUMeWCXrCi4t
 IjpSYf1le+I/7zvM9PwKHw9aPL6K5HoeJ7epiIJydQdO0J3jzyHE1zHGjewWqAZDPfbuW8
 2QMB3wUblz68M7NPCzpiKSj5Enim59mEju+fHEfKiBqzQCihImAZtcaJBTAq+Jgtw5DPhP
 vysLceNMvRaZeg2Jk59aog/eGbUq3ZFTPv5cCwB08WGmOa98XCt7gaEjS/VjEg==
In-Reply-To: <20261208063851.94364-1-lance.yang@linux.dev>
X-Lms-Return-Path: <lba+26b17d46e+797ba8+vger.kernel.org+zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
References: <20261207051706.25100-1-zhujia.zj@bytedance.com> <20261207083438.84769-1-lance.yang@linux.dev> <20261207122422.23923-1-zhujia.zj@bytedance.com> <20261208063851.94364-1-lance.yang@linux.dev>
Content-Transfer-Encoding: 7bit
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Sergey Senozhatsky" <senozhatsky@chromium.org>, 
	"Aaron Tomlin" <atomlin@atomlin.com>, 
	"Muchun Song" <muchun.song@linux.dev>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Subject: Re: [PATCH] hung_task: avoid losing hung blocker stack on budget exhaustion
Date: Tue,  8 Dec 2026 17:56:58 +0800
Message-Id: <20261208095658.55907-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: "Lance Yang" <lance.yang@linux.dev>
From: "Jia Zhu" <zhujia.zj@bytedance.com>

On Tue, Dec 08, 2026 at 02:38:51PM +0800, Lance Yang wrote:
> Well, thousands of tasks piling up behind a lock? Something has already
> gone seriously wrong ... I'd be looking into getting a crash dump from an
> affected machine at that point :)
>
> We have hung_task_detect_count as well. You could monitor it and have a
> local script grab a snapshot when it spikes, while we can still capture
> useful debug info. Expecting blocker tracking to cover all of that feels
> like a bit much to me ...
>
> And TBH, your reply looks kinda LLM-slopped to me ... !!!
>
> Using LLMs to write code? Fine by me, as long as you understand every
> line and have actually tested it.
>
> But for discussions here ... would you be happy if I let my agent take
> over my inbox and review your patches for me?

Because you doubted this happens in practice, I used an agent to search
our internal production systems for matching incidents and draft the
English for me as a non-native speaker; I reviewed the reply myself
before sending. If the structured formatting came across poorly, I'll
keep it plain, but using tooling to gather real incident data and help
with English is completely different from letting an unattended bot run
an inbox. Let's stick to the technical issue.

The thousands-of-waiters case was only answering your question about why
hung_task_warnings=-1 is unsafe on serial consoles. Even for large
non-panic hangs that exhaust the budget, commit 36dd57d0ae96 ("hung_task:
log summary line when warning budget is exhausted", which you suggested
and reviewed) explicitly targets keeping dmesg diagnostics useful "during
system-wide hangs" without relying on panic or crash dumps. More
importantly, triggering this bug does not require thousands of
tasks: once 10+ (or a few dozen) waiters block behind a newly forked
lock owner within the same check interval, any small serial-safe budget
is exhausted before reaching the owner, while the machine is nowhere
near needing a full crash dump.

On v6.15 through v6.17, dmesg captured the hung lock owner's stack out
of the box under default settings; since commit 1440648c0fee in v6.18,
it logs "likely owned by task X:PID" and drops X's stack completely.
This is a degradation of in-kernel diagnostics, and asking users to
write custom userspace scripts around hung_task_detect_count does not
fix it.

> Yeah, much simpler. Still feels kinda half-baked to me, though ...
> PID reuse within a scan comes to mind.

Blocker tracking already explicitly trades strict guarantees for low
overhead ("a practical hint" in your commit 194a9b9e843b): since
semaphores lack ownership, sem->last_holder can outlive the acquirer
across an RCU grace period and hit task_struct slab reuse. Cyclic PID
wrap within a single scan is far less likely, and at worst skips a dump
rather than dumping an unrelated task.

> And I still wonder why khungtaskd has to do blocker dedup in the first
> place. Afraid we won't find a good answer anytime soon ... quite a few
> people have tried, myself included.

khungtaskd didn't do blocker dedup until commit 1440648c0fee (which you
acked) added the partial task_is_hung() check and introduced this
budget-exhaustion regression.

We rely on DETECT_HUNG_TASK_BLOCKER for hung-task analysis in
production, and losing the owner's stack once 10+ waiters pile up
leaves us without the root-cause trace in the very cases where we need
it most. I just want to get this gap fixed. How would you prefer to
move forward: a small pid_t list, reverting 1440648c0fee, or another
approach?

Thanks,
Jia
