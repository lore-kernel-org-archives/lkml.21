Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980439;
	b=wqbOvHfzElveX6xvrPWaupZN6aO37ofqzf9AKdORtTnguX1ans3HwS7Ql+IgoNeCIKIn
	 Exh0OwZg4uyXi0g0c2SUw7r6zxyLl1ZNS95NA6cgG2HHgA1RbKiR+Zd46C37eSsSWWzyk
	 sGavXdgQDcJvILWLsNDNgDe9LJlalDv8w09uUZg0uU8wMss+3IV36u+Wji8kRXijf9u4b
	 mKNJypjjnfpNTcTtQ3/jTOU4JEppFUy234xLU9pmTuxrCQYlui9HFTIUQcs/ppXYHi1hj
	 OWtiFbpjM4KygL8ukznBZQs9wuqMuIzWrPErh437DO1C0bDxHEFuwI/veNlE54EdhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980439;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Mime-Version:
	 X-Original-From:Cc:Subject:Date:Message-Id:X-Lms-Return-Path:
	 References:In-Reply-To:To:From:X-Mailer:Content-Type;
	bh=eJRf3LTygZQRzrFfQorm2nwn08SofO0/R4KrrYeN9qk=;
	b=0AAPqCSJuY7GVW+A1BxdCXxdmX4hYJn4gnnLNJ2MT3i3nIPYk6/626zuxRSjyMUvXOia
	 l3DoSXob3aR6uHzHCkvxOt6w3bfhCL2+YvE5+VjsMgnBEDp5C7J1iSqhKyFS8JhIShIwz
	 fiyplUb9oZABkulvI84/s7MT+l4eA9e3asH9NZFi8gQLsCL3sDl8otSbhgPVbvTloYjrD
	 oq6RBlETooTu9y0l6RIHcEABk2sjiuxBBQG689i0cAGcXLZtyZnxD9mEl0yXwL5JGa1c3
	 ZP+YM6ZyOxHnxjZAEqIb7CoFCR2GwQQFf6Iu817BCRmAUgzNXXIkep/0FNaUsgd4NPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MYre6PWV;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55715606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55715606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=MYre6PWV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796980437; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=eJRf3LTygZQRzrFfQorm2nwn08SofO0/R4KrrYeN9qk=;
 b=MYre6PWV1j2K+Sqx0povOpxpLvo/oIBPmtVU9adpLqfNTEGHxvVfyvYgcHggLwLLDY9xBV
 YNGJ9BXwyS1OkZqZ2KkUAgH0XiWakSHe+5mWaluz1KHXm2yUvkMbA1Rq4D5rPTKsZbB9Ku
 uwO6XNZO6fDFsMEgivEKFpmoEooV4MZLH7ZFuNQBOg3CXLzkbOBfvQOPQeSCg4HGECcJJd
 VGCscrEGcf5EFXbPma7S2ZUz9cWb6HD1eBa5CB/ekqEVAdDaEoH5hc+dHiWqQeNB4pQdie
 guir5edlnQv94dsX+tWUtQsRdwGZppCqxD0jeg+LCDNaAzmdptfFMN+1mPrB0w==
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
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Cc: "Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH 2/2] hung_task: honor the default kernel_sys_info mask
Date: Fri, 11 Dec 2026 17:13:41 +0800
Message-Id: <20261211091341.34346-3-zhujia.zj@bytedance.com>
X-Lms-Return-Path: <lba+26b1bbed1+3a6033+vger.kernel.org+zhujia.zj@bytedance.com>
References: <20261211091341.34346-1-zhujia.zj@bytedance.com>
In-Reply-To: <20261211091341.34346-1-zhujia.zj@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8

When hung_task_sys_info is unset, check_hung_uninterruptible_tasks()
adds SYS_INFO_LOCKS before calling sys_info(). The nonzero mask bypasses
the sys_info(0) fallback, so kernel_sys_info is ignored on hung task
reports and before panic().

Expose sys_info_get_mask() and resolve the default mask before adding
the legacy bits.

Fixes: 03ef32d665e8 ("sys_info: add a default kernel sys_info mask")
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 include/linux/sys_info.h | 1 +
 kernel/hung_task.c       | 3 ++-
 lib/sys_info.c           | 7 ++++++-
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/include/linux/sys_info.h b/include/linux/sys_info.h
index a5bc3ea3d44b3..1876d92a7efea 100644
--- a/include/linux/sys_info.h
+++ b/include/linux/sys_info.h
@@ -17,6 +17,7 @@
 #define SYS_INFO_ALL_BT			0x00000040
 #define SYS_INFO_BLOCKED_TASKS		0x00000080
 
+unsigned long sys_info_get_mask(unsigned long si_mask);
 void sys_info(unsigned long si_mask);
 unsigned long sys_info_parse_param(char *str);
 
diff --git a/kernel/hung_task.c b/kernel/hung_task.c
index 701abcd0e6e90..74b504bc1e542 100644
--- a/kernel/hung_task.c
+++ b/kernel/hung_task.c
@@ -317,7 +317,6 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
 	struct task_struct *g, *t;
 	unsigned long this_round_count;
 	int need_warning;
-	unsigned long si_mask = hung_task_si_mask;
 
 	/*
 	 * If the system crashed already then all bets are off,
@@ -368,6 +367,8 @@ static void check_hung_uninterruptible_tasks(unsigned long timeout)
 			this_round_count);
 
 	if (need_warning || hung_task_call_panic) {
+		unsigned long si_mask = sys_info_get_mask(READ_ONCE(hung_task_si_mask));
+
 		si_mask |= SYS_INFO_LOCKS;
 
 		if (sysctl_hung_task_all_cpu_backtrace)
diff --git a/lib/sys_info.c b/lib/sys_info.c
index f32a06ec9ed41..9e154dad3c132 100644
--- a/lib/sys_info.c
+++ b/lib/sys_info.c
@@ -160,7 +160,12 @@ static void __sys_info(unsigned long si_mask)
 		show_state_filter(TASK_UNINTERRUPTIBLE);
 }
 
+unsigned long sys_info_get_mask(unsigned long si_mask)
+{
+	return si_mask ? : READ_ONCE(kernel_si_mask);
+}
+
 void sys_info(unsigned long si_mask)
 {
-	__sys_info(si_mask ? : kernel_si_mask);
+	__sys_info(sys_info_get_mask(si_mask));
 }
-- 
2.39.5 (Apple Git-154)
