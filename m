Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156683;
	b=tCzGJ7P7hOAruhtJaijgJPb1BFkS7nX5tyGC0faF+OovyIr9UVS+7Ns7xYYMozcbvKGE
	 VBhWWKEcpjQ8XfZ1Cvs3bmszODQOi/gb6qH0WXBROyTGyFxzYGQKR0zGPgYBUPtxNm2Rr
	 N7FIcmANWzxsYeSC30Isi/njVYPKrSPsES/Helw4JTP2wzFgRytHzNPjeUyPKnkvm1nwh
	 qQoYGHffhuy+62HFPWr8EfjAwa/DZ+GAh3gAUF4GExwfa2fFOXdXFqFvXxIxyAtjzESAA
	 zOoX/MKBKFUX7Lt6zijQIuS5N3CjoLTkkxigfp0q76hxmFmbhkiS5fndMgVjUvgLOUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D1lgaEeI/JgktdVCK0ziYL4NFS6MFkTUZhzNsfWc6UM=;
	b=LcwVwmxEPkMlijuQspCelWbejiGN7ZERVR9pNggS+UDWVdIakEv4cxDp7JoB9ynE5kjx
	 MIyO4h4ioBi5Kh0E/8/TJWT7tZU5fwilDElsKW0I5O4kJePK8Dy3RRFSnLxB61Ji3IVVL
	 zjMNs/IQf0wadVwXj5Y84SMYpmCDjzGXR6jL2EPGwMFF5H6qCikcBhD+YOC+H1f9sidKW
	 8Ss6somyS0oCXp3bfGDcHS7mVj/FCUwzfsHAItmHn3oSWD8bER0M9TEdw6DNMZSi6MwNH
	 ZsaJf6jUyhWavhp9lqyU65QEZlt/Jrhbe3zkoTwVZPIqa5dvuI91mCS8cq4ecFEGlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=Q3wyVvAb;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E628F606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E628F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=Q3wyVvAb
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38644aedba1so20616767eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796156682; x=1796761482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D1lgaEeI/JgktdVCK0ziYL4NFS6MFkTUZhzNsfWc6UM=;
        b=Q3wyVvAbfN+MuTcj8q9KLn4h+24cHr/E5oEiMOB0iP+Y3TNtpZXnHc+42R2W6CPiwv
         fcrCQRAhZSurwkXXboM+y0bSZdt9Tfq3kg3LHpZ6GZN4a5q0phOx86XWuUW47yyc5ma9
         X/cspBLzmQ16rUR5APVxo0Nj9oEYk+7BeU+UaCx4STUyDble+0v25br+3MjVhvCTrt3X
         8BDKYJFfN4/7+8IeH0Ixo0sq0Yafcmi98QX2DyIhoBVR8O80vLgvj41h15BqNBatU7FT
         TnlTL1WPI7oKgcwf9zkfhrhB/4Mw3gFpqM2mtL/FydN5BZl3qlpO4aA1ovOlsSOPzLRv
         9YfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156682; x=1796761482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1lgaEeI/JgktdVCK0ziYL4NFS6MFkTUZhzNsfWc6UM=;
        b=MNCrMehiGPHf7y+tHh0wWABmQ7zdnUnWN++907GEZjhQTTPPRStgU7P/Re/6HSW92A
         HC4rGIXZgCcNK2Z5cRs5lsPzlkV/z7Afv6iz3zbzEx6+NN8DximvRf3VfBFkfzVD+o3o
         YC9sbOPXJcYCox2LS9uacJHVZIdnmy7jtYKvWU9TehoEMLnCnK0dk+ECW/6/w9VwfnkE
         LbIKrYNzAL0rICVkowTeZANaIoFQD7LEqwlG6mdg0DA2B3ZJLqiupkFyAwYRUzVmPSAM
         BDObP4Leg3pLfAfLbpnjCVSIF5PfZH/o/YeVWyPICOxGO+1BCjOudDiTYgYjLuC4J87F
         JKIw==
X-Forwarded-Encrypted: i=1; AL+hErFAQ58NSCdfMhUhjLh9mwri8FDle4UXYh7hka0bdwBLJ/F2FjUdVUZ7sXbkCAX8NAP6JuF25YnFauntJMU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Arjr3t1r2N6rplbDm/K89zArB3eO27dUqfM/NRmCofRtVYHgF
	oYDTZp+v4YXdEtpNRE6x7znqwIApDxQma4S8BKQZw3HrxGLFTCouZXXapn6EVorFncs=
