Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185800;
	b=p3t70LEzHIkxP8iDRkkNbSvxxeZ41vUooTfBm0qRMdHJ5Y44WBVHzAAWnUbylE40+ouX
	 oeeBYSBBOTOe1pd5Ind4r1wkARhRJ48c3rG9oiZCuWP8ufNkHGSkBPOsEwunBhPTNIZ0U
	 CZDr67bnQTegEtdrQlMq0yECum75xku6hcb8LtqKD4cwdkdYD8upLZgiWifrrpGxXOUVJ
	 mgsunYXMy5ttWmjrByo2KCvc5mNIPJVb9KpwM8mipZcJza+Ig92p2V9TWfcm64LQY3p88
	 jxmfSblV3s1uErYL/ZGvyn+LzM90nivE3OaSCOlBWrgmaDFuIIB5IpFaW/2MWMBHMlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qr+ndVRWUN650SlZ2lJj02SHj8a1Ur5JjM/0Jj+G/do=;
	b=RUKoDlax05mMJFoWGb3tRvYwRy9s0/k5VMa9ypwk4rGEOyQxsVPJ+ni02UpE8TyJuFbb
	 JA0KVU1+AmCI0KgDpc0RwxqA0JHck4aUEw/Wzk4Kkg5UUX+jmCeJSA4QBAwWAhxrU+ty9
	 +Pb3KCtFmoPHYAJWQZlUmqL7rk/NUGQ7/OPuPnlUN+Bh52JxbB98H6S+wKB6cRcJmg05p
	 Rby6qjqVFbmHOxd7dixcVpwr43TqFT+qHIjLhYqdT+/kTfv2i1dxBUh4fG6rl3oPIQmg1
	 Y871p9GRMgbHIuh/iRxaHJOGp7niIzYBTiB6pDNRB06CaiYZcGdk+WSK6Ktpq7Ysi8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVKRoIEs;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4C4606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVKRoIEs
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so424132066b.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185798; x=1797790598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr+ndVRWUN650SlZ2lJj02SHj8a1Ur5JjM/0Jj+G/do=;
        b=nVKRoIEsxtyTLVZZMbIZHVPKpGJe9FOvUG3J1lIBt8Y0JROCUo6M5pJsYrFDer/Dvm
         kU4jJ4k9eToD4QfLAjVFgxedH8prqKH60XFa+mkOYV0mFHF/Gp4pMborHBD6C5eBHFH4
         J+VlbXNo1SwDMLvqN6Lf79UFWY6W3Hjdq82h9UFHKsnLTjTaKn9h0LX3ByzWguPvMo2t
         gUtThSW/OsgIUIkrKS9hCZz6fF4L4MzMobL79WV8tbtPVmRTcASEmQQgi6C5tK3kARKO
         DjQn6arIPzzgzyVcqiZwNEjyTHB9Ajos9UzuNYaPb7UJA2N1YcIV5GfSjTwFEDo7+j27
         bIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185798; x=1797790598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qr+ndVRWUN650SlZ2lJj02SHj8a1Ur5JjM/0Jj+G/do=;
        b=mFegWoWc+jREe7chfC0SinSdbcMXrbXIVvDOwicLg/snMgbLI8dbTDWY8WAWPWM6DK
         dD19hlGInIIzWx+StZDxOZYMppc0FrG5y2PPRfWObebl04spe+VVeggFaohkJncDdNnw
         qycc7N051SVDzJ3RJQf2JrlewhKM0fQhQEICiB+ey+5OS40ilV/XWbPPC+9iY3/6ro6a
         LgcZdH4YEGM51+GDVq4ogyGonbKnRwAYzDPKKA0/UzlBX3H3weBvHq6UhVpDIi27r3O7
         NdhuRc5IXfJkexE1EmfM8jszvOEFY8U6I42mFttJ5N83dn3sMjcpYIAwyQdtFMSaE6Q9
         TH+w==
