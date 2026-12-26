Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263867;
	b=KH5C9F52ccGef31dLvALCkcJHTXb/27yd6Vsd6ew5cN3jDByg190jCDVfQ2dVB07WMNY
	 BAWTaWak/CuKXU5uLVVXvNGVp9OlVtdDAF+RFkGiqNoBjdgWj+bl7ozD3Spgllgzn9Gsu
	 ERx0Fek+2pKPZ7gDMOjlrug0khLm+tycvR5vq/mGAeQWt93ZXa+m8A484Q4FavAU48Muf
	 DWYVFEaG4EK08SW9jfidjFLc1pXJYaScdVTA7cROhkh/rQEYhwSt6M8/cTc5DWECaqePs
	 S1C4wtg9Hyccakp4BGjormAOfaC6lmmDpESvuZVXCwzqlnpHRVCmWa9iSb2w8g8wmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+8P4ep5mnnF74OiUowOJGSWF0DfQOsK9Y2NS1ZtGTQM=;
	b=eMWn/z7rHlytlWCQsnJmTLshYh3b076ER50Xd6fRtK/C+L+YFLaTGFvW9lIkt0nobZ05
	 ckHx251ahCJQ5oJZmUoUKxSexSm1cwn+bMKQJ31CqoWbkg5b0jdfcXvrP32ky/NbP0rvF
	 qvUnwtiueE+TBMLolaZOAn24wX+jrbqirUXmOCAtbS1tiyi6HtO3/LFdRwFba/BlzZ/cZ
	 oA7gPAzA5v1Jidcc8N528Wz5iKKbYAL0OB4+CeOUmzu7iRZ0pYSs8GT09n4sEXx9JAhN0
	 Zb+36lEYRESRR4dbRwZAKFnioQguesfXXCPEMqzIkvUUIPQnpKpK+yiT41HJaoPBZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwQhAiHI;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E3D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwQhAiHI
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so4209506c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263866; x=1798868666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8P4ep5mnnF74OiUowOJGSWF0DfQOsK9Y2NS1ZtGTQM=;
        b=uwQhAiHIovEagWGGWkxXpLe2BRzNp7GFTVUWB6A1o/2Tdg8YS7QhTnegeyfd9T163z
         94kHdK8vJ9P+E8D8+6zV5R3uTrKezulEaGDGIV1ANLzl/EZSBPL3VLmMu/goUG40+0nQ
         /0QjAX1XWc1z9jlwIJYHAreMkixrcQLqW12tMnrEhevyEreh/wgZW8Ifl4OpMWbul6QJ
         L+zXE6TX1JhZ0EAp+PswnHDfl5WWitBeXdq7gyyYReFv3zxMzBiSI6HCf1+BcFYAVks/
         zQYYvOJCjc810lmG1kwhtYP5g/01EHGae+hjdQz3nIJl9ZPEd22eNutZqAF4cSq1ZJbt
         gctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263866; x=1798868666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8P4ep5mnnF74OiUowOJGSWF0DfQOsK9Y2NS1ZtGTQM=;
        b=OI7KqnLoqIiY3WsoBssN/kUqNJEAWb0G6MjcBzOcjBLkC3BJf1cFckKGhsyiFJeb7/
         5mp/suCmcL8rfPu8Kb9BOUlBI966dOMtWqvOyNdo41FUQutuIEOuzp4Lrkww5OfWDe03
         V+ER/EK1JAZ8+v70geRd06Agb9hsAvzp0yfjkp7xnu93z8h94fNWVRsYfqCoCxvuFDoX
         M1aUJXe2wkgbxBzjfis6V0JjJCzLZiTD2P648J5/oR2BQ7gfkSM65M8cdJ1VtLaob+sQ
         +scu9A3zwrzL030Ek3kmS9BWgpUAMKmYSKZulxAtMBkM7edjTgKlJFiufErYtCFTrz+L
         8yWQ==
