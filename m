Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905922;
	b=khCNiqo0zu764NpF/VoBVdG1JFg49oCtGuCFS6GF7zFBgxOm+yKUdYHa7ZVugfPOaOML
	 aH/TBrrjnTVGlqzrS3WveRl5bcVKepru+eIZQxBPlb0o12EQwGWg+Q7dsS4I7O5Ob7spW
	 HpafgBRtybkXWxD90cwd+uM21agU+j/NwN91TFixY+6fkkBI71SaceCXRKM9KaBkoeyV2
	 qFTFKL2SaAJkNFaTtgtikAQ36YP6qm8km+gZWjz8MRbXhqaNkQ0HmKEASNqoBC4SdfIxa
	 ABr+QMQnuwrh1I25v4x355KA8HZAVpZNcgIlOo+pZBxuDeYEHo3NvoWPNwcrjEEhGqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZLpg9KKFYaeNdYX663UZpItyXffYKOLYLkgsDHGGl+8=;
	b=kyj0wKQHvCUEDgZDR+HXOHlAkDlCGMVxRkIVQUW1wSF+4G49leRzQjvKfFTWH7yABf5O
	 THF6E3LogjXWVEbP29LponTb1EQtVK7p1ub/lpYAfVHFDogYHVpM218hGBH22ydYoHKQ1
	 4PFP0tH3MnsgYtTGFxz8t+tk2ir4tE22hU4IVX5QH7hEotEbDmNm3/CYWnmuUPlSGCHnw
	 ofNdGZU50KgRS8IBq1IJfPuHxOYejYy6EOKRuIh4u5Tmn2BpU6gyXDnPB8PRDBBnKFKXY
	 nLMo61a8NfG59A0y2d2KaulNcXe8lyX6IPpDkjdP8szup2rklB/k3JHGxjGWOeBNKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh27mF8k;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC85606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC85606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh27mF8k
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso1012158eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905920; x=1797510720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLpg9KKFYaeNdYX663UZpItyXffYKOLYLkgsDHGGl+8=;
        b=Gh27mF8kXiRuPXWHKxksdZ0zM35fCnSVkJ7HIvSgp3Kuf5J5tOIOoBGvnOEmMzfCyo
         kF2m9sgKCmtZyPlbqkUxWRmcIxX+h0UBJ8wIi31XMSU5p62E4Yfn+7VI+qFAthndGlyi
         VSh1wIK+U3g/W7RaFwOnCtawCe9ZT2wbPKcJoTj+nJf+AsUHAz9ROlsA0q7K3TPeSeDY
         Filjeo+0MsmaZnKUV3S1dJm5dPxKKkd3aZTIldacEwl3pqhHTeDuk/3g/+8LWXBmCRoK
         B6ZuLbUgRYtqNDVfBBPXPVIiwbgS/3sjtGaP6qSzFSjqLtcS9iiZsVnuANe63h8UdyME
         e6Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905920; x=1797510720;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLpg9KKFYaeNdYX663UZpItyXffYKOLYLkgsDHGGl+8=;
        b=R3arIM07s/HTyzHjFx9OEhVNPHGpfvVfsDM4OzWRbsorFSkJWtkdKLgbfGTg0il3hQ
         zgmIGE0yAeHj8YsCzMHojyEcWX822By3nU1IBDX9ELLe1g8VtqAjZ8Fs/EVLvMpufpvF
         YvKrhVsPMzqXUS1UKTXM0iE0kLUW3Xbha6VKX3JAfvi3SRmXvopZaRNAzy8HyD1KBOAj
         Jp9lc7/Ge7J6RJDfcZXhBTVnc1UOOnbauv+9r0pdk+snooSIdnjWJoXvnbYBC8qUfUJ3
         U1SwZ/ZFx6GXePf68Y3nd1sKMK5PwQt6D4wDqdlpnt6xrdSU6digJOd5cc89EAB6rAcc
         nBUQ==
X-Forwarded-Encrypted: i=1; AL+hErF8BjFobG0Vkswgf1KCJGNWnHA7DGK8HEuQHkMsnaarwnQvdUfJVszYJFRz36KP7sxuiJPkaANfh8Hp8vM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zgecHP3+ZTIpruWzxDyRl7yNwk48+l7ivnp6uhahctI+JQe72
	IzG4x4e1udD/sYMpDCzzc4cA2QRfrV//elLqlefKM3hjiFb3t4CTcH9h
X-Gm-Gg: AZFdTZcJq3olzhMjT61TjUX6xZiExxmXS4CxmKCbKVytBhNTiua5ZWf96nU6aB9Cmyi
	fQpNwDiJS7bNgLf+VaIyc8gcuB+TqE0vYdTqzhX6oBzuxDvYxjgnuFnVqRkKGutNyAmtM44eVVc
	WcF5sHAqpr6BMilzAb50ijKj1RFRRbYS6F7ddwoVNhksnwKNMwlKlFwm6V/n+JFCeTiWxjIb5mU
	O1uDMA1Nv8f909ozFAr9DZrsm/vQfOLMP6HTxTdkVeRh/Zetkw4hnSTBm7k84Y+zxlKd3h25YUI
	1PU2IV/AjMYxu4G+KEv3i7T/42Tt6JVIdzZEBzXoozNMe9OGKQ00QN0D9KQLfwhKDueXPNDpMoe
	4W2NGVy2glPfIPGWQ+m3X20wL1a8VN1XY8vYoJHpk8iswXCRM6LFddnMGKlPoHwKJtd5MfjdrLB
	ty2h/lkOXw7Qk9xFK48/iIIt4+iAAzpoW3oA2EiITalz52nLnn+ZbZHBOgytfCFv/eiA+4hQ1JE
	o4ceZ+EfnL9i4skaeRniWC1nmJz0yd98oGJgmOzxYG36f4dlMxPf4MLrelGWssfb1ThppkKa9VK
	Cg2gvXvBEr6JLvYvGTg1uzMxXccn4rnwRrPIi4G+zzHLkTpy5mdPju20+MolHtG7lawCqyEA903
	rn+TD99zg9D8VP7tRJ75sbEM=
