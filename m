Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686523;
	b=UNaEVfOjxZAWSDixx7JXRdaI7ljmvo3R7VfD4JmRO3cOUiPwSqnK2rbT77i3fsxcnP1K
	 /lD3ZHHQBrCXpXCD//B9ta250fu37jfXmZ6PRypIVH0jT6FeB97YSClLFkSKrM/o7iMlh
	 7rSq431KgySabxqna/++FC/dzl5haSxAaKGrtbjQZu/X1ZKy5F2jrc/rGxaLRAirH/5Xj
	 sLEOoYbWIE8/fv00Rugb+sCG12ONpoQdkEJV9fylsIiYQ3jOaMex9SpwDhOFunLdu+Ji4
	 JOnFoM9H7J70kV1TRFPWhOzNFiHilVYTOwXFjRXc1/X660pipmzrx11hWo64DvxyR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KB0f3gM8diD8TWuPNXHjZXMMvqz5GRdYg30QcR+/LqQ=;
	b=rL1pkW1oEfQq6VRtmWkgyW+lskfBpsQsKwWQk4i6uwQrefDQ4F9M2WmKjxZLUO67w8Y8
	 lKC0zncQCF7w2LF8ycUS0Snb1p4B9NO8ftlMeoaJrrvXz+agvHlo+4bMricivLOrICsBd
	 vFahh3UExogcBJZDdMltL65vbCHPiOFx1nuoYqhiiT82E9BKS78yb7KGhN+T+tqQ0PbrI
	 MF5XszHmjbZQAhR1U6Rx2vXMlrpcKXHQoy/d0mMyj7/pXFbRrjU3cycxkgeBSZeSZINHa
	 s4GMj/7PhK1MQnnY3B+r8F7MFoZczjvb4tFSKNq7KmsFLJ/CokDh19389Rmgfahc1WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2GOaD2M;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C5B606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C5B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2GOaD2M
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so831439a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686523; x=1798291323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KB0f3gM8diD8TWuPNXHjZXMMvqz5GRdYg30QcR+/LqQ=;
        b=b2GOaD2M293yXCuZK6XnKAMFf2w4qBEQKoiEEyYKVDIcvrwPVFfWyvnwu0DtCnXkVu
         8A7QaG3hedRB9/RYEE4FPH/ucbYdHgWY8z0UqFYiJLG9NiKCwP08D4Uxg4iRDjvFRlnn
         vaMNJbuXqcYqywPWNzRSixm4EYBJbZAuFBtObu3+AYC7v9SnSEb/jLErrEKS23Xsiei/
         gGQ0M3ZW5bnK2f2kvjSzsN6VAxLomwsdjMRtM/wgA+agrS2H7IXnj06kB0T+XE8qsA6/
         dNFBaq6AtHX8RLk6b8CgDDmBXI/6xxTuX410MQDfKKOqtvGkJ+n/7lQJH8+CCeYwYgiP
         dVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686523; x=1798291323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KB0f3gM8diD8TWuPNXHjZXMMvqz5GRdYg30QcR+/LqQ=;
        b=SLAdlWm32WqcaY5F7/4P7jCP9N42r5RGrdvHkat0cjBhNzk7HHyMlR0MeG9ntWpuA6
         e7dplJdz4oK2VCng7VTgVHjOxgIMsH3eqiBRfL0f2qoitcihTvEcdhIcIRjCWr7woR5F
         IXjG/TVRPX6X2Afvd7p7PFn+ZymrVPg2LUhDD5yV1OXLZy2GGApC37hTkbDdoJXA3oEl
         i8ygRelAmDY9N1iOKj0FjDDT1llFH4jcAENg1mFG4ciz4TFJeJkbcWnXJS5nV793LyHG
         G7BD9mFUw3+8e8xlvp230cx0pQMrZbf15oYuTtK//vDKzoDTvrOGZMZ6qQWQC8nWyHcl
         6/HQ==