X-Gm-Gg: AZFdTZcyy3+8N4eZ9EjVMraSSfDrzrSClW/IIRqHRxEWlKJrTRSB/jofJ1TUpw6p4S6
	k1U0hs3FVpHQt7xcW7kTe6HOJNce0P2l1aPXJ6Ew2vSZKhFqt+34AWOVobIJyUso7Vd+DYdS0DO
	ckjzWHWUweO8z1J3Q7rO5VbV4SDo0b4ikgP3vvlCRahoc0B8eVsc5UXbcsYUaFv44LFxfsgR+VC
	19CvLiF6js12aqm+3Jhx0cpnlhK7LLZs6+AhZrLLUN3/ohIYG8uqonOQWgUJRsK0/m/BfewppWJ
	jnoH7y7yTdIPBSeoNSPCPN/FSWsZUuD/WUMzEcG9GLQah7l0ZuJXtCQ7zft9+Rc/NWQbDJ0yLqI
	qFsetB4o03v5LClT2hacYfudIBKjK2UloFs31mV39NsRH7nrav1UgjME3ZW2sij2omhc3mp1bfD
	BU4dt4jqefDDCzU9QQ0+4lvOZjpZVlFXHW07qvtuU86l7KuP78nQBRW50XDA9TwjFkGANDjiT7e
	IQI5EsYL3+9qGD0S7iM80x7UAhyBsoy6VPHZz6CPyFhNVN1axcYZHRVCvEdWYEyTHPmm5GCgSAO
	hCzSRAVoPgzsYWoj6ktiy1fTgWH2yaztwSWR7Rc34U0JC8EwEdWk/LG0iMXafObzt3+7Mplsy0V
	bKP0rOLNFSUB9i+UhtA0r6loQ
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr40650889eec.38.1796156681959;
        Tue, 01 Dec 2026 12:24:41 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:64d9:8f5c:3d5:8f62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47674759eec.4.2026.12.01.12.24.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:24:41 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: mathias.nyman@intel.com,
	stern@rowland.harvard.edu,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: xhci: reject bulk transfers beyond mapped scatterlists
Date: Tue,  1 Dec 2026 15:24:40 -0500
Message-ID: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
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

A bulk or interrupt URB can request more bytes than its mapped
scatterlist covers. count_sg_trbs_needed() counts only the mapped
entries, but xhci_queue_bulk_tx() queues TRBs until the requested length
is reached. After the final entry it continues from the last DMA address
and length, so the controller transfers data outside the mapping.

A USB device can cause this mismatch.

Reject the mismatch in the existing counting pass, before
prepare_transfer() changes the ring. This also rejects an SG URB with no
mapped entries.

Found and fixed with AI assistance.

Fixes: 86065c2719a5 ("xhci: don't rely on precalculated value of needed trbs in the enqueue loop")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Compile-tested only: xhci-ring.o builds for x86_64 (allmodconfig, W=1)
without warnings, and checkpatch --strict is clean. The unpatched
behaviour was confirmed at runtime in a QEMU guest; a reproducer is
available on request.

 drivers/usb/host/xhci-ring.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index a1fa188680f5..a5053c8b49fa 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3446,7 +3446,7 @@ static inline unsigned int count_trbs_needed(struct urb *urb)
 	return count_trbs(urb->transfer_dma, urb->transfer_buffer_length);
 }
 
-static unsigned int count_sg_trbs_needed(struct urb *urb)
+static int count_sg_trbs_needed(struct urb *urb)
 {
 	struct scatterlist *sg;
 	unsigned int i, len, full_len, num_trbs = 0;
@@ -3462,6 +3462,9 @@ static unsigned int count_sg_trbs_needed(struct urb *urb)
 			break;
 	}
 
+	if (full_len || !num_trbs)
+		return -EINVAL;
+
 	return num_trbs;
 }
 
@@ -3691,9 +3694,12 @@ int xhci_queue_bulk_tx(struct xhci_hcd *xhci, gfp_t mem_flags,
 	if (urb->num_sgs && !(urb->transfer_flags & URB_DMA_MAP_SINGLE)) {
 		num_sgs = urb->num_mapped_sgs;
 		sg = urb->sg;
+		ret = count_sg_trbs_needed(urb);
+		if (ret < 0)
+			return ret;
+		num_trbs = ret;
 		addr = (u64) sg_dma_address(sg);
 		block_len = sg_dma_len(sg);
-		num_trbs = count_sg_trbs_needed(urb);
 	} else {
 		num_trbs = count_trbs_needed(urb);
 		addr = (u64) urb->transfer_dma;
-- 
2.39.5