X-Received: by 2002:a05:7301:3d0d:b0:383:9f52:e54d with SMTP id 5a478bee46e88-389ccaf5fd7mr3566232eec.8.1796905919987;
        Thu, 10 Dec 2026 04:31:59 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm19984471eec.2.2026.12.10.04.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:31:59 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	co+ee82944c9f40b611@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] perf/hw_breakpoint: Publish attr.bp_type under bp_constraints_lock()
Date: Thu, 10 Dec 2026 04:31:04 -0800
Message-ID: <20261210123103.1212333-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

modify_user_hw_breakpoint_check() updates slot accounting under
bp_constraints_lock() via modify_bp_slot(), drops the lock, and only
then updates bp->attr.bp_type. A concurrent perf_event_open() for the
same task reserves its slot before taking ctx->mutex, so against
PERF_EVENT_IOC_MODIFY_ATTRIBUTES on !CONFIG_HAVE_MIXED_BREAKPOINTS_REGS
architectures (e.g. arm64), task_bp_pinned() in that window classifies
the breakpoint by its stale attr.bp_type and admits one slot past the
limit. Releasing an event then indexes bp_slots_histogram::count[] out
of bounds:

  BUG: KASAN: slab-out-of-bounds in bp_slots_histogram_add (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:662 kernel/events/hw_breakpoint.c:244)
  Write of size 4 at addr fff000000703d410 by task init/72
  Call trace:
   ...
   bp_slots_histogram_add (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:662 kernel/events/hw_breakpoint.c:244)
   toggle_bp_slot.constprop.0 (kernel/events/hw_breakpoint.c:479)
   __release_bp_slot (kernel/events/hw_breakpoint.c:615)
   bp_perf_event_destroy (kernel/events/hw_breakpoint.c:622 kernel/events/hw_breakpoint.c:943)
   __free_event (kernel/events/core.c:5808)
   _free_event (kernel/events/core.c:5874)
   put_event (kernel/events/core.c:5952)
   perf_event_release_kernel (kernel/events/core.c:6062)
   perf_release (kernel/events/core.c:6072)
   __fput (fs/file_table.c:512)
   fput_close_sync (fs/file_table.c:618)
   __arm64_sys_close (fs/open.c:1574 fs/open.c:1597 fs/open.c:1584 fs/open.c:1584)
   invoke_syscall.constprop.0 (arch/arm64/kernel/syscall.c:35 arch/arm64/kernel/syscall.c:49)
   el0_svc_common.constprop.0 (arch/arm64/kernel/syscall.c:121)
   do_el0_svc (arch/arm64/kernel/syscall.c:140)
   el0_svc (arch/arm64/kernel/entry-common.c:797)
   el0t_64_sync_handler (arch/arm64/kernel/entry-common.c:816)
   el0t_64_sync (arch/arm64/kernel/entry.S:606)

  The buggy address belongs to the object at fff000000703d400
   which belongs to the cache kmalloc-16 of size 16
  The buggy address is located 0 bytes to the right of
   allocated 16-byte region [fff000000703d400, fff000000703d410)

Inline modify_bp_slot() into modify_user_hw_breakpoint_check() and
update bp->attr and bp->hw.info before releasing bp_constraints_lock(),
leaving unchanged-bp_type callers unlocked for atomic ptrace paths.

This change was developed with assistance from an LLM.

Fixes: 26c6ccdf5c06 ("perf/hw_breakpoint: Clean up and consolidate modify_user_hw_breakpoint_check()")
Reported-by: <co+ee82944c9f40b611@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Cc: stable@vger.kernel.org
---
 kernel/events/hw_breakpoint.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/kernel/events/hw_breakpoint.c b/kernel/events/hw_breakpoint.c
index 7a606213f33d..5c73bc155aae 100644
--- a/kernel/events/hw_breakpoint.c
+++ b/kernel/events/hw_breakpoint.c
@@ -645,15 +645,6 @@ static int __modify_bp_slot(struct perf_event *bp, u64 old_type, u64 new_type)
 	return err;
 }
 
-static int modify_bp_slot(struct perf_event *bp, u64 old_type, u64 new_type)
-{
-	struct mutex *mtx = bp_constraints_lock(bp);
-	int ret = __modify_bp_slot(bp, old_type, new_type);
-
-	bp_constraints_unlock(mtx);
-	return ret;
-}
-
 /*
  * Allow the kernel debugger to reserve breakpoint slots without
  * taking a lock using the dbg_* variant of for the reserve and
@@ -779,9 +770,15 @@ modify_user_hw_breakpoint_check(struct perf_event *bp, struct perf_event_attr *a
 	}
 
 	if (bp->attr.bp_type != attr->bp_type) {
-		err = modify_bp_slot(bp, bp->attr.bp_type, attr->bp_type);
-		if (err)
-			return err;
+		struct mutex *mtx = bp_constraints_lock(bp);
+
+		err = __modify_bp_slot(bp, bp->attr.bp_type, attr->bp_type);
+		if (!err) {
+			hw_breakpoint_copy_attr(&bp->attr, attr);
+			bp->hw.info = hw;
+		}
+		bp_constraints_unlock(mtx);
+		return err;
 	}
 
 	hw_breakpoint_copy_attr(&bp->attr, attr);
-- 
2.56.1

