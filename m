Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985078;
	b=rNNs6Enlq9KJ5wnx6osW3pOoDrgKmxQkrkZF5GEjCY26WNwKM7IdWDnVGQ3OJz80rJaW
	 bFvplnSsBbf8PFjvpWGv7H4Sx95IIYdIkF7DnZ44ov2BzNEql16crpoD6CZdI0qWzu7+E
	 LpgFzDwugYrQmImsO0kXy6BbGzUTJJP3HMgaYQ5jtOLZyrw82FEuhgCcxawv5g4bPRRGy
	 i7OWX5ovmjpjUIKyNbLbjLbLn/B9JoxnXPMSBrrD42yxqfW0WDEKeykx1T3Z0SS9v54l8
	 9Fcolev7poOFHD7b0VHHIRb23XtlHxYM4Ihc+FZQIOxLXAZ6qCrhclg6OvHgMqLkNPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985078;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Date:
	 Mime-Version:X-Mailer:X-Lms-Return-Path:In-Reply-To:From:
	 X-Original-From:Content-Type:Message-Id:Cc:Subject:References:To;
	bh=EA6+o9iixGiX3n9jjlYJqGURlgmHx2MHWvLeHT2W5OI=;
	b=LGDZ3PPFWgc6GCI81L2grIOfvv93HpzDWvGpmjWWB4uYu6A0Hq/bdRujo/xx3V29p8wu
	 JF22b7CJOgNwEVRb/3EbqVnyZ7sAXJian6Mc9CCSVrybW/2f3RIr6oj4ui4OPK2x/mXRb
	 Y8CZg4rS4YRMyjDylQeJm85x/oZAo50hB2uQLYBO9lNNwdGBVUG00JzlzJ81pbweb/i0M
	 uQ9tRaNk3o+DNC5M4Rb/VWEWFXRBWt3JKSqyT01weyAnwyhgc6OaPoiABgavuZ8+kkT6k
	 EeVoUMqR8hfBSzDpO/gTjKTbIzAhxVvKwbVCNTcC8zMH5mwtx4qW4cyMarJBZKyedZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=hlzJ5EYU;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66974606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66974606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=hlzJ5EYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796985071; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=EA6+o9iixGiX3n9jjlYJqGURlgmHx2MHWvLeHT2W5OI=;
 b=hlzJ5EYUBIkR6DZ9PZqNMEjrqW31s9LO/qMOcmbysBzgkvr8tdxzUYvrSYO/nfia+scxL9
 8BDMAV6hPX/Za2SdUCFHSiR+GkJ9C7+Ci64XqleQrS0MDRO4sxK6gGVMuF9C0xUPEZhDEt
 ljnOn+giri6OMolWepYqKgXZ1gbs3cYLURtwVhprcv4gJCzqER/j0KNWk+HY6GwKpi9EDO
 nZdqSt/aL56IvqiAXHyQsIGgtasIC8XAtSQwVF++CaxWAy3R9gC/tpa0BBFEo3f/oGB//Z
 7kB+raih0maVOD3lXdj8v1uhSdux3j+d1WwAha5hzgV0qapzkEJjClVkq0UFUA==
Content-Transfer-Encoding: 7bit
Date: Fri, 11 Dec 2026 18:31:00 +0800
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
X-Lms-Return-Path: <lba+26b1bd0ee+d2a3ad+vger.kernel.org+zhujia.zj@bytedance.com>
In-Reply-To: <20261211103100.8425-1-zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261211103100.8425-3-zhujia.zj@bytedance.com>
Cc: "Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, 
	"Paul E . McKenney" <paulmck@kernel.org>, 
	"Steven Rostedt" <rostedt@goodmis.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH v2 2/2] hung_task: honor the default kernel_sys_info mask
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>

When hung_task_sys_info is unset, check_hung_uninterruptible_tasks()
adds SYS_INFO_LOCKS before calling sys_info(). The nonzero mask bypasses
the sys_info(0) fallback, so kernel_sys_info is ignored on hung task
reports and before panic().

Add sys_info_with_extra() to keep the default fallback inside sys_info
while appending caller-supplied extra bits, and use it in hung_task.

Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
Suggested-by: Lance Yang <lance.yang@linux.dev>
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 include/linux/sys_info.h | 1 +
 kernel/hung_task.c       | 7 +++----
 lib/sys_info.c           | 7 ++++++-
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/include/linux/sys_info.h b/include/linux/sys_info.h
index a5bc3ea3d44b3..a5d0b1e684f49 100644
--- a/include/linux/sys_info.h
+++ b/include/linux/sys_info.h
@@ -17,6 +17,7 @@
 #define SYS_INFO_ALL_BT			0x00000040
 #define SYS_INFO_BLOCKED_TASKS		0x00000080
 
+void sys_info_with_extra(unsigned long si_mask, unsigned long extra);
 void sys_info(unsigned long si_mask);
 unsigned long sys_info_parse_param(char *str);
 
diff --git a/kernel/hung_task.c b/kernel/hung_task.c
index 701abcd0e6e90..a879e24c91cd8 100644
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
+		sys_info_with_extra(READ_ONCE(hung_task_si_mask), extra);
 	}
 
 	if (hung_task_call_panic)
diff --git a/lib/sys_info.c b/lib/sys_info.c
index f32a06ec9ed41..dae987ed45877 100644
--- a/lib/sys_info.c
+++ b/lib/sys_info.c
@@ -160,7 +160,12 @@ static void __sys_info(unsigned long si_mask)
 		show_state_filter(TASK_UNINTERRUPTIBLE);
 }
 
+void sys_info_with_extra(unsigned long si_mask, unsigned long extra)
+{
+	__sys_info((si_mask ? : READ_ONCE(kernel_si_mask)) | extra);
+}
+
 void sys_info(unsigned long si_mask)
 {
-	__sys_info(si_mask ? : kernel_si_mask);
+	sys_info_with_extra(si_mask, 0);
 }
-- 
2.39.5 (Apple Git-154)
