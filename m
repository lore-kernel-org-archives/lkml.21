Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853003;
	b=40Bz5qk8k0ht2eXpP5hL4CQboVggTPTq7DQt6+OJDejb7KEo6iY3TEzlf2hcEjn5wjXP
	 0tX2UsZ5HSfoIEeAMJuctzWsOMW+8LHQK7P0tflg5fCJH44qGExy9AWmDw2MQxEC8IriH
	 tIe5as0ZbGR80wVSqrG2R8/b2xeX5O4HrSijPXdY3JZaagBKxvV/R3dp41MRbvynAwwP5
	 E5NNXpl4ChgvluV9+6IcH3R7/4ygWXnhE/KvA644HIOCaJcmbbhKHqwp1QwtAnby3FOoK
	 7/2NPQZAt6oNfmUDBy4l4v2Z6E2ur9MtYA6oSdHTJG021APl84WWpnd8qIVC4R+IDbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853003;
	h=DMARC-Filter:DKIM-Signature:From:Date:Message-Id:To:Cc:Subject:
	 X-Lms-Return-Path:X-Original-From:In-Reply-To:References:Content-Type:
	 Mime-Version:X-Mailer:Content-Transfer-Encoding;
	bh=3sMGddjcu3PqybThmDdRbWgwX8kDsM4V4XH5JEy/RYw=;
	b=CGgCew8WRGrmRaw3ij5vN6DPtsJsXQelsH8QX4mqXGqpnT0kg9mG7xXKfZ3AHr07CjZG
	 4FCqSDmFoKj11ALDSP+egQGHsXzChlJQ4tkQRfWcv9u7H25Ew04U1uJBy8HUDvju5yjg5
	 79j5MeUa94q9XMUNMnPP4SbcvyV8/6ZKJnxcizk0DztKn1TYvfMhiWP/V84Tfo9ATqfpQ
	 XJggig+QBcrAfsh0N58h55aSavSOoCsiGSIK1K00QjfdUbutxkpoo4mBQtNPKB9RtRbvR
	 MPVatqCjaMKTTsWNVDe+uKausIz5vZ35W1lRFThm1lx+ggMk+fPclzwQcxR1gmK6lBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DLYRW4dd;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE601606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE601606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DLYRW4dd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797852998; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=3sMGddjcu3PqybThmDdRbWgwX8kDsM4V4XH5JEy/RYw=;
 b=DLYRW4ddHHpLvCbpo/iFqRr+Zaxsh9H+k+TbUUKY7KJ7PRfflaxHQJJXBY4UDG31q/i3ti
 OtuAA9DQ0Kt0rj5oAoUEKlBFyyoSshxs5wHxPmgIcQ8kxEXRbFdnOfoPQYg+cDvZDxOFBT
 MOchSW8Y9LvSy15COozcvh3RyuSzxzIxLwUS0BrZk4V362DPimLHPh05sRetrtFlyBzY8F
 dqMmKW88i3WrXRdCF8LKo89sylr19j6AZ6wT8B6AMMGfE7yHvroj7e6fFcBFMHoqCn/nZd
 NW2zfp5OPsWBAowOhiM/cY4qkvC367cFi9eKohiyO/YfGiLxjXzzWoU6xPpt+w==
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Mon, 21 Dec 2026 19:36:24 +0800
Message-Id: <20261221113624.55893-3-zhujia.zj@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>
Cc: "Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, 
	"Paul E . McKenney" <paulmck@kernel.org>, 
	"Steven Rostedt" <rostedt@goodmis.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH v3 2/2] hung_task: honor the default kernel_sys_info mask
X-Lms-Return-Path: <lba+26b290f44+0ddceb+vger.kernel.org+zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
In-Reply-To: <20261221113624.55893-1-zhujia.zj@bytedance.com>
References: <20261221113624.55893-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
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
Content-Transfer-Encoding: 7bit

When hung_task_sys_info is unset, check_hung_uninterruptible_tasks()
adds SYS_INFO_LOCKS before calling sys_info(). The nonzero mask bypasses
the sys_info(0) fallback, so kernel_sys_info is ignored on hung task
reports and before panic().

Add sys_info_adjust() to keep the default fallback inside sys_info while
allowing callers to append extra bits or exclude already-handled bits,
and use it in hung_task.

Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
Suggested-by: Lance Yang <lance.yang@linux.dev>
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 include/linux/sys_info.h |  2 ++
 kernel/hung_task.c       |  7 +++----
 lib/sys_info.c           | 20 +++++++++++++++++++-
 3 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/include/linux/sys_info.h b/include/linux/sys_info.h
index a5bc3ea3d44b3..8428b59ceecea 100644
--- a/include/linux/sys_info.h
+++ b/include/linux/sys_info.h
@@ -17,6 +17,8 @@
 #define SYS_INFO_ALL_BT			0x00000040
 #define SYS_INFO_BLOCKED_TASKS		0x00000080
 
+void sys_info_adjust(unsigned long user_si_mask, unsigned long extra,
+		     unsigned long exclude);
 void sys_info(unsigned long si_mask);
 unsigned long sys_info_parse_param(char *str);
 
diff --git a/kernel/hung_task.c b/kernel/hung_task.c
index 701abcd0e6e90..458dd60d1a45d 100644
--- a/kernel/hung_task.c
+++ b/kernel/hung_task.c
@@ -317,7 +317,6 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
 	struct task_struct *g, *t;
 	unsigned long this_round_count;
 	int need_warning;
-	unsigned long si_mask = hung_task_si_mask;
 
 	/*
 	 * If the system crashed already then all bets are off,
@@ -368,13 +367,13 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
 			this_round_count);
 
 	if (need_warning || hung_task_call_panic) {
-		si_mask |= SYS_INFO_LOCKS;
+		unsigned long extra = SYS_INFO_LOCKS;
 
 		if (sysctl_hung_task_all_cpu_backtrace)
-			si_mask |= SYS_INFO_ALL_BT;
+			extra |= SYS_INFO_ALL_BT;
 
 		/* Respect the warning budget unless panicking. */
-		sys_info(si_mask);
+		sys_info_adjust(READ_ONCE(hung_task_si_mask), extra, 0);
 	}
 
 	if (hung_task_call_panic)
diff --git a/lib/sys_info.c b/lib/sys_info.c
index f32a06ec9ed41..c5838d80d65b8 100644
--- a/lib/sys_info.c
+++ b/lib/sys_info.c
@@ -160,7 +160,25 @@ static void __sys_info(unsigned long si_mask)
 		show_state_filter(TASK_UNINTERRUPTIBLE);
 }
 
+/**
+ * sys_info_adjust - dump system info with caller-adjusted bits
+ * @user_si_mask: subsystem-specific user-configured sys_info bitmask;
+ *                falls back to the global kernel_si_mask when 0
+ * @extra: additional SYS_INFO_* bits appended by the caller
+ * @exclude: SYS_INFO_* bits already handled by the caller to skip
+ *
+ * Resolve @user_si_mask against the global kernel_si_mask fallback first,
+ * then apply @extra and clear @exclude before dumping the resulting mask.
+ */
+void sys_info_adjust(unsigned long user_si_mask, unsigned long extra,
+		     unsigned long exclude)
+{
+	unsigned long si_mask = user_si_mask ? : READ_ONCE(kernel_si_mask);
+
+	__sys_info((si_mask | extra) & ~exclude);
+}
+
 void sys_info(unsigned long si_mask)
 {
-	__sys_info(si_mask ? : kernel_si_mask);
+	sys_info_adjust(si_mask, 0, 0);
 }
-- 
2.39.5 (Apple Git-154)
