Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769230;
	b=Xijkaq5Cwcxuk6R/wbTq0/LFTCn1kHv8+6j2wEX7doh/9luYsfgf5F+DZsprubpYykJZ
	 4hxhbJ/9XZbjI7hV7efHxm3jeicccRLY5fJ1GTp5v+lLaninq5v66Ah802uk9hFl+vE4f
	 v8PZt6KM0DAz5dv67eexEzRWIjizaU2TvawdDZD3tY6zmQ36pKfloSwWUrMMP2/EwFU6D
	 l2/kYnWWcSxzDRSj/+LIuymGSmcfX+cVdW2zRso2YWhh8yeY/zi7c9yU8nEyIWLbp5k88
	 YwmApMS0H6+s/rOj3OCAEnmoiQ0z9yTI1nycpX1rpoxF+C25a63fsHQajUaDD8NXjkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kk1Kt150dj2rGhPV5sqd2NeVxsfy3bR7x7vgQyGmOAQ=;
	b=w0f0VxhkaJwxVUPvEDDX/1+ml1LAZ8LdikCpZGjeZ7QSUK5ybOIA5PhgE204IXm7Pxh6
	 XcB8Gp5hwS6HJHBUk9A5STC9dX4AGqwk7IwuClkCPu6ZzLVXPA3AwAsjgao89P+T75eF+
	 vEtfnAhK8liXUI00Nr7cJocRIyMI015sLlWs93wx1QC0jhS8Md/CeLGYRsatc3Z72kVkH
	 AV8kAvbchYu+bA8iu9+NS0I2LT6SVOufLsEWaBxxi+ILqYAMw12x5hQgYOnTRXYSqgMS1
	 Yf7/stx8a4jqegkU3gosKzD9raMZcJqyRZ+F5Mu1wbfc6aDVKCnqex3s4kJOsf348MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKxkCH8U;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3022A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3022A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKxkCH8U
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9a3592a5541so92950241.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769229; x=1798374029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk1Kt150dj2rGhPV5sqd2NeVxsfy3bR7x7vgQyGmOAQ=;
        b=mKxkCH8UYknQEM5xbWi9mPWB/IoIjvkiFL3GJ4T2haPS8E4WSC+c30bzhY5zk3T2t+
         ri2IqFS+PTjJabKDWHqKxXP8A+KG4uMNx4vTCxnQJduoljr4Bck/GCKcdVI6jxYaam+y
         TCdQqdtU2mKLMVuVDdk6wfijohzrG+S3mFfkrl4s4gW3ejyK2oWaPCMmpnOIvzwppmcM
         0Az8t4FWW8cURmoE+OCcxEIlQkPk+MYu4iN+eIhqpDwz3RooECG3qPE4mjWtZdbkxh0Z
         0BobYS7MQ5m1J+24DFScQ2YIkP6u0VUGXcmwoypYfW9zSbywY2mwjGl7o39ydC3FjeNU
         jmkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769229; x=1798374029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk1Kt150dj2rGhPV5sqd2NeVxsfy3bR7x7vgQyGmOAQ=;
        b=0OlzoFLfsaTe/NPzT6wzm3E8O83pM+6KM0dkhfdHkeUKgmbv13JJp00aASY88QrO7a
         4vhk+r/W8RgqzsZar6oLUevvE3HXAOS2ihXTZ+MgNjN+njSEACUncmV8qUKJFCdIufyp
         llaUpY2dnF2sQeMJAjhY6KffIwqBcnWV91girosi5f6exppfCKi+4c+T4AbYVVmDC3Lp
         6q6J8302f9pSTqUDa02K0Y5DZdFvhaGPv0ZSa4nMa8aQt/hQh0E1X5k7wzMuuX0CLPoi
         q4FhjvL7QWxmP4qI4SALyhF8wMuazVwy7X+j3i7ATC2nOChq+Oeypc2Krjjbstdkcas/
         bN3A==
X-Forwarded-Encrypted: i=1; AL+hErGV9ODCJclLe2n8QMxjOaJ1g4cww4vfEW/FfTOVNrKWaWYVzgaYyWudppLP8iwcFUkZ3kqJT8quEa3HZKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/ys0eu295LfY18eJzcS7piKYHO6W47KArrznv+cuY7QXjvup0
	zhYiwJCYhpv6c4/tMVKRZaXqq8X+H4S7MB+/INBc3d/dwpngo72M2lI6
