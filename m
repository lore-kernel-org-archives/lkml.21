Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174415;
	b=R1VPAXhuLkzVWNaUZlSTclcfWh35RZjOJcECH9CUWeW55yWDo/xHD+bqKqEPptk81dFb
	 rECQajGOMz6ID79MKs4BrlUIvixQWTfTLK9ETmKrljPFbxvdXtLEfNuWbyMF2Ba4lAoBX
	 ZfVW2gLFTcOi4kK7Kp4p2wkigzMZZKWJsxQsvPjlZLFJ7tF8kvG4FjSnKiuFHhwBP3JEg
	 Q+E4ve573j6M8eFgZmhwbHM9cgg2rGBSXJCPJsmXt2t3aLkRtYtUeWbE8H7ELSkKkTc4U
	 oXIOIfhXxcLvaX1u2JILKzCbUjFN75rrHKfGT6IricTXHmqpFaZ0VqXsDPy/5QdBXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ulvmOB5AB26rOruJaMNKBkF2xf8SVdZqHTFr7lyvtPI=;
	b=DCWnppDbl6UtM39vGLbG9u2RLnU85fxH0cParXJSbBEVTAelh0eRdcU1TJ6T19KbreHV
	 b0SsFT5Cd3Yr0sZMwhOflNhITMlcL6bUVW5rMq3zO32Kxev2SwxeNM70HN+KX/2Vkcrf4
	 pe/1mnDDFAFhzQcYPHcxqfPT5wkBzJjGqdnGa2JKYhNw1h6ydOYJiX91W5wkWnRlIXQp3
	 7+b142NfA8uu2bejWG9do2ahdgD3hCrTr0BpU4mwAjbkNLSqX9T/QyC9sPNKhhSCRteSF
	 qyyHg+Gb5Q2/skTXc70RVv4Ig0bHk94rb63WQs0KH8OOH6DOL1cCgJwtqoAb73StH/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L8jbrvl9;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2B1606A323
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B2B1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L8jbrvl9
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so3485256eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798174414; x=1798779214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ulvmOB5AB26rOruJaMNKBkF2xf8SVdZqHTFr7lyvtPI=;
        b=L8jbrvl946XaXP/LxALaRK12Z2y8hk1gaXm2CvNPgGW4UPvov4k+kfVNWDqe8NbMWm
         6qYhWrihQHZj9g2JIIZn+dYFOAkLvu0+WsUJv2kkmRMmzpeS4FQpfe9l2OarE+TpqwNc
         uMPPMNKnGF4bqAcz5r3ifJhgMAcZT0pUjXaZ7va4bIYO4YkoSShtCHRKmAUbriVuX/jN
         F2oAF9TJLmrx5vlU94lP+a3vec91LWs/lKCqjIx2oqy9vtDEArlLrkaVvNaWpFdzsZ3f
         ECyh7OweAyl6XcBJu+Vl5qN2Dt/RIOTLOX6tWCEOc3QszUud5siwUHJFarpJWn9tSH2n
         WYxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174414; x=1798779214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ulvmOB5AB26rOruJaMNKBkF2xf8SVdZqHTFr7lyvtPI=;
        b=t8Itn1fwt0jX1QVvZ2hJ4UP7gl42clIqULZDqOZEQl3Lx5Mewk/PIDG1j7+buBrOoU
         B7PYOpj2xoBnk5UVq7srVQvcpUo7HqILEyLBpuyKzhxAtPP9eUUqcX2dwUq60YV6DJF0
         Hbn++mgTKlw6wibNGEQzkXZ0+oncp7TvkQq0o/ZZ2rWXoIgcf1IFRBOgw2BKseJjN3sL
         ml/ljEVYQF4etNoDCBj0X3OmzuscLqZXdFowGjlLOJPn3O6B/Ge5yRDI7mCjAfZtcNaF
         BxVNTPETT7fgG66Tf7wqSFJ/HpiBlvrvI+ouF7D+ywEQzi4rt2KzrfUmGjNXRW9t5qmB
         pEmg==
X-Forwarded-Encrypted: i=1; AL+hErG133r++oq/nzRGbSWn3ta7FihD2JtLJWZhkusDojzFGKB3s4WIV/yTeOxXTW3EnASf3FUrUI2+f718wag=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+9zWiTDIehB0+NusBixbNe73lO5l0gNNXhWl2H90bs+JESlZ4
	QW/AMTIgczq7dxB4q9LLELEQsFd2Zvt49yJWkv+xvLeN+Pz+VhCV5aEmuph+Ud0AEeKsMPFLfO1
	1garszRv2VQ==
