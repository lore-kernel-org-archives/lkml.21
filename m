Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258897;
	b=N+Fkb53A1goOeh5K2Ur4t9jFMGN79krZAOWFeB8nTaIGhn1vy23vAn1nsFFjvChAU5yN
	 ELSRC02Rasp7JbZduYX0mb+0cWtGM1dlOdqNPQIjSA2kMuywcG65P6SZTBv+OUhZX8/AW
	 fevFhb1slNfZGS56hy/lhTDMDNjvkngfiuiuSa8S5L6nehalt2TFNaAmlED1+rnGTeqpS
	 UuHrqh/Ty4ujiaPpdcqChArjTuQl1GUPIWrS6m+CPgqWv6r3yFobwMrM3LGWUUAVcpvqs
	 s9yLYXqC5YgXnkdDNeIEcl8wZjA+8SUZEmPPI+e6NaAFDlMwXN1bONz2tdU0le29xEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/Hj3GUGbZx5z1xGPaUFcYP69xaBft9cqoPjosGofTH4=;
	b=vhj8+x21Of9Go3Ks1Mw6ka1LC1XFCVIMjMdQ+dAhMbbbWtjjz9kRUwuOXU0B8xRMPCvi
	 wXivsXr3gI15Nc7lUfVqOVBHhz+kZNPbOrN1UZZJfyJMQqaGDzuGaThBzx+63hd3KKQx7
	 XDJHy2/0Hr2NJOMskyxcs09RYRriRWqqIfFtEFOfF4LS4nekORHwAnUU/0X/LalI8oaCL
	 TmE7S+EJwhvB7c2yEs1skNpaIkCh7oupIMB/JFdJ7mYmZVPKh6NSESdQs7cr46nVvKx1h
	 pEGV0/KXxOetv/6/9nN2SeXHDZ3LAQiS6WMQWGrFjBFeqVGg61Lx+o1chDTVe/OwYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oeTJ9G1y;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178AC606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178AC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oeTJ9G1y
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389f9109379so3848064eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797258896; x=1797863696; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Hj3GUGbZx5z1xGPaUFcYP69xaBft9cqoPjosGofTH4=;
        b=oeTJ9G1y7NoavZO9vl3jQ97Ul6Z9a4njNGi+bkV7FNfhv5myZaeSAE45CBg7zajAr9
         n4bc6DEtIJ+iV6oUrScuV/5fQbZ6mpBTtWRzfS9eSmHUnWDwO+858SaT2xCm7SGV8+4B
         vigp6zpGHeiZKrYQeUlNByreMRhg8zR25SBB8OuyXhMPRR2Rzy8o+iqnHcj3KebeL4oG
         5GdTV8f1RtY278diViSyDMTR3/3JezdrYlPYG60XIoEAjzatgsCepc/NG1DkgrJiqFyx
         7nwbhD2pCQkvvCC1OYQ5rJKDbsvDpWXYNIdBuOQZkKN+WJ1hU9UGYP41YNfwTKw5whbs
         u9Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258896; x=1797863696;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Hj3GUGbZx5z1xGPaUFcYP69xaBft9cqoPjosGofTH4=;
        b=d2DA0rUJ8cH2TZELOF1Vu7txtDbuMe9JQsn8a9v2Shu/q9vUa7E3rEIMlBHG1eoXW2
         BFruyJVokmdqHHNrXHSO/tgPYSK7TVeIQAA22MSx8vvOUXaFTfMwTaKxMSU0cD/2Ksv2
         UrqXtGHH3pwbeGI6eKnAe/wz5TuEwgvPtMDJIDVjdf0GfbPDqcV+JaaplTgshvjwQr9h
         xWnPlIuQjz3miUApGkTT1X/2GzaE4/E2nDOa5rH87c+lp65Xi3U34wJO1Lu6LdqSMZuZ
         33oeCun6uFDDx2CiFgpNtnfwV4llu6k9nhdaxK+hfD2gbjjcJRHj7K+f4jS/B7+chjJP
         NKXg==
