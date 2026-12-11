Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985084;
	b=fK+3ub5ol6gyK/SDD4qq//owdyQUKkLigq4afI4LpLCe2vU2dnsKnbgWcGoucnpoDWbN
	 mtxaqZ13uSPdJXVyadiymzfEYECVbHchQVFn/S4PL46iAf8yoau2Ud+fv8eFpdLc2+fkn
	 nFlpVufFi7mZ0Qkrhi5VqSLSnaQoQiqMtl5CLe7/QLxwyrGU2VwZUALbMq/keOwvomvqs
	 z2jRMkTL3FpK2lD+ju+xeHDguFPpWT/7ymDVntSIghgISkHouI26VHsLxWkCWKOb0PJyE
	 gsXoWhHpbmarIPoy56xtJoc6ToI55EtiPtiabvp0JNUIbAkMCB2HtIJIYztWMdEeDEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985084;
	h=DMARC-Filter:DKIM-Signature:Content-Type:To:
	 Content-Transfer-Encoding:X-Lms-Return-Path:Date:Mime-Version:Cc:From:
	 X-Original-From:X-Mailer:Subject:Message-Id;
	bh=1M0Y5ouDj5MHyIUMB8rwQdSFGdTnnw1jHKzv4yo3ipA=;
	b=2WrEFjzP4ZsH3G58MwavgLfvTBagKHMy7X/CWLCmGpeq95cifo3agtaZQi6mOlDUkaQM
	 QZByV66uTLH2QEL4SOYykKuAyPOF5wL7PaSYW8yFU+a6x4V3y8wCzrB+QyNupQZs58WpU
	 TXwYd2Zb1zdY6PvosHdGnSQ1Z7WornFtVXfwVrXQUuxCLsRif7IGuoMytDgxQX5lmf6U3
	 Xo9OH+Vkyo22Flf1m9CXK+rXAUUk9MpcyIuLCInBRDOxmnzEDftxa9sV5Sbc4tsT6UHbW
	 GDT/ht9ox0NhhriVPUQLhaCPfNNCQBUh2sxUHuKyLKguIsiFlOJxP2YqOS2+w0z44Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TqBnbykB;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CF1606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TqBnbykB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796985081; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=1M0Y5ouDj5MHyIUMB8rwQdSFGdTnnw1jHKzv4yo3ipA=;
 b=TqBnbykBw7sOndjdQVoBvjLCUa33o7LxY/6x4C8W+8+3hOpV5XFRGS/L4BqVMVtrSmrWhB
 t6H0z82vB5ll0Baf98bVsxcp5Cv5WZTHJ41Y7CDVHOytJD492IXS2ddmtelR1+ZINl1FAO
 9hq9CXgkFvTCJ//GYhsJQn5F+aYwosE9oD9oNQTPkTkXLP2INTp/XdYVFQ+R7GA8/JUFPN
 wVPZcQwDZ8cFtJOGaNLTcasQ7YgLXvNS96PlD/R80n6pSluh7IHcPtbQN7ReDzBz8f7tTM
 iNPxyaGhXzgjsbKJ3FXH+LX1zYpgrlEohqbQaUxKtCMRuBxZko3sW+e+xc39Yw==
Content-Type: text/plain; charset=UTF-8
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b1bd0e7+e0a9f6+vger.kernel.org+zhujia.zj@bytedance.com>
Date: Fri, 11 Dec 2026 18:30:58 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: "Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, 
	"Paul E . McKenney" <paulmck@kernel.org>, 
	"Steven Rostedt" <rostedt@goodmis.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Subject: [PATCH v2 0/2] hung_task: fix sys_info() warning budget and default mask handling
Message-Id: <20261211103100.8425-1-zhujia.zj@bytedance.com>

This series fixes two issues in hung_task's sys_info() handling:

1. sys_info() keeps dumping on every scan after hung_task_warnings is
   exhausted.
2. kernel_sys_info is ignored when hung_task_sys_info is unset.

Tested in QEMU with SAMPLE_HUNG_TASK (hung_task_warnings=1,
hung_task_sys_info="", kernel_sys_info="mem"): Mem-Info is dumped on the
first warning and suppressed on subsequent exhausted-budget scans.

Changes since v1:
- Use sys_info_with_extra() instead of exposing sys_info_get_mask() (Lance)
- Add Lance's Reviewed-by on patch 1
- Add Paul E. McKenney and Steven Rostedt to Cc (Lance)

Jia Zhu (2):
  hung_task: respect warning budget before calling sys_info()
  hung_task: honor the default kernel_sys_info mask

 include/linux/sys_info.h |  1 +
 kernel/hung_task.c       | 10 +++++-----
 lib/sys_info.c           |  7 ++++++-
 3 files changed, 12 insertions(+), 6 deletions(-)

-- 
2.39.5 (Apple Git-154)