X-Gm-Gg: AZFdTZd+DD333Cf+tGSDyZ5Z1tzh+geENSf1PS1Ob7zp7BEsnjtG9tDx5GOqdIup5X0
	LGmPM+zt8mxUuBw1aV5UThta209+BLfFY748LSjrqxzEQZzJwzMmzmztlh8UVBndXsujmTIfdkT
	VVPY6ZsKr1hychYa9Vlb5cWpS3817OQYjU5xAW34ZFUMuIecmnOozlS7+Nq8wT8AOKZw8V7stQs
	AuY20/bq8kHH9EXyTTN+1tpTCVcaZgKQHWqSA4kAFc6Q5WPZNhhtbNwZ0t/bsDLUuVVjURnf2jj
	bmf/xxqyhGrMivu97lcXg6H9uGCQwP89ERz5FokWB1VFpJLD7X+IwV6/tTU9/9pv28yspZjF52A
	+wh31UU6wouLoMYc4dAz6WsJsWXfjRLEL1/SSF2V1EWkb+VlldNO0v+AEtbRtyn0exTtMrcmiWR
	ILGYjUT9mqCDyHc3792AJNS7aT9p04NDx3kAlHLgmuNeHP+BXRlZS80OOINJRss7LHJKGc1U61X
	8mat6JEY5FWkroGbuYWvMV6C63VOqi8B1jmNfA4ioSCIhskTZwPKw6pcUHu0IpIX5ABEzFgly2/
	qRmbY5/FjEkR45IBQTOjaTO58tbPA1T1CfT7WRj7QhpyMLymL83vqlI7hh9ZkB4bEa7umu1mFT9
	//9p1muGmJh1TUA==
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr15835594eec.26.1798174414138;
        Thu, 24 Dec 2026 20:53:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm56322467eec.17.2026.12.24.20.53.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:53:33 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 3/4] riscv: lib: Optimize large memmove() copies
Date: Fri, 25 Dec 2026 12:53:08 +0800
Message-Id: <20261225045309.91635-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261225045309.91635-1-cuiyunhui@bytedance.com>
References: <20261225045309.91635-1-cuiyunhui@bytedance.com>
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

Copy four words per iteration when the length is at least 128
bytes and both addresses have the same byte offset within a
machine word. Align the shift loops to fit within a fetch block.
With direct calls to the RV64 assembly, a 4 KiB overlapping copy
with an 8-byte offset took about 70% less time forward and about
40% less time backward.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/lib/memmove.S | 82 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 80 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/lib/memmove.S b/arch/riscv/lib/memmove.S
index 410e598d46773..2ee9e87fdf770 100644
--- a/arch/riscv/lib/memmove.S
+++ b/arch/riscv/lib/memmove.S
@@ -5,6 +5,7 @@
 
 #include <linux/linkage.h>
 #include <asm/asm.h>
+#include <asm/cache.h>
 
 SYM_FUNC_START(__memmove)
 	/*
@@ -129,6 +130,9 @@ SYM_FUNC_START(__memmove)
 	 * store_ptr = store_ptr_end;
 	 */
 
+	j	.Lmisaligned_load_forward
+	.balign L1_CACHE_BYTES
+.Lmisaligned_load_forward:
 	REG_L t0, (0 * SZREG)(a1)
 	1:
 	REG_L t1, (1 * SZREG)(a1)
@@ -191,6 +195,9 @@ SYM_FUNC_START(__memmove)
 	 * store_ptr = store_ptr_end;
 	 */
 
+	j	.Lmisaligned_load_reverse
+	.balign L1_CACHE_BYTES
+.Lmisaligned_load_reverse:
 	REG_L t1, ( 0 * SZREG)(a4)
 	1:
 	REG_L t0, (-1 * SZREG)(a4)
@@ -222,11 +229,18 @@ SYM_FUNC_START(__memmove)
  * data at their terminations.
  */
 .Lcoaligned_copy:
+	/* Save the four-word setup for copies of at least 128 bytes. */
+	srli t0, a2, 7
+	bnez t0, .Lcoaligned_bulk_copy
 	bltu a1, a0, .Lcoaligned_copy_reverse
 
 .Lcoaligned_copy_forward:
-	jal t0, .Lbyte_copy_until_aligned_forward
+	beq t3, t5, .Lcoaligned_word_forward
+	jal t0, .Lalign_bytes_forward
+	j .Lcoaligned_word_forward
 
+	.balign (L1_CACHE_BYTES / 2)
+.Lcoaligned_word_forward:
 	1:
 	REG_L t1, ( 0 * SZREG)(a1)
 	addi  a1, a1, SZREG