X-Forwarded-Encrypted: i=1; AL+hErGRkZOJp/2XWemQq09AacahvD+y9ZfGqHtTV+VZKskxVvYQY+PFD6jV+FE75oacXCAf6n4TVNHQQ0ZfD4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d3tVN5oyT56VriqiHj8gzdyQn2B2pzo0cD++W70C0NHxRt/yr
	H9QEMYpkvyr3vAjgRbezLEwCMdaWTomxbyuXbWMkMyYOE93ACQKJgl4XiGnUSBsNGQxXr84i2g/
	9FJEFPNBD2g==
X-Received: from dycmc21-n1.prod.google.com ([2002:a05:693c:2215:10b0:383:7f56:6996])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2d94:b0:387:6822:49c
 with SMTP id 5a478bee46e88-389fc97ad67mr8383907eec.31.1797258895630; Mon, 14
 Dec 2026 06:34:55 -0800 (PST)
Date: Mon, 14 Dec 2026 06:34:51 -0800
In-Reply-To: <20261214105401.GN2668804@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214105401.GN2668804@noisy.programming.kicks-ass.net>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214143451.3517877-1-irogers@google.com>
Subject: [PATCH v2] perf/core: Fix stuck rotate_disable on fork() inheritance error
From: Ian Rogers <irogers@google.com>
To: peterz@infradead.org
Cc: acme@kernel.org, adrian.hunter@intel.com, irogers@google.com, 
	james.clark@linaro.org, jolsa@kernel.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, mingo@redhat.com, namhyung@kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Before iterating parent_ctx->flexible_groups in
perf_event_init_context(), parent_ctx->rotate_disable is set to 1 so
rotate_ctx() will not modify the flexible_groups tree from interrupt
context while sleeping allocations run in inherit_task_group().

If inherit_task_group() returns an error while iterating
flexible_groups, jumping directly to out_unlock skips resetting
parent_ctx->rotate_disable to 0. Because the parent task survives the
failed fork(), rotate_ctx() permanently returns early for parent_ctx
until a subsequent fork() succeeds, starving overcommitted flexible
events on the parent while perf_rotate_context() continues to trigger
on every multiplexing tick.

Break out of the flexible_groups loop on error instead of jumping to
out_unlock so parent_ctx->rotate_disable is always cleared under
parent_ctx->lock. On error, inherit_task_group() either leaves
child->perf_event_ctxp NULL or clears inherited_all, so the child_ctx
cloning block is still skipped.

Fixes: e7cc4865f0f3 ("perf/core: Fix event inheritance on fork()")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---

Changes in v2:
- Drop the redundant !ret check in if (child_ctx && inherited_all) per
  Peter Zijlstra's review, keeping only the one-line break fix.

Fuller explanation of the error paths and verification:
When inherit_task_group() fails in the flexible_groups loop:
1. If alloc_perf_context(child) fails, it returns -ENOMEM without
   clearing *inherited_all, but child->perf_event_ctxp remains NULL so
   if (child_ctx && inherited_all) evaluates false.
2. If inherit_group() fails, inherit_task_group() explicitly sets
   *inherited_all = 0 before returning the error, so
   if (child_ctx && inherited_all) again evaluates false.

Verified in QEMU with an out-of-tree 1-slot mock task PMU opening 3
inherited flexible events (all rotating ~1/3 time each before fork()):
after forcing an -ENOMEM failure in inherit_task_group() during fork(),
2 of the 3 events got 0 ns running time over a 120 ms spin on the
unpatched kernel, whereas with this fix all 3 events continued rotating
evenly (~40 ms each over 120 ms) with zero lockdep/atomic-sleep warnings.

v1: https://lore.kernel.org/all/20261214012919.263101-1-irogers@google.com/

 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..e8eb9f18e311 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -15311,7 +15311,7 @@ static int perf_event_init_context(struct task_struct *child, u64 clone_flags)
 		ret = inherit_task_group(event, parent, parent_ctx,
 					 child, clone_flags, &inherited_all);
 		if (ret)
-			goto out_unlock;
+			break;
 	}
 
 	raw_spin_lock_irqsave(&parent_ctx->lock, flags);
-- 
2.56.1.987.g2ec0ab4260-goog