X-Gm-Gg: AZFdTZc56nkaaYXzv8NUBW5ZuW2l7Nsfff4/RmyRdve61eybQKgh0yf8benD4Q9+wGt
	Q7OhDHl1N9NzS3CKEuoZOpQFxLrsSLcO6NcpNmRGtK5kdsSU14tScwEXMcUyr9MLRhPHANncnaI
	aMTWmtObkDjfszZSEk7ntsPba7vtSt2CVUlxXeYCi6kFGoJsZjPBjlbVk0zydFPVEhSPd0g2Jr9
	eQGMRdy6028FCUyH08BWdcWXlx8CYb+UCgTgCt6gMua34gYA5zqwZBGN8rjEd2/vaVLokpcHh8i
	wQDiAeoIXPgfSUY6nsrbVhofH1lqS30zE0WwmbnioviAIHu/FGymkWOktngYyhuBgEDl+wbooiP
	fecbHJKnm5iXX4yTdA3enWv0bH7xmOC+n3N7J6cowSUouoYGvFl3z0PjGOJaT0QgDsK/g23Ff8g
	rmlHVihprk/t5t5bYWGsbRdDhHlMbC8Ks5E5JZ3OZC9NI+uVAtvourvx2P8gNzulPDcldgjud4Q
	N/wmQqw0x/lm3p48kV0ZM7+V5AC1SCWIjgTILrTLcH2XwV76a+Xjrxgca9UhFkjqV6my0r43EO9
	DfUlFyf5SW1dDm+CXa7fjDlcxExiEBiaXjzYF6/T0HClcRioL9gazId9ZKHq7ZewICMOoJ1gC3U
	/XD90mB6vTMIexv/mWdyfmz5zdxP3KxcUJ9t9ZD4/5oneSfG3zFOg3lKf4x1r0ETR9CHsMfPm9o
	DI0j7iQZKzxLOvApO7lZcI/w==
X-Received: by 2002:a05:6102:3f56:b0:7a7:198a:c2c6 with SMTP id ada2fe7eead31-7dd930cd427mr722754137.36.1797769229025;
        Sun, 20 Dec 2026 04:20:29 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35924796csm1044460241.7.2026.12.20.04.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:20:28 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: ketan.mukadam@broadcom.com,
	James.Bottomley@hansenpartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] scsi: be2iscsi: fix NULL dereference and DMA leak in beiscsi_alloc_mem()
Date: Sun, 20 Dec 2026 12:20:14 +0000
Message-ID: <20261220122014.3971-1-davemadmaxxx@gmail.com>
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

In beiscsi_alloc_mem(), if dma_alloc_coherent() fails after at least one
chunk has been allocated (j >= 1) or if kmalloc_objs() for
mem_descr->mem_array fails, execution jumps to free_mem while
mem_descr->mem_array is still NULL (the newly allocated chunks are only
recorded in mem_arr_orig). The error handler then dereferences
mem_descr->mem_array[j - 1], causing a NULL pointer dereference.

In addition, the unwind loop 'while ((i) || (j))' exits once i is
decremented from 1 to 0 with j == 0, leaking the DMA buffers and
mem_array of phba->init_mem[0].

Fix the error path by first freeing any chunks recorded in mem_arr_orig
for the current entry, and then walking backwards through phba->init_mem
from i - 1 down to 0 to free all previously allocated DMA buffers and
mem_array allocations (skipping entries whose mem_array is NULL). Also
cast the stored bus address to dma_addr_t rather than unsigned long.

Fixes: 6733b39a1301 ("[SCSI] be2iscsi: add 10Gbps iSCSI - BladeEngine 2 driver")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

 drivers/scsi/be2iscsi/be_main.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -2555,22 +2555,26 @@
 	kfree(mem_arr_orig);
 	return 0;
 free_mem:
-	mem_descr->num_elements = j;
-	while ((i) || (j)) {
+	while (j > 0) {
+		j--;
+		dma_free_coherent(&phba->pcidev->dev,
+				 mem_arr_orig[j].size,
+				 mem_arr_orig[j].virtual_address,
+				 (dma_addr_t)mem_arr_orig[j].bus_address.u.a64.address);
+	}
+	while (i > 0) {
+		i--;
+		mem_descr = &phba->init_mem[i];
+		mem_arr = mem_descr->mem_array;
+		if (!mem_arr)
+			continue;
 		for (j = mem_descr->num_elements; j > 0; j--) {
 			dma_free_coherent(&phba->pcidev->dev,
-					 mem_descr->mem_array[j - 1].size,
-					 mem_descr->mem_array[j - 1].
-					 virtual_address,
-					 (unsigned long)mem_descr->
-					 mem_array[j - 1].
-					 bus_address.u.a64.address);
-		}
-		if (i) {
-			i--;
-			kfree(mem_descr->mem_array);
-			mem_descr--;
-		}
+					 mem_arr[j - 1].size,
+					 mem_arr[j - 1].virtual_address,
+					 (dma_addr_t)mem_arr[j - 1].bus_address.u.a64.address);
+		}
+		kfree(mem_descr->mem_array);
 	}
 	kfree(mem_arr_orig);
 	kfree(phba->init_mem);
-- 
2.43.0
