Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980433;
	b=a1RZ9CX4d5nX8IDsidcJBxGZaoC/NuQLoZ6nNsjWGcbYKL5tA2XrL+5g7bpg4oyfNcY5
	 acnqvIDIvgkTVN24FEOsWkf7pPh2Ny6lKnjhP5zbb2h2EYJG8tYHCk2S0qYW8xcWDB14R
	 VFMmNw6k/NucZy5JXdqVw6oFxUIzTXMGeriaL8Qpi25Z+oOggpysGffqo3GguFaT8OA5s
	 6t6XpTXLNShWqZ3DgpY6TjwWhxObFzP8uDpdEsqOIL0G3Bul1adsK3ZqC2AI6CPGItDkK
	 Z9mBHghFOeiD5Eg2Uabfca3zr8oArSN8YMvpvyuq1NknEOBEpMGlleXLRHZX3slRMdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980433;
	h=DMARC-Filter:DKIM-Signature:From:X-Mailer:Subject:Date:Message-Id:
	 Mime-Version:Content-Transfer-Encoding:To:Cc:X-Lms-Return-Path:
	 X-Original-From:Content-Type;
	bh=LPOq2BrPmglUOm2682yhtZabpKryIkCjnWNmz5cLeW8=;
	b=DjXtmm3ydv3xzvohMP56rHGnEh/m2wfV/3JVHm8AkI5DGNDgQMcS3M2yg4/KT1Ne6Qp6
	 CWZe5IC3bQ00Ar2YE4+2SiLCPQj5Hw9Cfzrc27L/mNl17E6YO4ngr7fMEu6HBio5oydWi
	 cjLt3CgxX3oS3PYLd4VvpKfA09kex6TmtC7zMDZ5Q7gTX7Gi34X49Wg56qB0YrzHuCB+d
	 wLQqBcPuUnE64zQxG9wpfp8HBfBTDhYG8qhVHB9c1LDTCH5WEw3EHCEducjjPKPNmumo7
	 a700dCkUGXOHkAfiiW3zbqRbiLNZzpGWK7GpyMdRKu4AcuKyqYwo1s+Q2RIRQP5Etyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=OZfeygsE;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00A6606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=OZfeygsE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796980428; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=LPOq2BrPmglUOm2682yhtZabpKryIkCjnWNmz5cLeW8=;
 b=OZfeygsESeyl7+NRG7vyOQ3yFNHR+XEO9lj3V3FjL0GMXxJhEBuYyTxTkAKxU2pHnUGDvp
 Ujbafbi+WXeuHL/bmuOIQnAh4YiP2IKvGr/ssJUfK/neLl7x2p3PYu3eGeu+YNhEOM5rcO
 Wr+o7a64nsnUNXrxJLRNkLWAWsvFOQy3xPla/E8RXBl36pvJpfzQ3Pcmz3O2rVwQWi5bFM
 ixIHhLRXSgMDNhwGzuJTwGmFoMIjjHJdbsdK/v1jAAt02WNcD/t3AA60E92TflKKxw/j9B
 TReKFQ9PCmGGPcomPIiofBnYAd0puFsmp0simtsYVrU8OwjnEc6AGbETX+CMXg==
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Subject: [PATCH 0/2] hung_task: fix sys_info() warning budget and default mask handling
Date: Fri, 11 Dec 2026 17:13:39 +0800
Message-Id: <20261211091341.34346-1-zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Lance Yang" <lance.yang@linux.dev>
Cc: "Feng Tang" <feng.tang@linux.alibaba.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>, 
	"Leon Hwang" <leon.hwang@linux.dev>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
X-Lms-Return-Path: <lba+26b1bbec9+020cc3+vger.kernel.org+zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8

This series fixes two issues in hung_task's sys_info() handling:

1. sys_info() keeps dumping on every scan after hung_task_warnings is
   exhausted.
2. kernel_sys_info is ignored when hung_task_sys_info is unset.

Jia Zhu (2):
  hung_task: respect warning budget before calling sys_info()
  hung_task: honor the default kernel_sys_info mask

 include/linux/sys_info.h | 1 +
 kernel/hung_task.c       | 8 +++++---
 lib/sys_info.c           | 7 ++++++-
 3 files changed, 12 insertions(+), 4 deletions(-)

-- 
2.39.5 (Apple Git-154)
