Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672116;
	b=XqdQKKeHUvgQIlCbAXcauoX7eKg1vQLZvihI7a0qNf2Ve/WgNf4OfEVmUcG4hoD9OjXZ
	 muGEOwANUH4tpU6NjeTZp+3WH0hRtxO2Vwk4dwrfYzq+EFnGOtQmoGS8VPgMVEZeyuVDU
	 SaClJVQWMVUCsnzibTANpPKn7xT9DfjwCot0NZLX6Ml5S0l2hb+gDSBmTRWqbPBUBbEwf
	 ZLuTAJrjD/E+Y1mXTxf+03M1uqdhrfei3+gilmHTTmq0jy+OpZ6IwspMsDR04BJHXkrej
	 Z87BeKVI/xO8cydSKqFuwZaC5vrg7hu2rjsUlAl9+ksR7v8CXcde4aDQU6gczophgNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672116;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:Mime-Version:X-Mailer:
	 Content-Transfer-Encoding:X-Lms-Return-Path:To:Cc:X-Original-From:
	 Content-Type:From:Message-Id;
	bh=hMmwWW5xEMNU5+8kDGBQmnx1KF7JOk93TTFmYhjO5s0=;
	b=DAoeU/t1k9i1TlONNbPwpIUUkGQI2vzBq1E9OrEYPG0VugBYPw1miRSRiWwwEny38LQ5
	 4VH9bOHn7KQxxAgqXQbQhvaOmS2gai2qPSxSj/gVE0F0jwyL8SSDbvN+DpPNeudFj8kSW
	 ilk6sTdp32HvG4Fx9Ip/Vh4gf5CWdozKAtHzuY32DWSAymS86+rXESyorSiaJUaAZFlTL
	 RIJ0Fqwz/vRVs02ZKf5jTStdTWIbJ/8q9KJ9I9elVGBJU+CtLXWfbGZPLjCNKAj3F5Yip
	 xFH1ReV4T2YMvfk0Eo43ivuqHahn2AEdprqC2aQPUtkTNI4WV88PP7Roho11m0gJP7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WKZu6yH7;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12ADF606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12ADF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WKZu6yH7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797672109; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=hMmwWW5xEMNU5+8kDGBQmnx1KF7JOk93TTFmYhjO5s0=;
 b=WKZu6yH7YSFPE8he2Z0D6fU0KS5Y8aJcuUYv30N1JZ+miqLoIjqXyZXqvb69szqLGK8tew
 TP7JHIRmDf2M3Ybf7ZpWs2fydKP3Rd5lp6Xdo2ZD4UxJZ59UVStlS3xNtAoIH8ce/zMGn8
 q8ieD1U66hm74Yt1Qz/H2O6uZNR3hKQ5uruSRub2OWVAV+w7jiNioODiSri2dnq9/5bXaQ
 lWXZ8M7lBptdz4OTQ72X5UDpIXko/7GiVynzosMid+daKyiJ43Mep+UEo2Et2btqDjR+eM
 QBTGL6I3aWs5ggCQrUryKNBA/Ifa6EQ6Oy+uSCNV/su5B5gucEI+B1c9nyb6+A==
Date: Sat, 19 Dec 2026 17:20:49 +0800
Subject: [PATCH] x86/mtrr: Fix a per-file count array leak in /proc/mtrr
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b264cab+1487d4+vger.kernel.org+wangyijia.yeah@bytedance.com>
To: "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>
Cc: "H . Peter Anvin" <hpa@zytor.com>, <linux-kernel@vger.kernel.org>, 
	"Yijia Wang" <wangyijia.yeah@bytedance.com>
X-Original-From: Yijia Wang <wangyijia.yeah@bytedance.com>
Content-Type: text/plain; charset=UTF-8
From: "Yijia Wang" <wangyijia.yeah@bytedance.com>
Message-Id: <20261219092049.43195-1-wangyijia.yeah@bytedance.com>

Concurrent MTRRIOC_ADD_PAGE_ENTRY ioctls on the same open /proc/mtrr
file can both see a NULL seq_file->private and allocate a count
array.  The second store overwrites the first pointer, so
mtrr_close() can only free one array.

    Thread A                      Thread B
    fcount = FILE_FCOUNT(file)    fcount = FILE_FCOUNT(file) /* NULL */
    fcount = kcalloc() -> P1      fcount = kcalloc() -> P2
    FILE_FCOUNT(file) = P1        FILE_FCOUNT(file) = P2 /* P1 lost */

P1 is leaked (32 bytes in the reported case).  P2 remains valid
until the last reference to the file is dropped, so this race does
not cause a use-after-free.

Hold seq_file->lock across ADD and DEL operations that use the array
to serialize its initialization and the per-file count updates.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Yijia Wang <wangyijia.yeah@bytedance.com>
---
 arch/x86/kernel/cpu/mtrr/if.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/mtrr/if.c b/arch/x86/kernel/cpu/mtrr/if.c
index 4049235b1bfe..ad8f3d45eade 100644
--- a/arch/x86/kernel/cpu/mtrr/if.c
+++ b/arch/x86/kernel/cpu/mtrr/if.c
@@ -38,9 +38,12 @@ static int
 mtrr_file_add(unsigned long base, unsigned long size,
 	      unsigned int type, bool increment, struct file *file, int page)
 {
-	unsigned int *fcount = FILE_FCOUNT(file);
+	struct seq_file *seq = file->private_data;
+	unsigned int *fcount;
 	int reg, max;
 
+	guard(mutex)(&seq->lock);
+	fcount = FILE_FCOUNT(file);
 	max = num_var_ranges;
 	if (fcount == NULL) {
 		fcount = kcalloc(max, sizeof(*fcount), GFP_KERNEL);
@@ -64,9 +67,12 @@ static int
 mtrr_file_del(unsigned long base, unsigned long size,
 	      struct file *file, int page)
 {
-	unsigned int *fcount = FILE_FCOUNT(file);
+	struct seq_file *seq = file->private_data;
+	unsigned int *fcount;
 	int reg;
 
+	guard(mutex)(&seq->lock);
+	fcount = FILE_FCOUNT(file);
 	if (!page) {
 		if ((base & (PAGE_SIZE - 1)) || (size & (PAGE_SIZE - 1)))
 			return -EINVAL;
-- 
2.43.0