X-Forwarded-Encrypted: i=1; AL+hErFqYij5HGefTnvvVrugkc9kEIffH7cvj5YsjHOJ8rAnhNEFbk4m/JpD7Ke5is+0/vbSHZjqU1CjQ3Sj6JU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe6swLi6TexCk5+URdMNPXF/CBg/0In6WZnrrY8OifZuGfiMEk
	U6rMZTutgIiXM8FwG7jWOQEna72Ikmp2EgMpQXrpZgEvnmlc+Y0RTuOw
X-Gm-Gg: AZFdTZfDmUGZglhC4DtZ4aCSKIe7AbIrGhrB75SqEsiqTNRZerYYmuONhBEqCQwiTdf
	J83wux3yOYg5nCw/RDSdjszgke8CuTv+Rxg6jsqNgWxbOb4hqarkZ1TLihugwhDlj+LJnJEpdoH
	ylV7n2yOBKvVhM6ChZDz/uv0/4qqi5KRIvA3xGsCCwdtiMZwrwoNjA7Bmj+z0IjLms6GrCOF+mx
	6N4S9FZNIapGoowrXYlijrzzrsZheGVGJmYrfUazoYVNkWWWFA52xsiwBCIREQMEHKswskOb6Zt
	yaI+1EJGA/wxm2ZBD/xqJStdUXYRfEB4FlHm/PNA/S3snqffHsyl5la0/wIQhgGKfzk3vxZKnt0
	jfRVs4FVo63P9VpbF0faCuG2oZk67n0njdiABo4quu5u3FfEgrqZQJMYGW2zIr8NKX2h8OQ2pUr
	won38ouVz9FsGbWsR3zcAqrDMgULbiQsLOcn3rUiz48ynTNgMWHt0h8v/1iB9sQd4Z1XIdk2JnL
	GFvqzlWXMel8wqv9dLTsn+GRs2KNh33vy1Kz+Ky9kcSl6mQhYX1xn/HSZ67II0PpSZSR+iffB1C
	t+i5OGEYRrKDvidI+JsbyQ4fX5ZK6qBB+j5t20i1qhuo5xIn6PstLieoaVGprPbl/a/yyTN8LbC
	ijGFQKbydiqEP
X-Received: by 2002:a05:701b:4651:10b0:1c4:2a17:734a with SMTP id a92af1059eb24-1c9b7bc7f2emr12050790c88.31.1798263865764;
        Fri, 25 Dec 2026 21:44:25 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm61922474c88.15.2026.12.25.21.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:44:25 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: joel.granados@kernel.org,
	kees@kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sysctl: drop unused headers from kernel/sysctl.c
Date: Sat, 26 Dec 2026 05:44:22 +0000
Message-ID: <20261226054422.336682-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The sysctls for uevent_helper, overflowuid and overflowgid now live
in lib/kobject_uevent.c and kernel/sys.c. Drop the corresponding
kobject.h and highuid.h includes. The remaining handlers and tables
also need no declarations from writeback.h, initrd.h or syscalls.h.

On x86-64 defconfig this reduces the number of header dependencies
recorded by Kbuild for kernel/sysctl.o from 722 to 495.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Built kernel/sysctl.o with W=1:
  GCC 14.2: x86_64 and i386 defconfig, x86_64 with CONFIG_SYSCTL=n
  Clang 19: arm64 and riscv defconfig, loongson64_defconfig

For x86_64 defconfig, I counted the distinct .h paths in
kernel/.sysctl.o.cmd. The two objects differ only in the numeric
suffixes of local __UNIQUE_ID_addressable_* symbols.

 kernel/sysctl.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/kernel/sysctl.c b/kernel/sysctl.c
index efec2e304..62b5426cb 100644
--- a/kernel/sysctl.c
+++ b/kernel/sysctl.c
@@ -9,12 +9,7 @@
 #include <linux/ctype.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
-#include <linux/kobject.h>
-#include <linux/highuid.h>
-#include <linux/writeback.h>
-#include <linux/initrd.h>
 #include <linux/limits.h>
-#include <linux/syscalls.h>
 #include <linux/capability.h>
 
 #include "../lib/kstrtox.h"
-- 
2.47.3

