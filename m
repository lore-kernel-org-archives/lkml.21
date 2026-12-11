Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983370;
	b=OMSbY65ARpRGXiJFIp0+ZHyLrvtgkorv2KBN0nsuAbAo9S/UYQT3rsZhXkxbL/UIQzRP
	 GTrRKkMFoKwystUIxror4yzNinOLAReZDIEhbYvsUv1tE+gndeUcRZe7xnn0DflWqFphM
	 Ck57YqNhmHoVFG+zxoZsw4I8Ro3dpz/uouCUlsFsK9ETNSE+gBc7VCUYr/tFM1/JXrPXX
	 DZDiFRkYTpjqdWgaoIBKA9hcYaHvWnMhTFMN4F8NGdOtCVVtfUhc6rsKTgNu2vE2deLGV
	 oaT0kx0Juqr/leLOQNm9dYxlxEBTH47tYYKSIfwrzLcDolJ+7M9i21B7BTxapdGIl8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983370;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m1ugjqDOHoc98ScXjatMFK0fgnxcgG4qX9YRjUKF+s0=;
	b=Kd7TMtCByItAg9ZSZPofUpHm8v3ukrXTRqiEX/2nXsxkMfTt4C1bFtwPkf466hID7Jji
	 PdQsvD8pU4T9lqei20neZVikOtKDZMrrP0PkbdmTH50B1BiBjxB/y78uUWuthmgv5Xp4Y
	 rClkp4lGyxzCee4lrghvTds1aleprvPbP50/cITYW+rB88pInYq9Y/2SE0uVnq/7121iN
	 MnVIiIb4DURsDdWfopZbTdy2G4PjLyblXn6EFMRMSVvksV6kjPVW2UJfqJ38p0FatW0t4
	 IFHKpENmMWrrWMYsb49fq/Ui4jscwUhwqS7P46lOtQEoc0Yuli2im9QSXem3zZcSOEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tfh95TjJ;
	arc=none smtp.remote-ip=95.215.58.216
Received: from mta1.migadu.com (out-216.mta1.migadu.com [95.215.58.216])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB8E606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tfh95TjJ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oWlLuecq6V5vmDuO4g7mp1FBsCno7Xo4CFcKcW6fbYY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796983367; v=1; x=1797588167;
 b=tfh95TjJUJCZypuQ2G0hE8XkZJpORbSCh3GLhi0cnQSwb5AiTuWSTu7rmPyYuE7bGqad7lDM
 q3mD0W11zR/3HIA702N9ddGtlDOSHlfCCVaf3GOeUHk4ZQBFVv2IRK1i0iSe7uO6dNaMxg+Fjwy
 dfQz5TwFG4fskN8LHZzJLmbI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3e0cd5d545e30396;
	Fri, 11 Dec 2026 10:02:47 +0000
X-Mizu-Trace-ID: 3e0cd5d545e30396
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: zhujia.zj@bytedance.com
Cc: akpm@linux-foundation.org,
	lance.yang@linux.dev,
	feng.tang@linux.alibaba.com,
	pmladek@suse.com,
	mhiramat@kernel.org,
	leon.hwang@linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] hung_task: honor the default kernel_sys_info mask
Date: Fri, 11 Dec 2026 18:02:38 +0800
Message-ID: <20261211100238.87777-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261211091341.34346-3-zhujia.zj@bytedance.com>
References: <20261211091341.34346-3-zhujia.zj@bytedance.com>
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


On Fri, Dec 11, 2026 at 05:13:41PM +0800, Jia Zhu wrote:
>When hung_task_sys_info is unset, check_hung_uninterruptible_tasks()
>adds SYS_INFO_LOCKS before calling sys_info(). The nonzero mask bypasses
>the sys_info(0) fallback, so kernel_sys_info is ignored on hung task
>reports and before panic().
>
>Expose sys_info_get_mask() and resolve the default mask before adding
>the legacy bits.

I'd prefer to keep the default mask handling in sys_info and let callers
pass in the extra bits :D as shown in the diff below. wdyt?

>
>Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
>Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Also, could you add Paul and Steven to Cc? 

    Paul E. McKenney <paulmck@kernel.org>
    Steven Rostedt <rostedt@goodmis.org>

They were on the original patch.

>---

---8<---
diff --git a/include/linux/sys_info.h b/include/linux/sys_info.h
index a5bc3ea3d44b..a5d0b1e684f4 100644
--- a/include/linux/sys_info.h
+++ b/include/linux/sys_info.h
@@ -17,6 +17,7 @@
 #define SYS_INFO_ALL_BT			0x00000040
 #define SYS_INFO_BLOCKED_TASKS		0x00000080

+void sys_info_with_extra(unsigned long si_mask, unsigned long extra);
 void sys_info(unsigned long si_mask);
 unsigned long sys_info_parse_param(char *str);

diff --git a/kernel/hung_task.c b/kernel/hung_task.c
index b8554aedc589..a879e24c91cd 100644
--- a/kernel/hung_task.c
+++ b/kernel/hung_task.c
@@ -317,7 +317,6 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
 	struct task_struct *g, *t;
 	unsigned long this_round_count;
 	int need_warning;
-	unsigned long si_mask = hung_task_si_mask;

 	/*
 	 * If the system crashed already then all bets are off,
@@ -368,13 +367,14 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
 			this_round_count);

 	if (need_warning || hung_task_call_panic) {
-		si_mask |= SYS_INFO_LOCKS;
+		unsigned long extra = SYS_INFO_LOCKS;

 		if (sysctl_hung_task_all_cpu_backtrace)
-			si_mask |= SYS_INFO_ALL_BT;
-	}
+			extra |= SYS_INFO_ALL_BT;

-	sys_info(si_mask);
+		/* Respect the warning budget unless panicking. */
+		sys_info_with_extra(READ_ONCE(hung_task_si_mask), extra);
+	}

 	if (hung_task_call_panic)
 		panic("hung_task: blocked tasks");
diff --git a/lib/sys_info.c b/lib/sys_info.c
index f32a06ec9ed4..dae987ed4587 100644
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

Cheers, Lance
