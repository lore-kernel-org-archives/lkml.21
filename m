Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852999;
	b=gJqhyGCcpBFwLRWar/YSL6LvBkm/L6grG212RRrrdhKw+0wHrVqm9vs4rzoymuv7qadt
	 5jam0hI5s5PNLPWn/2Ff/xGgmGB0JcVuIGm0vsrdv94eP6TWjMX7njVcMImAzB7Xh007D
	 2IFj99h1XZu5joRDDGcKryUmtDJ2RIasm++ajUmrEgSR7pw6goeDKqUUFc01QnmsAvhGM
	 CI7OWow5kcIC849e7+ne7OXSI4UAUwTc33iVt5Wom63PfhmOdmhDDDENfccRCKmdn0rjg
	 1FVyJlcfn0sQ7JfY/qP0fQZia9ggNWjjMkNj0H9MKDoy5yAESXNik6BF0YAIJQy7rMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852999;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:
	 X-Lms-Return-Path:Content-Type:Cc:Subject:Date:Mime-Version:
	 X-Original-From:From:Message-Id:References:To:X-Mailer:In-Reply-To;
	bh=NljVgdzvMJlHIvJb9KoJQHXbS4HZWQTtPQCabDmGDUU=;
	b=cl5+4e9955Rcgp4VcADPN4kyw1lsiAC9q5DMM9XcHg0pp5sIf6ke/rINppzPMo9i4+cI
	 wdYlf2MiGBgYPooE7xL0eUH4W7VejP3bfx3ALT2/N1jWWUNGyV8k62JnMGuxwlAag2iV8
	 3ZR7WFh4asR9H3gjFJVxLExfh0vzCjJLaH0Bm5fharQitlLyr7wiZvpJG2MvHMq/XkLgK
	 +9JCE9VciPq97Q2gDm9u0DvtKiqwhrxaV1+VMxkn8hUeMTbS13dfBFs40l1W3xtIPcm/e
	 I6P+Ein87RZBfG3xRmq1It3B5DJFi7TyGjXQ+qMUK3/1zz9pVCsCY7yjpgACZN3iMYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=p2CbPc2P;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B522606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B522606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=p2CbPc2P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797852994; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=NljVgdzvMJlHIvJb9KoJQHXbS4HZWQTtPQCabDmGDUU=;
 b=p2CbPc2PtYAymTa9ci04rOJwtuDOb5z5LJ8GyPr0eYAAFfQvEWR6i4Ygmc2DnTcK5LcQQG
 xpYWrbmgM0dxb/w0xfak9PDq25tzkOi8ARDpgSTlornEOgN0mq+GObMAjahN+AGiOHvKZX
 Q+F/pCjtvy2okCUJj2wtH2TClXbOTWAoWVV09MX9S4zit5tZiE9cXhbidFCgU7l200gsKE
 bJkX9iM/gGscDizqvyAAqYM3AuqMv9f4NLeLMp3jX8CUcaXHZwZC5vYuJqb/kKx2TbdxfV
 vtFPTuzi+TltXn/xl+JVrSkKiThpQxG+rnOwQraH+4Oou90X+4VW3L/YnOtRVA==
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b290f40+3af421+vger.kernel.org+zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, 
	"Paul E . McKenney" <paulmck@kernel.org>, 
	"Steven Rostedt" <rostedt@goodmis.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH v3 1/2] hung_task: respect warning budget before calling sys_info()
Date: Mon, 21 Dec 2026 19:36:23 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Message-Id: <20261221113624.55893-2-zhujia.zj@bytedance.com>
References: <20261221113624.55893-1-zhujia.zj@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261221113624.55893-1-zhujia.zj@bytedance.com>

sys_info() is called outside the "need_warning || hung_task_call_panic"
check, so hung_task_sys_info (or kernel_sys_info via sys_info(0)) is
still dumped on every scan after the warning budget is exhausted.

Move sys_info() into the check so it honors the warning budget.

Fixes: 8b2b9b4f6f4f ("hung_task: add hung_task_sys_info sysctl to dump sys info on task-hung")
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Feng Tang <feng.tang@linux.alibaba.com>
Acked-by: Leon Hwang <leon.hwang@linux.dev>
---
 kernel/hung_task.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/hung_task.c b/kernel/hung_task.c
index b8554aedc589b..701abcd0e6e90 100644
--- a/kernel/hung_task.c
+++ b/kernel/hung_task.c
@@ -372,9 +372,10 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
 
 		if (sysctl_hung_task_all_cpu_backtrace)
 			si_mask |= SYS_INFO_ALL_BT;
-	}
 
-	sys_info(si_mask);
+		/* Respect the warning budget unless panicking. */
+		sys_info(si_mask);
+	}
 
 	if (hung_task_call_panic)
 		panic("hung_task: blocked tasks");
-- 
2.39.5 (Apple Git-154)
