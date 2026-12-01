Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144001;
	b=guMGd2WRRsqGz4GYw6BDwG94LXKcpmkvoXKrVqMwzj7PhkmXNGXhIuF9UifjabrQmnXq
	 bHzcLjv3ut7uLkGGRVko3kNgVl59OU2XFbuKGyjJxjEbJjbTljIsR4PMxZSvOXo6Qhksh
	 TTF6Ok7j1qFvnmCgiUFGNW5vED59Yf+r6rFseVkxW+0O3QB8Ho5BKXWwWBU7BHnanyQ+p
	 INbwXuTMAbubr7ussV8cedW8EWt8s+mef+ONvktxOxHywkzMe6/LxjEo1OJbeTj5PTMMr
	 Yz7SJLJGb6zUmv5hgj8zXnIJcUQ2rD6IpGT+oCqfM9gyMGrbdg92dxbKidX1CG8P4sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5cyQCGU9YdvRIg4aO4ZwhMJIDkbHURzQrbAJrBznHrY=;
	b=jOHP+ibO4Q/iMrF4DXyLbQgEcW48T00yVJTzJCjFj55e1e+hhRU8ODcBoj/QB13RYDTR
	 eqjNCOSVlA7h5qzR2fz70Bjavxx4RKSjcq+rQBuSRW9093viA//3bVnz2lDMc9loY6tgf
	 fQxefG7Z8fRuhDB4/8ROCbcKswOc+7BnDYLVupIwo9UvZpMkhr5rJRu7Aa+dPcDfYu8ZL
	 1CRGWqFDehDX49laLB68ej5PN1MxsidlZbsj1nlUt8UKYhn0nXL4OsoTrmO6vxuVAJsx2
	 eFfeE70yYQ0mMg79XHr064GIg8CeYz51t4LPBttCj9+gv+4W6TpS7xNx0jxaQdIalTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvoicjs9;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E70606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E70606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvoicjs9
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso7835501a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144000; x=1796748800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cyQCGU9YdvRIg4aO4ZwhMJIDkbHURzQrbAJrBznHrY=;
        b=dvoicjs9CKC8515ty4N3UeXV2/TDM8h7ERJTeoC8Nxj4g3mbWYTsn6FrOkAJ1llxdS
         4MNIkHrKVxDTf5i5dTfZ4TAUDe333GWVioqhIO2+FfJI0sK36RSrP8nNlG6WfLbuzdti
         iMQ3Uc3sM5TVl0/ZR8R+U4lKg1/5tExjRgqG1vbViteL5GDD+cKJUw2dJm2v+/Ozx0om
         epfe2FhjXS+drCa9l5t1ez+/UToGOKT7wJXvD9lIJ2Ps3PbPZWyI95z4fHIMwgH2w6gb
         QHElBelK62TBULj1bRypglE9ucM4JhzlqlbvI0PDbSTVPIHIMA2d8axKvRh6J0zTdW4l
         RTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144000; x=1796748800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cyQCGU9YdvRIg4aO4ZwhMJIDkbHURzQrbAJrBznHrY=;
        b=dcpoaSVJTjqaANqW0u1QZ9YN3t6cv6qZGyhSW1NwfFjSwijED43y2uukrAB/uyU3GL
         AMSPuPXANFOjt/Rx1b0joiXogE0lMg54ZZ3JP9g7v4Sg7QEMZ+M2MaakuPYCzAx1AEgL
         6eEPMMApIXiW3swHh20b+hDrVm1mh4g3PMPNzFw3UB3UnIAiQPz1QjuKeWaeyLoPWyL4
         +dZZctFnI+I29e6Ei6p+g3VwzJwRhsw50dhCklrUInvesf1w5lrwxmmQw1As07KCPFhG
         RPZ2vMU87UI9+oiA8KSgKAhPQ77q/4RmwiDQIdnTTgMU2vj9+xyReYNAO5cs+bKMdlvP
         VTXw==
X-Forwarded-Encrypted: i=1; AL+hErF38S85nGuZDzS+yhjVj9URNLBRY10HxOPt0FrqTw1DxHdkwjCtZvrKAPbRrAS5uNHH2FraATueuqEevsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5NE+qAwUL8sEoIKTx/GH5HCSnolyFNqA55tfwhOAbzyvo6ItC
	LqlLZkLLOq0ko/tHRWcCdFKSxvIYIxlb1iVugazLbtFx0nsERGIEp+TX
X-Gm-Gg: AZFdTZdYEQxcFsus4KMR+WpV5U01ZI4KpF+ZzwYtzWm67aQ1RDp2BFlTG0vuIu3dNQL
	Va3Gz3KUha9kSos4DsmLbCxxLew4fkLLGKngXBRNQ0Y9j3/lVjThnh55cp6s3TSnSd8GbfUCOBH
	7P1e2FfEhF2TUDbyhNZHcQuFH4s5F15jfakVHuwdoSlf4lv+esf8qxyKcR+SFWSWVZVuAQSzoD2
	M0dM22LwZSTStRraEvbfgCzVk0hzpy4D+0KBBW4D01MaeE7PcCtRVnrWXz3GhRppkR9289VUspl
	ctVLF4X8QOjCL6141KP/G1WlnJNmcdmMcMLxGLmSHpYdvBhnjC5p5Cos54PQf3FQ7dVbPYgHNzN
	6OLhZ710eIM/WkcB6SxOFkn6R2S/lfiUbayQKKup9YwgtuduIWN0kBcmfmQKOCAQiP3vilFDyRr
	3LqfvbGf+Ailkxuf+OUFj8eGM23r/TgeA3X4GcamcsRY40dtqPU8xo1cP09aarDz3IxPLqF5FLZ
	Z57FftrAlDXCReluUC7x/vFX2j4QpvFcgbvSd8Ru6bCEo5QfgXQiqzo65tQrwVOjZPyGBPVAVy+
	T2wSDkRI1WiO1qvXm7qsvy42XF+UblHqEjkyO7zGgWjX81eMYHjt9a761hskjRSMptmo++XdcA=
	=
X-Received: by 2002:a17:90b:3810:b0:3b0:9a13:c5d5 with SMTP id 98e67ed59e1d1-3b41c8fed56mr40813264a91.16.1796144000348;
        Tue, 01 Dec 2026 08:53:20 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm59558436a91.13.2026.12.01.08.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:53:19 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Danilo Krummrich <dakr@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Hao Li <hao.li@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
Date: Wed,  2 Dec 2026 01:52:51 +0900
Message-ID: <20261201165256.1286791-4-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201165256.1286791-1-ekffu200098@gmail.com>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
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

If SLAB_STORE_USER is enabled, the requested size is tracked and
kzalloc() zeroes only the requested size.

But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
the requested size up to ksize(p), which might be non-zero even if
__GFP_ZERO is set.

So copy only the requested size instead, like krealloc() already does.

Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 mm/slub.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 8e6e900fc39b..9742c2825a06 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 		if (!n)
 			return NULL;
 
-		if (p) {
+		if (!ZERO_OR_NULL_PTR(p)) {
+			struct slab *slab = virt_to_slab(p);
+			size_t old_size;
+
+			if (!slab)
+				old_size = ksize(p);
+			else
+				old_size = get_orig_size(slab->slab_cache, (void *)p);
+
 			/* We already know that `p` is not a vmalloc address. */
 			kasan_disable_current();
-			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
+			memcpy(n, kasan_reset_tag(p), min(size, old_size));
 			kasan_enable_current();
 
 			kfree(p);
-- 
2.53.0

