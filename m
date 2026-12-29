Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519606;
	b=flFQWdYYbz6szyXL1iRsf2fedlkK0ll1RhdEFsBKbR4SlyrYB3GA3evpr9BoDG2SFs4J
	 sqM62PxtOoCnAxagM0h2uK+gPZ1r1SZoSsnklr2JRdz7a6RkQ442yuVZOGWvUfcJnC28l
	 dsi6SU6Zn6vduJ8tqw3hMDw8iywCJNxCFwdntOIFqnRpBueSreud5cB9UCNQj7nyZlr6h
	 ax4DZ+S7E7JZ1vhTGiOn3o5vS3JyD089RS1UmyXBnQo1N46Jf9IN1jxIFdQLy2jPl0nRT
	 gDMsGe2YhmZUKR2UPeWuDAqNkYjeevruAg6uJF/EfR59jdqnHlVN5sgtjVfv+8CM50Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519606;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wgTec4CYIcWfuhnr2e/f8Bsm+5IWznjbKpxKY6goxXc=;
	b=FUcnofy1HO+WsRZ7zbFHpW8+0QD69kKoS6xhDv8aw7Avm2H8/KqFEDYhlyMEbTFGZ1/x
	 npJ5ETy1trSU2suLSj+2b69sMwcncTjqVuT8pTC9vKFL7Mtck57UexP7Yhjae8W85ZNux
	 dTOcElxdORvCKnd28orijzcrtfCKKJawr7zrq3uEmAPX9V6IqkdTtmAuGxKQuQBH9bZ1Y
	 fPh83R+f5HZx1JnfEYomNL6Mp0Cb7aU5bKehmTQiOfGnWALwf+tv/DEXacXA+PhLm75hB
	 +Wq4ZMLMeWgFDa1jfu1LMpVGR57mDJivRHY6ejC59PNA9t6XU714JbgguLJ3UC6EUAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="ILn/Adhh";
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202BB606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202BB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ILn/Adhh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798519601; bh=wgTec4CYIcWfuhnr2e/f8Bsm+5IWznjbKpxKY6goxXc=;
	h=From:To:Cc:Subject:Date;
	b=ILn/Adhh2IWEHJQaE7V0wHAWL4cfIgsoOl4skxs0KF+YmqW52c3STA0SCpW3XxMC8
	 YTmGcE/gzMm5yVNos9cyetDRBtpe+G5Dq/N6db6qZaQ2aqU4C+WGibFQqY8DoYn7Ac
	 to9Ag+YrKo84Wk9PpFROdHdqqrPh9e/CpfnITzs4=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BA605094; Tue, 29 Dec 2026 12:46:38 +0800
X-QQ-mid: xmsmtpt1798519598trw6srrid
Message-ID: <tencent_9CBA4F1536425BF01C68AC2D07A760EE9908@qq.com>
X-QQ-XMAILINFO: MyuUxGYaDVWVzAQmLIjprBwuAEXR2OuUrVaO4rwqxItNbMaTka4+IQAR7RO43P
	 0FX/nmD1b5F9+KI6dR1emFj+z7UUCHDezD6Epof2I5FLI/aXIWDIA5ITDmcs4hgobBEWrgMaP+sR
	 tdSEIqpK4iFVdRB8mb68R212aK8Ad6XmCL4yqAhK6CMJ8V9xySDEcfHzO7ys9ot+WuV2k2XmYceb
	 58otil+zMgiEhull4pI3CIr/Bz1TKUlrS3HyqSnOJig4bEIlIVZLXb/GhSbnYiCzqAweDQitGTHQ
	 hac9Wi89rdXp+LYAmPXQaK3sCn7uuj43Sd92vFWRL4nicEqmDLj3CDPLG1N2vXEYm4oWeldOP203
	 csTG83x78TB1F/5bnIoaKS9atMIXIob1vJsfJCwWnxJacM7n62g4XxIWSmhf6BAZWY9Li/ziRmTh
	 Z6CYhFF679w/sZInYEU4YwVEoOFETC1y+MWhfDtWwobSxQ16llj7QpTUWzflSPugdwsrRrrWAaA3
	 mQXGK6nTQXSZ5Y8VsALzMclB4epAeZo+lFJJuGLDJK621d0dIjCfckjjdDbuBN2PrbBTTH/sNOuG
	 A3sDi15IL6jEiUlhU25rDvqf7xRKlTLCDSaD8SzOKUTum1SQPktv4iqmLLwEAglFQQqikTtoKifp
	 DwPMQiZDqwFry/SWTXM87/9aN8ywqqIQ0YwrNMkSAxYfIbhQHlHQ1Gp2yyb+O4f1tzvIDJg04i5k
	 JS3AY6teZKQRrSESEaSxuePbBr+kYSvgh75AF7h9vapRknQX6XflDMlpS99cbZMiYITHQ6gEEe1R
	 7kaK+srZse7Jy1NIHkD47POQTBUIByACBQWLCnWfJaTGDYpwBn4VL1b7dPR+gpMIWjQej9iqJjK3
	 YuiclTcbQlDlLrohfyXaAs/RCTfnUu9Qj2OLxjGpDgvPdaaRHIWwdc0dWgnCtZ7fpB4mTivVLuFh
	 ie95hxVtM6Og3SmaAhnzsi7kDmfId04qeSI8IJLgRPStPdpTcvnd1BzvH64kAMPifNrqx55tTHpd
	 aLPFWsS+HaubbuymNNegyV6E1g5Fzn9mK1SkX0pKeuHvmBxjskZH1mceF2jj324IlFFCjZh+3RiW
	 nvkV3d3/LyNe8CyfBEiqf0sOfYbQi5g9Vd3Asq23/tGbOUCpvpvh9R/v0lVQ==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jingyi Sun <1045704958@qq.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH] mm/slub: use div64_ul() in slab_debugfs_show()
Date: Tue, 29 Dec 2026 12:46:29 +0800
X-OQ-MSGID: <20261229044629.23978-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In struct location, count is unsigned long, yet slab_debugfs_show()
passes l->count as the 32-bit u32 divisor argument of div_u64():

	div_u64(l->sum_time, l->count)

On 64-bit large-memory systems with SLUB tracking enabled, if a single
call site accumulates >= 2^32 objects, truncating l->count to u32 prints
an incorrect average object age and triggers a divide-by-zero exception
when l->count is a multiple of 2^32.

Use div64_ul() instead, which performs native 64-bit division on 64-bit
architectures, expands directly to div_u64() on 32-bit architectures
with no extra cost, and returns u64 matching the existing %llu format
specifier.

Discovered by a deterministic static analysis scan for 64-bit divisors
passed to div_u64(), validated by code inspection, and compile-tested on
x86_64, arm64, and 32-bit ARM. Not dynamically triggered with >= 2^32
tracked slab objects.

Fixes: 64dd68497be7 ("mm: slub: move sysfs slab alloc/free interfaces to debugfs")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index b7ed6a8..daa9529 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -10100,7 +10100,7 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
 
 		if (l->sum_time != l->min_time) {
 			seq_printf(seq, " age=%ld/%llu/%ld",
-				l->min_time, div_u64(l->sum_time, l->count),
+				l->min_time, div64_ul(l->sum_time, l->count),
 				l->max_time);
 		} else
 			seq_printf(seq, " age=%ld", l->min_time);
-- 
2.43.0

