Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852997;
	b=MwAYFzLBKbpScnX1kb3CaT90NoGrR4Xfb+JBxDNKer1u/zwpSBwMeZ34haCLQ4MIiku1
	 sIUffO1KTrEoqjXDRxhfL6gne1S6apO2c003TrKvSVTp4hBosE+S+eJpX5z6M1EVuy6u8
	 shofDIEx0Gn+QY0rsG28NgMo2vXLh7pvYuIFTn3Qx34QrYw8XUqYQRBZokzCHj5QSmJ7B
	 mDgaWCKslFc/PbON0cQa7o7VvjkHMqurvG4qPNzMSEFCyLbiEPdxMFGxsuDDtzBZPgH2F
	 qYGhTSjIX9nh6G6kLr4HILmbPElMglnU0aTSMSHrDnhFh8P10FRVGWqqTmmcpma1kvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852997;
	h=DMARC-Filter:DKIM-Signature:From:Subject:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Content-Type:Message-Id:X-Original-From:
	 X-Mailer:Mime-Version:To:Cc:Date;
	bh=SxQqdJ6N78ERnf6IxjpfZI0K0X8lSYdDmTCAOlTrzZ4=;
	b=d7bcvOuXSBJtc8yzJBu4JrbjvIeI7DZNOT+l6mpxqk3DXoo2Rr/K6fvFP+c5G19QK0Z7
	 Hx4CCnfsf1t67yOjvJ9xqd8dQm8f6+vVfwpH/PsoRsFRyNUDIbbg4kDkKTUK4MRppUm/T
	 yp8lxZ3w8xt7ljWcF2gQEHj3qNy9J619EyvVZXSp+EQkCoBI82wvjmvSudW7P05HOXKQ7
	 +958K9U3uqNPrpqoShM1o2VquVvEQFifvdWTO7pmyOAWdCCFtkOqyD4x3D99hOjdrNHFW
	 37B0uILSjpS6kyodpsX9ubxYJQ0j2y/O0qv2ZEvNhMt3XRLgnmlXOuTOBUWd4xpsLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=GWXLJPSk;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB0D606A683
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB0D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=GWXLJPSk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797852991; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=SxQqdJ6N78ERnf6IxjpfZI0K0X8lSYdDmTCAOlTrzZ4=;
 b=GWXLJPSkxGQvBSoZXwMG7fTbpXRkItF3TpUZCMXk3uM02WLsFmhpPNwx+FU600i6HJyPWW
 JYBfy1Uk2daxNm6+HO3o8acklxz9VKMNstHnao1qos+FtJnY/jQMr6E7vc2c22+FcPzpfA
 Xhl8pkn7RfkAqy3YVNiNl9UQu6CyeFVnhVXSLnesqaQD6JqV+oI2EeX9wnlQ6BG9hyrS+6
 t2FhCDa29QtzST1Np8tzsSsMkMoIgkttX0NvmgRYyeS1eI7ju52ssnwAr83VwZ1ZyXmpS0
 ip5wGrWIE0v+4eDAWkb0rfXUBHraexUMRuKGoyQ2eTvlSQk2MNXF4gV+0w40rw==
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH v3 0/2] hung_task: fix sys_info() warning budget and default mask handling
X-Lms-Return-Path: <lba+26b290f3d+254a7f+vger.kernel.org+zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261221113624.55893-1-zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>
Cc: "Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, 
	"Paul E . McKenney" <paulmck@kernel.org>, 
	"Steven Rostedt" <rostedt@goodmis.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
Date: Mon, 21 Dec 2026 19:36:22 +0800

This series fixes two issues in hung_task's sys_info() handling:

1. sys_info() keeps dumping on every scan after hung_task_warnings is
   exhausted.
2. kernel_sys_info is ignored when hung_task_sys_info is unset.

Changes since v2:
- Replace sys_info_with_extra() with sys_info_adjust(user_si_mask, extra,
  exclude) and document its semantics (Lance, Feng)
- Collect Reviewed-by/Acked-by tags on patch 1

Changes since v1:
- Keep default mask fallback inside sys_info (Lance)
- Add Paul E. McKenney and Steven Rostedt to Cc (Lance)

Jia Zhu (2):
  hung_task: respect warning budget before calling sys_info()
  hung_task: honor the default kernel_sys_info mask

 include/linux/sys_info.h |  2 ++
 kernel/hung_task.c       | 10 +++++-----
 lib/sys_info.c           | 20 +++++++++++++++++++-
 3 files changed, 26 insertions(+), 6 deletions(-)

-- 
2.39.5 (Apple Git-154)
