Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980436;
	b=JZEj/C7j+1lW+eEUrQt5yF5zGz4jqjmNNb4pPXY80JqdtKGb9d8k6REfkIGNg/JZVZwI
	 38auRWKyiC7EbMNHp/gByS1OVA4Z2pdeg+iTjULsBgwhshg5VDW2xaRRxd/E2XE6cvMvG
	 1RypPvb45p9mP7EIG8juhql7WLxJP0Ty7+DW6Xu8QttwSAuquzBzaDaTMr65j+y9mjot8
	 D+a9ThrbkFYIcbk80F7DbGd0kQVsqIioem0RsXfw5b7RKZsuoQUmlfFVncrnvd7clziJl
	 1PDpud/RsjgdW35JdTYRRSv1WEWDv2Gon7w9Sh7euOBeh6AXLavtAUq8ycLkCDmtO9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980436;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:Content-Type:Cc:
	 Subject:References:X-Original-From:To:X-Mailer:
	 Content-Transfer-Encoding:Message-Id:In-Reply-To:From:Date:
	 Mime-Version;
	bh=2mQ3Xi7A4MBznQhwpsapabhRow/kptd13pu8VnwOaWQ=;
	b=RUCSQkHjlemCWjLEdU5UycI+nbprdGz//+7b1cDWT9cP9zy6/wvheupKcFdL6tNLJQDK
	 eshKsfYL0TSMXGb6pPEeJqPwrqRbk2GLdHEGT3mdA0VVrwfH7XdSpN2HOC8Sywd5yv2Jq
	 xDYeNTlXtxsTGoG42DbesdkzR/yY4gj54YN6EIF3MGZLlJ/d+ZPR4XEsMdcTPaaMSla+9
	 WDNfe/xHjSKS6tays11ucvP6+Sbzt1EgSYRc6Umf4jggDoZ2IHI+tDfoZ4gGFpjO04uTQ
	 7s/HhEUMh5mCgyneGDUjEGuhIznsCxTwIVfUvM/COmgqoyTRHRSu6ps39cTX2KgAgiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=g2jcwP+S;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF18606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF18606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=g2jcwP+S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796980431; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=2mQ3Xi7A4MBznQhwpsapabhRow/kptd13pu8VnwOaWQ=;
 b=g2jcwP+So3L1nfObBx+7wcz1Z0r6cFS0wwLm7ez7eU5dfPmWyQ+8K6+QaCujsbKIiAsl6b
 aBJrKdYE0HR25MzLFRJkbW5G9+DveMTz58d9ZFUnr37vnu8BS5hJChrWxy1IasV1e2ZkwA
 c8J0y4+CA9/oCMZbX9mqfP/f92S3Wj5KtWOrFQtVk8G2bWvakiMP9ETqOxoVXJmLSXYCrT
 MrGEGBX+CpbXGfWU1EMydKU4iOm/bD+j99oHDS3qMAjQIBLRVFv9zuP5a2IxbhVvYhqxSM
 qsIKR4hGf//r4rp8bVTqY8pwD2DWatb+NPwvRsgKpxZRPMw/W6NPamI/45GcJw==
X-Lms-Return-Path: <lba+26b1bbecd+807778+vger.kernel.org+zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH 1/2] hung_task: respect warning budget before calling sys_info()
References: <20261211091341.34346-1-zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: 7bit
Message-Id: <20261211091341.34346-2-zhujia.zj@bytedance.com>
In-Reply-To: <20261211091341.34346-1-zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Fri, 11 Dec 2026 17:13:40 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

sys_info() is called outside the "need_warning || hung_task_call_panic"
check, so hung_task_sys_info (or kernel_sys_info via sys_info(0)) is
still dumped on every scan after the warning budget is exhausted.

Move sys_info() into the check so it honors the warning budget.

Fixes: 8b2b9b4f6f4f ("hung_task: add hung_task_sys_info sysctl to dump sys info on task-hung")
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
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
