Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798926;
	b=yRlBSDlqiKFY3J01AhLX8vYgCH+Ox9f27bibQcHWe7/FCsldWi6r/auNeIMCQLxkPZJO
	 xG+jOgwDNXeATnjGxGJsxJUFp85thLJCpAqQABC74qqFz/42oi1YTw1FV9cJygC2jJ9uL
	 uzugmQ80iPSw4O2U2uG8RMHzbtGlr5LM0czBfv/pPXr5OK+lrfJ1gPUUHwNbQFaRySOg9
	 hsccvTO1m827o9f4AmRFDaGa60r+AFxAzthQqHvz6+e4WU78ZHQm2b5r8cd0yS9vjt9XZ
	 GCr56cqtXr2l0gSVNAApP46XqPRjEw6izvNctWjvY5BdAjw/qldMQrpJT9fGsjJMYVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798926;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TbQ5t+15G0h1HNvh97qiyD1jjYcY7RMrK6wJtwwtEqU=;
	b=4LANo+68kHCrFdIQSegqMmNRwO6Vfygq68ib2WXXApVob1nQenXTqTQFBFrX83x39w9x
	 y0q1ZXY3q9fK4ZGifcE6X1KM1dBTF38v7HTEdR78Fo2JDNUfye9XSfx/8NQo4+0iU2qFa
	 hK9Q7e54RGj+syXnQs1p9e1vNyYtdilWFCahy4tONRDy1MLAt59laDSG32DMU4I39r/I+
	 fm5MfpK6ZkTX9M8qmw4KEAx4gdq8YWtwM+LayNE5ba2YJ0x152L5c+S5XoV5j/TLugi2B
	 TpBDKtiTyfuUiOlwkNqiFVFTfivAbOyqFbaeKq2alAL6kyq69KBptRdbM9sTpWmjE0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Y4IuxwWA;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16724606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16724606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Y4IuxwWA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798798921; bh=TbQ5t+15G0h1HNvh97qiyD1jjYcY7RMrK6wJtwwtEqU=;
	h=From:To:Cc:Subject:Date;
	b=Y4IuxwWAPqWjbw2nGBmHtbFP1XtdHnqSIFRHT77Rscb1WTGHLW8kpdiGPTHyT9XMV
	 vHs6HGiXothPBtYmCExVVkwoluX7C/pAskLToj8L28HSKvReRpx/D80fpD20JZlUMc
	 DkL8r17rSCRPsU8KLFkBGkTc2i3CEoPug4A0xT1M=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 5750BEA4; Fri, 01 Jan 2027 18:21:53 +0800
X-QQ-mid: xmsmtpt1798798913tpu10493k
Message-ID: <tencent_4F8A01210C781834AA96C8532C7713DDA707@qq.com>
X-QQ-XMAILINFO: NQJsl5QovJ//pTsuYYh0nVgm55ooD3fz5AvWeWsUdwh8tDcBJ1Xx0U82xZlEI1
	 XHkHpCyl0SAstm4AJP7NYttAJSCgG6xyUKjPe3C6OBQNGL/4LEWHpybIjdV4K1d1TudCdWlT8LEa
	 uhuJXnkgHT8kib6+dS4eSBHWJzZt+WPcJ3X0WFucdAxM9BLaEcP+5HPWYlnSYM5qWyoVScB5JM8m
	 GaOHh6PylVLCHEAHIhxMd04sfvp4miqH3DjiggiHXc17vsM5Yiz+hkGunn6C59xriamE7AR4OQXZ
	 pDDgG8Nxcf7wGc2QinfaUbjebKW4DWGdwMZTSCLAydkKlAMHZEkGXDXnDos+KiUy68rn6ckFP+dC
	 M44aCNCzlKnpVvZA01CwafCZGlnAfNFlvp2FDTUr/q8UykvPBQARtitv0ARa9IW1cjsbyiFCRdVK
	 he2+sw8QVHFCXSR3O2B5XtWT5AD9efTuYCMhVHm3yu0yjVAS0swAC+m3b2qGIcRIHAKJLXI/tmlD
	 CS6nHFFNBeht46t0gA4n2MO+wXZZGBrc4UZGbNN2tOJmt8KWmduz/VB14cW8LHWFkrtfstB+pMff
	 PtiTmUjwwSkHfAMWJVUSJPDrimp2CAPELyKlpW6tgE/LANl2AEx1FjPwr9zRjAh6PoiAbI60WG6M
	 iYHlDaqhsVk1o5OIGInoYCJciOlVqt/W7o2eWUOqSnA9h3QpiP8SFlKWOd+wKZD1IlNNrY+ax+Gt
	 D+TFtYI73GkP3vybgvvDEDYCscd8cbODcrvjzqT57fEzqWvT0YSiyvorMT/D9Xb0byr7bsZFe90a
	 jX7X0C1/QceBkhYNM8XbN+2jk1Qqke92bn4SCP+TBvsHIWlIi2TS+kHirzPGv4/59YFebpaq56OU
	 A4X+DPPPHkXVFa6dpJZnjXecm8NReiJFVJQQsFgKP6A2VP9dO67fXPzV++aCMp55H/LVGVwBEMcz
	 5NtwBNDNSLg7TQYrP00eZL+5FhrGvuDIVey4Uo5nKpT6ZLk5NhMWw03b1bLc9FpwxOmqa+9CyPR2
	 Zh0cMIXFYVjdxM7qL8ly1BqtHbGPSBfF3lvo4VXkdtrOtin4FaS9Xcffz8V8xgibhTYVmfNecWQQ
	 yPP8+PTYdIWapsatwgI6V0cRPiOw==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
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
Subject: [PATCH v2] mm/slub: use div64_ul() in slab_debugfs_show()
Date: Fri,  1 Jan 2027 18:21:50 +0800
X-OQ-MSGID: <20270101102150.601-1-1045704958@qq.com>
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

Fixes: f8bd2258e2d5 ("remove div_long_long_rem")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Reviewed-by: Hao Li <hao.li@linux.dev>
---
Changes in v2:
- Update the Fixes: tag to f8bd2258e2d5 ("remove div_long_long_rem") as
  pointed out by Hao Li.
- Collect Reviewed-by: Hao Li <hao.li@linux.dev>.

v1: https://lore.kernel.org/linux-mm/20261229044629.23978-1-1045704958@qq.com/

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