X-Forwarded-Encrypted: i=1; AL+hErE/sqltKboW+WkXy2wVxeNEhBMeDHhNat/T9uVCTEEFHZhD0pzVQiW/yQlgM+etlECCf26H9yMTb/A38K8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+8VPgcA8oo7mu8Qv92n2h5m50B108O45XAAklJnOD2OEkmwOA
	/joVmrdCR2kGWBnC5YOfwK8g8P9YyHSmX7r/+SHB/XZkV4LtZoh3hQC/
X-Gm-Gg: AZFdTZdjLcK0yw7RSAIU16UC3YdHRUcpPrVgUrmIPnwueweh/+2vsM5fJllAmATWYYl
	wWeqeILCouzck2cyPzq1qd/D2XgFR5uSc55k1uJEZkmwo7lU3/RJiVd+jR3WvpnuW/lzS+ylFDe
	jXvjMtvT8zLucv5PjY2ZevR196xiR5fsZh9vfS9MNuN88obYyOqFutc5T1PNAD3caf5yrCQD+sV
	uSXdzprPN7g+yfVTnTQgicG6pt9H8mQv5Xpexczio4aXyubujnyYL9GCYpIA39qljPgTUoyyhWY
	ipei/II5huiuAEXrbnezUPu+Bx02BOmt8dHwKbDsem9RMECtfPlDg0tnDti/VtDG5hZqDgINNbw
	mTJjD3vkPqNZAHz/kK0XRfJk+wf0qkbUbfGp9TUR2Y/nZEpQFA7d2GqT9GyiXcKbZonuSjXidWh
	r50yAi8WSugqTtGwPQgjkv/T7PTmGdHcO+Xvg1dS7iF+4FQOOI2GAr2nIoFtPulvOazsoJnFrPT
	obEhbsPXNPw1i+R/M9BUotsGCT8mxUNqD3s3rl9rJVv1DHXXUMtjmyRHdrzOGhgRnsHSlCTBUej
	aA3UcC+BUxLfS2L4Q0gfpd1IntElwqBjI0XTcvp84w==
X-Received: by 2002:a17:907:3d8c:b0:c46:7645:861 with SMTP id a640c23a62f3a-c55ed9572b8mr281463466b.7.1797185798485;
        Sun, 13 Dec 2026 10:16:38 -0800 (PST)
Received: from localhost.localdomain ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f6csm87358866b.26.2026.12.13.10.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:16:37 -0800 (PST)
From: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
To: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baoquan He <baoquan.he@linux.dev>,
	LKML <linux-kernel@vger.kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	David Hildenbrand <david@kernel.org>
Subject: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Date: Sun, 13 Dec 2026 19:16:35 +0100
Message-ID: <20261213181635.2596444-1-urezki@gmail.com>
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

__vmap_pages_range() may fail during installing PTEs. When
__GFP_NOFAIL is specified, the attempt is retried without
clearing the PTEs left in the previous attempt.

The problem is that, next attempt will trigger a kernel splat
if PTEs have been partially installed within the mapping range,
the __vmap_pages_range() fails and the retry loop never makes
progress.

This can be reproduced with a map fault injection:

<snip>
...
WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
CPU: 33 PID: 2091 Comm: vmalloc_test/36
...
<snip>

Fix this by calling vunmap_range() to clear the mapping, flush
the caches and TLB before retrying.

Cc: David Hildenbrand <david@kernel.org>
Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
---
 mm/vmalloc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index aeb1cd4a5385..ff04b4581dc4 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
 	do {
 		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
 				page_shift, nested_gfp);
-		if (nofail && (ret < 0))
+		if (nofail && (ret < 0)) {
+			/* Remove PTEs before next repeat. */
+			vunmap_range(addr, addr + size);
 			schedule_timeout_uninterruptible(1);
+		}
 	} while (nofail && (ret < 0));
 	memalloc_restore_scope(flags);
 
-- 
2.47.3