@@ -237,8 +251,12 @@ SYM_FUNC_START(__memmove)
 	j .Lbyte_copy_forward /* Copy any remaining bytes */
 
 .Lcoaligned_copy_reverse:
-	jal t0, .Lbyte_copy_until_aligned_reverse
+	beq t4, t6, .Lcoaligned_word_reverse
+	jal t0, .Lalign_bytes_reverse
+	j .Lcoaligned_word_reverse
 
+	.balign (L1_CACHE_BYTES / 2)
+.Lcoaligned_word_reverse:
 	1:
 	REG_L t1, (-1 * SZREG)(a4)
 	addi  a4, a4, -SZREG
@@ -259,6 +277,7 @@ SYM_FUNC_START(__memmove)
  */
 .Lbyte_copy_until_aligned_forward:
 	beq  t3, t5, 2f
+.Lalign_bytes_forward:
 	1:
 	lb   t1,  0(a1)
 	addi a1, a1, 1
@@ -270,6 +289,7 @@ SYM_FUNC_START(__memmove)
 
 .Lbyte_copy_until_aligned_reverse:
 	beq  t4, t6, 2f
+.Lalign_bytes_reverse:
 	1:
 	lb   t1, -1(a4)
 	addi a4, a4, -1
@@ -298,6 +318,7 @@ SYM_FUNC_START(__memmove)
 	2:
 	ret
 
+	.balign (L1_CACHE_BYTES / 2)
 .Lbyte_copy_reverse:
 	beq  t4, t3, 2f
 	1:
@@ -311,6 +332,63 @@ SYM_FUNC_START(__memmove)
 .Lreturn_from_memmove:
 	ret
 
+/*
+ * Long co-aligned copies load a whole group before storing it.
+ * Keep this path out of the short-copy loops.
+ */
+.Lcoaligned_bulk_copy:
+	bltu a1, a0, .Lcoaligned_bulk_copy_reverse
+
+.Lcoaligned_bulk_copy_forward:
+	beq t3, t5, .Lcoaligned_bulk_ready_forward
+	jal t0, .Lalign_bytes_forward
+
+.Lcoaligned_bulk_ready_forward:
+	sub   a2, t6, t3
+	andi  a2, a2, -(4 * SZREG)
+	add   a2, t3, a2
+	j	.Lcoaligned_bulk_forward
+	.balign L1_CACHE_BYTES
+.Lcoaligned_bulk_forward:
+	REG_L t1, (0 * SZREG)(a1)
+	REG_L a5, (1 * SZREG)(a1)
+	REG_L a6, (2 * SZREG)(a1)
+	REG_L a7, (3 * SZREG)(a1)
+	REG_S t1, (0 * SZREG)(t3)
+	REG_S a5, (1 * SZREG)(t3)
+	REG_S a6, (2 * SZREG)(t3)
+	REG_S a7, (3 * SZREG)(t3)
+	addi  a1, a1, 4 * SZREG
+	addi  t3, t3, 4 * SZREG
+	bne   t3, a2, .Lcoaligned_bulk_forward
+	beq   t3, t6, .Lbyte_copy_forward
+	j	.Lcoaligned_word_forward
+
+.Lcoaligned_bulk_copy_reverse:
+	beq t4, t6, .Lcoaligned_bulk_ready_reverse
+	jal t0, .Lalign_bytes_reverse
+
+.Lcoaligned_bulk_ready_reverse:
+	sub   a2, t4, t5
+	andi  a2, a2, -(4 * SZREG)
+	sub   a2, t4, a2
+	j	.Lcoaligned_bulk_reverse
+	.balign L1_CACHE_BYTES
+.Lcoaligned_bulk_reverse:
+	REG_L t1, (-1 * SZREG)(a4)
+	REG_L a5, (-2 * SZREG)(a4)
+	REG_L a6, (-3 * SZREG)(a4)
+	REG_L a7, (-4 * SZREG)(a4)
+	REG_S t1, (-1 * SZREG)(t4)
+	REG_S a5, (-2 * SZREG)(t4)
+	REG_S a6, (-3 * SZREG)(t4)
+	REG_S a7, (-4 * SZREG)(t4)
+	addi  a4, a4, -4 * SZREG
+	addi  t4, t4, -4 * SZREG
+	bne   t4, a2, .Lcoaligned_bulk_reverse
+	beq   t4, t5, .Lbyte_copy_reverse
+	j	.Lcoaligned_word_reverse
+
 SYM_FUNC_END(__memmove)
 SYM_FUNC_ALIAS_WEAK(memmove, __memmove)
 SYM_FUNC_ALIAS(__pi_memmove, __memmove)
-- 
2.39.2 (Apple Git-143)