X-Forwarded-Encrypted: i=1; AL+hErHE225Ys/Fy+P0F7znEW3VxiQQjhfgP/y481fcXingPzzEJuMJyopgOPDKNyvRu8sJm4/Hprr9UB4k7UF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpVoEiMcA2J6ysKbhuoVyZbvr7nAQ158xW2gXvcRKb+uz3I/wB
	Ns2/kI4rquYG10R1v6clK+2R1IYOs3lBz7iLsHqFKLcWze6KnYz+n+bQ
X-Gm-Gg: AZFdTZf2fgxpUjz0Zcsms7N1Cuh0oDC7qSDqZrLQ2SFx5SEGZQS07CrZ/OcRgWR272n
	ywS+GmFmU+Zf6+itQ0WBVQ4Kfb7t0ReyPJV00sLj1RIfe0WuBALEvma8qvJGGF4O18B1RqKdGLM
	kXR+8ei1OivRXeMQ16uFhmqZFX9HpF0LsfSDrVNaBijSWu29SEfZRf8NQAo03BoMmKzE5ufImSX
	pGau+R4l2cVLYM719VN6a9UAk0k83wKruTMY0T+HigYjlibMAhhmKqcoQoapGxneXST/RtmxxqE
	iHOquiQefRXrJ9U53Xs1fqiW1p1pY6vbM8eH9y6oHLLqlYtXAKZvRNLbWMoaIR0yikej4Z3im04
	Ni0oOe3N9o1tSVnH1je42kwYMuhRKhxqksI0xW7vTCZlD+UMhejeHUhNV6+fa5CUujDEr8RVpLD
	OaRfxYuQjYy2MqXi6LVRvV0/2AMlN8dBd+nf+uivxbcwdQ04hOnBRHIvjqPIh9CcyIxaWVbN1Eb
	irfDFb3mR6HKECon6yxoVVQH8y6vhETXCNns1/801m2b7q4bOVfvckRbdh2CWS8j28gGgZtBmqu
	m6EDLFLl0sF2uuZK7JX9OiqoQdG+p+oD5NOYpH7TtUU9LxIEIR3BmlkJg8Y=
X-Received: by 2002:a17:90b:5244:b0:3aa:6b5d:9fe4 with SMTP id 98e67ed59e1d1-3b9b3878afbmr1349542a91.12.1797686522712;
        Sat, 19 Dec 2026 05:22:02 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm4054448a91.16.2026.12.19.05.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:22:02 -0800 (PST)
From: l1za0.sec@gmail.com
To: axboe@kernel.dk
Cc: cachen@purestorage.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] block: count integrity segments across all cloned bios
Date: Sat, 19 Dec 2026 21:21:50 +0800
Message-Id: <20261219132150.2175111-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The integrity scatterlist mapper traverses all bios in the request.
Counting only the first bio underestimates the required entries and can
trigger the segment-count assertion. Sum each bio against the lower
queue limits and check the full count before storing it.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 2c6e6a18a37b ("block: recompute nr_integrity_segments in blk_insert_cloned_request")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/block/blk-mq.c b/block/blk-mq.c
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -3301,14 +3301,18 @@
 	if (blk_integrity_rq(rq) && rq->bio) {
 		unsigned short max_int_segs = queue_max_integrity_segments(q);
 
-		rq->nr_integrity_segments =
-			blk_rq_count_integrity_sg(rq->q, rq->bio);
-		if (rq->nr_integrity_segments > max_int_segs) {
+		unsigned int segs = 0;
+		struct bio *bio;
+
+		__rq_for_each_bio(bio, rq)
+			segs += blk_rq_count_integrity_sg(rq->q, bio);
+		if (segs > max_int_segs) {
 			printk(KERN_ERR "%s: over max integrity segments limit. (%u > %u)\n",
-				__func__, rq->nr_integrity_segments,
+				__func__, segs,
 				max_int_segs);
 			return BLK_STS_IOERR;
 		}
+		rq->nr_integrity_segments = segs;
 	}
 
 	if (q->disk && should_fail_request(q->disk->part0, blk_rq_bytes(rq)))

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
