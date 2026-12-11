Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985102;
	b=1a175ulLjqLI/YbGHYuyWTngtPIcJcDYvMaD53x+JkfsHTFSGwkbS3oLMJUXGZcOjNLZ
	 AOrhvbbzatZvS5FUMnFml1AqT1uWxJUcCsy6KP6TYTpvF0r6p9uSyD17zxd3lrTB4uJOR
	 vh9sM7W1MLn10IE0xs/Kk2y8IXVC3UCcjXLmq937KsD/ByCDpQbllKGrDf8tseFWXPrhg
	 ftwN5/LjKnxnjJnABsa7yTA2xlKsNu9aQPz0c+AjUKUJyGZXb1vUbEhMTjAPAtM6CJNBP
	 tphgUBvaz8/af6ZnH34CZyqpRRdH+F7rxG1sQuPTdbluSzKLK1CuIm0R9opFhMLW1ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985102;
	h=DMARC-Filter:DKIM-Signature:References:Cc:From:Subject:In-Reply-To:
	 Date:Message-Id:X-Mailer:To:X-Lms-Return-Path:X-Original-From:
	 Content-Transfer-Encoding:Mime-Version:Content-Type;
	bh=vJe3tyuYPKGFJAh/YabOpmxw2mpkanguC+kKdOMcGKI=;
	b=mCiK627uOkjWb21yPOpjnlQ+UDp6DvXoQ3WmIaKUDDacjCpnyNTL7sNIlFib0ragpXes
	 QXMwEX4yOzBz6PEdHm3McWIYhNjow/+gnQKjjvhNXHTZ4eJxOQ3f3SxmSQ7aG1m789933
	 taErjjlWUReGSCiJDzk21oAvQ3R2k9mPDjERycfN8do9O93BfLBDjzNvDt63ensmr8pMQ
	 dYFAnBURnqauooO8unaXdsrM2lUkuzKyXZiLAckaIKqkYsBzU4CRQ3SgJdi/rWOuR9Rg2
	 /Qfk7uu8npA2s6NSFFCA+ngFRKPMd0I6rI/W/Iv23tAvh0QEQEv5FD0Jte10r0ppSqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ZkYb1gJr;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECDF606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECDF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ZkYb1gJr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796985100; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=vJe3tyuYPKGFJAh/YabOpmxw2mpkanguC+kKdOMcGKI=;
 b=ZkYb1gJrzH49LmDGi/u8OTFUz6Y7yQN4i+nFDzvGxU7YrutaczGDBF7XF3nHjhkkStInEp
 m8BJlIrlUE03fd5WNvZfxfaocO76LxeeEzCiHaiG8MqEs9VP4p8JQIMnRPmGJOxUCa1dx1
 OjhAMQ8QYhcJpArn9EmQvBhkj2W1teyEBYlQva/xhvjSWzl0aUHrVB0v2BTGm3EoW/8Ak6
 79Pe8VNym8wl0iM8qX00Px91WDHyHVVShhgM4gcVOsf5Jtk3I2LLeU238Wpm55PyY/F5Hc
 1z1OeGHWsk4gnBGgBCSmtunYHA9g/IWN79Ezxz9esDw/6mWi9uQlIHZhPNfIUw==
References: <20261211103100.8425-1-zhujia.zj@bytedance.com>
Cc: "Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, 
	"Paul E . McKenney" <paulmck@kernel.org>, 
	"Steven Rostedt" <rostedt@goodmis.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH v2 1/2] hung_task: respect warning budget before calling sys_info()
In-Reply-To: <20261211103100.8425-1-zhujia.zj@bytedance.com>
Date: Fri, 11 Dec 2026 18:30:59 +0800
Message-Id: <20261211103100.8425-2-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>
X-Lms-Return-Path: <lba+26b1bd0ea+80d595+vger.kernel.org+zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8

sys_info() is called outside the "need_warning || hung_task_call_panic"
check, so hung_task_sys_info (or kernel_sys_info via sys_info(0)) is
still dumped on every scan after the warning budget is exhausted.

Move sys_info() into the check so it honors the warning budget.

Fixes: 8b2b9b4f6f4f ("hung_task: add hung_task_sys_info sysctl to dump sys info on task-hung")
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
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
