Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117204;
	b=pPEBR1QTJ9h7dMvMqOhtP8dvDqFoy6dNyB6uDi0MQFasdJ/EcSnIAnyDmK834Bvs7mTR
	 oq7zi17jQVjuAHayRlqKbHQK3o6TubiEBWnBY5CliSP/Ej0L+c+7j8nsa3svssCwQnHMD
	 9+uUEEtTbpw/9pB1je7pdn/tzb5pi3kCSLdqrxttyBqYexrakBrLcpwVi6Tw64nGIVb4f
	 ycD02CX9/R8ExFQgSMgs5TM3FeT/5jHILzOEnN8LzHGUQ5kEO+qePe/1GvbZX/qfDs5/c
	 YbGe7DDG5jR7ghH3hgstMh1u4L+G1KyZErkqm/4q2/tYARel18fEUp73ZwIv8/CxU+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G5HwGLSvqzm7wAAT/CB5O3dbLWZlOReWP4FMVuMPsfI=;
	b=q1+tLRWe3mAHnUckkOkGszvb5cP2oi99QFYK/akUZIZW7TEegu+1KIQq8WJi85svBGV1
	 kLZ5K/hV7B3FRK7Oql0yVACVZN85cojdjk085WORk6N7Yj/SURCdzEJppJe7jKOivzduX
	 9aJqUQuca4DuxEPD2fPtZaKxLkpwfjiznxv6qxTRbvR+9salFw58JR9eZKqcLEdUXeUrR
	 dPjCrLj587uILj2ILYIFdkmrztcjm/mN9K8K42cHEDt08bnoIvyyl7FCU9T2DSAp3EAH2
	 N90K7eexIGztzIMSnXYW7vu9EVMVoUKO2gpt5KZtCOUCSywuBehXyWfPI3ZZq703+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Igoao2VW;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6EC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Igoao2VW
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso28395567b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117203; x=1798722003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G5HwGLSvqzm7wAAT/CB5O3dbLWZlOReWP4FMVuMPsfI=;
        b=Igoao2VWtb13x0hx4cOttgoX5tgKJ+qJPubweZBfJI2oIxialMxVJ1EMrju/QzQCGD
         6moCdt4YGZhXCGgB0yghrpGY7vjDXFGfTPHALwexnMwdNlCwEhmdJgWXWjZtyErMfxnI
         OOGaMiyUGBzG4TtQNrYf/yNG+tBgOEDXY4QuDT+clIYSmLHWG3OVYW4JEb31is6Vkxw5
         W50PpfP8YlOi6pke0ZgPWpFTrFNsmjRHowgGuvVBP0YlExwZFlGUWWs8CoCSfx6KK4sv
         AnoIApS9BOFbLi9MGQjFKsvidL2GFzpdMuru6fr+U+1XHGoU80mbIqT0qAAOBQpA782/
         AbzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117203; x=1798722003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5HwGLSvqzm7wAAT/CB5O3dbLWZlOReWP4FMVuMPsfI=;
        b=P0hLqazxhm8hiumkD69OKLDoXwEzzXbXqBLNdV/kDyi8wcz7vmnv/QEZsObxnsw3bo
         uz3ytUtxxb7Zxcy3mkuxjbzfFW6JuDJT1mCU6fScBQSd9C8ptgDTqrke2KlfxKZHn1DQ
         plAdXHT5RE0r9jq7wz5YpqsvTXbW3U/OryA9CzMXdYmS33vSK9j94rys8X6FRgL3d0vz
         cWbBBMIVsr3LrVV+z3zfMLIc13YeeWmuC6sTYN1/JLy7H2BWw9KjCk1Lz5IRJhypTrgB
         wIGV8PFvbKKqLNlr4Zvy1QXAplmiPrWTGlhZ4MVSmP6BSv1A+rIE29V6WD6zxSIPC239
         IBHw==
X-Forwarded-Encrypted: i=1; AL+hErEOs5Ew+JmXgWq0DT5EftYx2OqNY0LgHPillwCLcFU1ykg2BiqxqorQSHeTix501dVRGbCnlCQoMuRBwys=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqGVYW/QeCLWYVNpi16TXkvcovAuYApKRVYrYSUXcDA9woAChI
	KaD58xvC2/Gue3T9anCArhahL4x5voPjb9HQs50sAJ1pgSeGyNlZjEFn
X-Gm-Gg: AZFdTZfng4ezLGFaR2q3/ls6yGzoxVW9ESkRTLsXYuKFDcAh9Uzlp6sRfDZlaFIc7L4
	k8A3otm6Qd9EueNupnJUprOCe9Nqe2YRYXljSYFdh2qc4cY7+OyAlfqlxIgYfxbmnb3VuEBtY5C
	LHLQP2fxx1i6aUM+eoM/tl9n7CH6TgA7hMUrxJ3iXJrt3Ix/5m7C73SpB43d30Wqc9xwv0J+DNo
	z2Z3FAPa15WDt3fyuq6bldp3IHsZzc3GCpe3TSPga+B6T2+txeAf7Qz7AQBfFS2jaAj9VEwvObT
	6Hf/dUO3fylpQymJ+LZ1ULkvS3TR018WPWeS9Ff81rLgrU8/56FOuWu0pos81LcpG7IWw5MoAKu
	mx+2Z1SYQpIewtONJDXUBhuKP8kaQm25VJR6EAmLO9CR9VqQ+PC67DLFJ+8t0S2egtUNkelaTQG
	Jlc6am+PgdZ1+95yZVQL+FSyuAVdN0RpoAYiSMvA7HKSkvtXv5zKZ0Mm33gutRdkhVpkKeXgmh3
	F82uXDK0Bx0PabaUtHNrPpEAqiDg/YvYtoyu/5xI5DVbqmrD8IvWRH/0rNQK4zMca1d57cBlt4z
	kiUG4pV+IR1A9HE2wNSlYvPE2RePYinnw8n33qxpIV4A9n/ZwjYSKjCtqHz/xkVYPnUaxJ8O0I5
	kRg==
X-Received: by 2002:a05:690c:a846:10b0:8b7:cdd3:c691 with SMTP id 00721157ae682-8b9192abc0cmr23496037b3.36.1798117202646;
        Thu, 24 Dec 2026 05:00:02 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b90d8e01cdsm46266437b3.30.2026.12.24.04.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:00:01 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/rxe: fix rxe_mcg double destroy race in rxe_attach_mcast()
Date: Thu, 24 Dec 2026 21:59:32 +0900
Message-Id: <20261224125932.2712512-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two threads can execute rxe_attach_mcast() concurrently on the same
mcg object. If both of them fail in rxe_attach_mcg(), mcg->qp_num is never
incremented and stays zero. Each thread then passes the
atomic_read(&mcg->qp_num) == 0 check and calls rxe_destroy_mcg().

rxe_destroy_mcg() removes the mcg from the red-black tree and drops the
tree's reference under mcg_lock. However, the function itself is called by
each thread, without checking if the mcg is already removed by the other
thread. This can trigger an over-put of the mcg's refcount, which can lead
to a use-after-free bug.

Reproduced under KASAN on QEMU with fault injection in rxe_attach_mcg():

  BUG: KASAN: slab-use-after-free in refcount_warn_saturate+0xf0/0x110
  Write of size 4 at addr ffff88802134d798 by task c2_race/9840
  Call Trace:
   <TASK>
   refcount_warn_saturate+0xf0/0x110
   rxe_attach_mcast+0x71c/0xf40
   ? __pfx_rxe_attach_mcast+0x10/0x10
   ? kasan_save_track+0x14/0x40
   ? __kasan_kmalloc+0xaa/0xb0
   ? __kmalloc_cache_noprof+0x2f2/0x720
   ib_attach_mcast+0x269/0x320
   ib_uverbs_attach_mcast+0x41d/0x630
   ? __pfx_ib_uverbs_attach_mcast+0x10/0x10
   ib_uverbs_write+0xad0/0xfe0
   </TASK>

  Allocated by task 9840:
   __kmalloc_cache_noprof+0x2f2/0x720
   rxe_attach_mcast+0x7cf/0xf40
   ib_attach_mcast+0x269/0x320
   ib_uverbs_attach_mcast+0x41d/0x630
   ib_uverbs_write+0xad0/0xfe0
   vfs_write+0x2b1/0x1140
   ksys_write+0x1ef/0x240
   do_syscall_64+0x132/0x7c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Freed by task 9840:
   kfree+0x2d0/0x6b0
   __rxe_destroy_mcg+0xb7/0xe0
   rxe_attach_mcast+0x473/0xf40
   ib_attach_mcast+0x269/0x320
   ib_uverbs_attach_mcast+0x41d/0x630
   ib_uverbs_write+0xad0/0xfe0
   vfs_write+0x2b1/0x1140
   ksys_write+0x1ef/0x240
   do_syscall_64+0x132/0x7c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  ==================================================================
  refcount_t: underflow; use-after-free.

Fix this by
- Clear the node (RB_CLEAR_NODE) after removing it from the tree.
- Skip the removal and the refcount put if the node is already cleared
  (RB_EMPTY_NODE).

Fixes: 8a0a5fe0c462 ("RDMA/rxe: Replace pool key by rxe->mcg_tree")
Cc: stable@vger.kernel.org
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 drivers/infiniband/sw/rxe/rxe_mcast.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
index 5ca9211ab33b..8e426db07408 100644
--- a/drivers/infiniband/sw/rxe/rxe_mcast.c
+++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
@@ -110,6 +110,7 @@ static void __rxe_insert_mcg(struct rxe_mcg *mcg)
 static void __rxe_remove_mcg(struct rxe_mcg *mcg)
 {
 	rb_erase(&mcg->node, &mcg->rxe->mcg_tree);
+	RB_CLEAR_NODE(&mcg->node);
 }
 
 /**
@@ -297,6 +298,10 @@ static void __rxe_destroy_mcg(struct rxe_mcg *mcg)
 {
 	struct rxe_dev *rxe = mcg->rxe;
 
+	/* check if someone else has removed this mcg */
+	if (RB_EMPTY_NODE(&mcg->node))
+		return;
+
 	/* remove mcg from red-black tree then drop ref */
 	__rxe_remove_mcg(mcg);
 	kref_put(&mcg->ref_cnt, rxe_cleanup_mcg);
-- 
2.34.1

