Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721187;
	b=3UoaxAZvkH2VXBTg4KQhU9UY/BN/4jG5/Lt2ddikOdWWZNkcCswuAA3sDdwaFVuv3Ibz
	 nQGsD/f3lQsIECyXhK0TYDEYM0Ro+gPFt1oc/WgBJj42uuRpEh0N6oicuBPX1ejU8gLMR
	 Jj7Ym6gtTJBt+XPr/EcldQXvoMrwhw/BLhu0JybgHqcxeVlFfDEhF1PSONcPazlX+Dt6E
	 DuZ3+Dgdgjfw7apA06n2LcXYCGH91x/TD7m5Fn9yHBwMeBXSS8DO/J7w30j9OpNuzCwkN
	 3GV6H0Z+DzJgV4cpojHigJ0rUcqvZD5+jeTjfzBrthB/nVg2vSGa4YWxMzkvr3Q/r9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gTml5Nws0d5Ia5uPSRZgdF2EdnAymUYsB7mLuMdQSm8=;
	b=COB5Ls35941OCqRTbvTDqJMjchZYXAzYUyczpbrA3K4D53fJXGqR188bpxe9Czj7WEIQ
	 ytNWCxr81SISpJhutsto9236Mwlx/Vs+nxIN8SwxmzTOTIqq0bXr3TzkYkImJCMfe8me3
	 7N1K8XW1oRZ64GuF1ZhpS82qv5Cp/bVTUmvAIL9AFsDtiDFoMN1oUGrYcjOXVImUbAv2f
	 32eAJg4GZQGWvaezDff1X2yWE91p+NR4nLUsjAJtJB0QNRAgacpzIMOeb7pIyrCw4EjRQ
	 56qRT+RBXA+kPYMiWGMNDl/D7NfzUWePvcw5N6ZDn3zS6o/qFJdPmaf8Oy4q3Y9EXrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ubg4Rswf;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154AC606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154AC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ubg4Rswf
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59da68672dso1286341266b.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721185; x=1799325985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTml5Nws0d5Ia5uPSRZgdF2EdnAymUYsB7mLuMdQSm8=;
        b=Ubg4RswfWRnc8XzjNwbVFx1coOVj40RhATREHOZgBYWxMm7hHzx3HIZQI/GGjxsc9V
         6GibYTenbFWVixXruLZ1SIdcHOthkOF0+xI5OZ/21eS2gp5fZtjoaU7jG1xaZnmoE5zM
         UJE1SakM9ZdwDfUf2r/XEAm4ef4s1Xi7TiQDkU8HsLW/zspD+Q7peyscHVhCyamJFitI
         62hj3HJ45VDHrRwWVRgpiK0lOB3hfFXv173oLSauICNC62pXyRTqsUbk4GtLJ5ipXvHw
         AEtrSVNdJtq9lqwy0i+zR3Jdo31SrewWRB5+UKjCKJ25Le+p8KIbsMRm7ILge8sIeEwb
         0WqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721185; x=1799325985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gTml5Nws0d5Ia5uPSRZgdF2EdnAymUYsB7mLuMdQSm8=;
        b=MK3glUqlX9m5N2TNMDCkQ+BbhsnYgs8Bk8SRKWwUaCoTa5EuF2a74CFdsYd3tF879Z
         B0nm3R7UhrDwiBxDuL5HBuzRg0hU8d/NeKg/Fb1ioN+oZdjS0ZllNCCFwSCJkBLn22nc
         FSNSEw5wu9aZ58LfgKYrXSbYiWM1EZerpMVyKBPyPCTiOhwWa739KavXMpltDwNeTVzk
         C5joikcfBlvZc32ucgPvngw26d5fi+oQrPyCUm2gWlhiW+KIPXvqNQdXjQ8kkQ/vZGyA
         yjGG0ApnYpN9vfk7g/81QXe56HtDMHoOS3KGD8Be5cIzuSx98mHRza1ip+LBAgXJhXU3
         yV+g==
X-Forwarded-Encrypted: i=1; AL+hErEkOOUYeprkCfQ9qs22N6kIZEJNjZJPKENVmNeno7+c0EgvM9AjUyONdjqHJWQmdL+kC9vCosTcGn1EiL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtX9aANzz//Ddb3LzvDV3BDR94XKiJIAw7dACLFjK+XucUizS8
	oqiWtQzK+iONg0/iBPL+xj1Z24t7aC7Sf33RsyUQomoOVQEuKNjHhLLLDrwcuWHo
X-Gm-Gg: AZFdTZe3UF6SsaoFpUzbAUK0YMBkiiYEyYmqPFAAoKes2muU+MCDkp08wgh5gudZMls
	HFVNqvDdaC+usXxCU1ITsXyDYMaZ1j44KxWe4RrkKzxGIZE8KvJ645cGhcZz/08D2XwDdQFC21S
	MxTH+OgqHT/7jftafo8Seib3hlcRCjOEM3iVTLPXVxtHaw5VDZCJFTx0GLeQPpOLDXOQfvhQKh+
	DCZMV92+BpK/cyLPBVxcMs2jVCOUkGo1H7Hd9mbR1gJGwAiWnnUovrtoNPpV2nAqQUThPDEu4tB
	v04xtHuh1qHTmanu7nzxJIMSnMgOman7glyBK3dflPscgEdy0qwe8okVF85UfdiO8b/cxbBoq5J
	tQQ+fr9gZJW9uE2KGOLe7g4ReI/lQWr4RBucihRGUv8lMbJC0kU4HjyYBf+U2llXUHz7Te8nDJB
	fdETFBEof1gKc7bVT27kgi8Y3GM3FsJhfGSE7qQHn7aHau7gojrtt2j+ha8OcFmqsoMv0QEisp/
	IKWmi0btNfHEir06DrBvx8pnND+CG6UKfzpBu05YFIS6zSnKvcUtkFdLF9GpWwDLFAtkgpErIT8
	1gz7RzhiD0Mm4kBcV5eBO557OjCaBHg5oDLUCYGYRwTRndRr8llgYfm1fWp1Whu+DDdAb0ENMX2
	sUCuQgdxVD5OVqB0V1GMJS254XruzPxBUeXJ6aA==
X-Received: by 2002:a17:907:2d08:b0:c4c:c997:8711 with SMTP id a640c23a62f3a-c59ea931b0emr1715373166b.38.1798721185251;
        Thu, 31 Dec 2026 04:46:25 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:24 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 3/8] alpha: copy differently aligned memmove() overlaps a quadword at a time
Date: Thu, 31 Dec 2026 13:45:25 +0100
Message-ID: <20261231124614.1639465-4-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

When the source and destination overlap but differ in alignment,
memmove() copies each byte with a quadword read-modify-write.
Moving a buffer by one byte is particularly expensive.

For moves of at least eight bytes, align the destination and combine
adjacent source quadwords with extql and extqh. Carry one source
quadword across iterations so each subsequent store needs one new
load. Walk backwards when the destination follows the source.

Handle each partial destination quadword with a masked store. Use
the first or last eight bytes of the source for these edges. At the
trailing edge, bytes that an earlier store may have changed are
discarded by the insert. Keep the existing byte loops for shorter
moves and preserve the layout of the co-aligned loops.

In a userspace benchmark of the kernel routines, a 64-byte move with
a one-byte displacement gave these median speedups over the old code
across eight alignments and two CPUs per system.

                          dst = src - 1    dst = src + 1
  AlphaServer ES40 (EV67)        9.96x            8.41x
  AlphaServer 4000 (EV56)        9.00x            9.98x

The text grows by 288 bytes. All 213,394 correctness checks in the
harness passed on both systems. The three memmove KUnit tests passed
on DP264 and GENERIC kernels under QEMU, both UP and SMP.

OpenAI Codex assisted with the implementation, tests and analysis.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/memmove.S | 106 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 101 insertions(+), 5 deletions(-)

diff --git a/arch/alpha/lib/memmove.S b/arch/alpha/lib/memmove.S
index 3a27689e3390..eee06ce35a79 100644
--- a/arch/alpha/lib/memmove.S
+++ b/arch/alpha/lib/memmove.S
@@ -2,7 +2,7 @@
 /*
  * arch/alpha/lib/memmove.S
  *
- * Barely optimized memmove routine for Alpha EV5.
+ * Alpha memmove with forward and backward overlap handling.
  *
  * This is hand-massaged output from the original memcpy.c.  We defer to
  * memcpy whenever possible; the backwards copy loops are not unrolled.
@@ -83,10 +83,10 @@ $skip_aligned_word_loop_dn:
 
 	.align 4
 $misaligned_dn:
-	nop
+	cmpult $18,8,$2
 	fnop
 	unop
-	beq $18,$egress
+	beq $2,$unaligned_dn
 
 $byte_loop_tail_dn:
 	ldq_u $3,-1($5)
@@ -152,10 +152,10 @@ $skip_aligned_word_loop_up:
 
 	.align 4
 $misaligned_up:
-	nop
+	cmpult $18,8,$2
 	fnop
 	unop
-	beq $18,$egress
+	beq $2,$unaligned_up
 
 $byte_loop_tail_up:
 	ldq_u $3,0($5)
@@ -179,5 +179,101 @@ $egress:
 	nop
 	nop
 
+/*
+ * Differently aligned overlap of at least eight bytes.  $3 is nonzero for
+ * a forward copy.  $16/$17 point to the start and $4/$5 to the end.
+ */
+$unaligned_up:
+	addq $16,$18,$4
+	addq $17,$18,$5
+	beq $1,$forward
+
+	/* The insert drops source bytes that earlier stores overwrote. */
+$partial_low:
+	ldq_u $1,0($17)
+	ldq_u $2,7($17)
+	ldq_u $6,0($16)
+	extql $1,$17,$1
+	extqh $2,$17,$2
+	mskql $6,$16,$6
+	bis $1,$2,$1
+	insql $1,$16,$1
+	bis $1,$6,$1
+	stq_u $1,0($16)
+	beq $3,$egress
+
+$forward:
+	negq $16,$1
+	and $1,7,$1
+	addq $16,$1,$6
+	addq $17,$1,$7
+	subq $18,$1,$18
+	lda $18,-8($18)
+	blt $18,$forward_tail
+	ldq_u $1,0($7)
+
+	/* Carry the high source quadword into the next iteration. */
+	.align 4
+$forward_loop:
+	ldq_u $2,7($7)
+	extql $1,$7,$1
+	lda $18,-8($18)
+	extqh $2,$7,$19
+	lda $7,8($7)
+	bis $1,$19,$19
+	mov $2,$1
+	stq $19,0($6)
+	lda $6,8($6)
+	bge $18,$forward_loop
+
+$forward_tail:
+	and $4,7,$1
+	bne $1,$partial_high
+	ret $31,($26),1
+
+$unaligned_dn:
+	beq $1,$backward
+
+$partial_high:
+	ldq_u $1,-8($5)
+	ldq_u $2,-1($5)
+	ldq_u $6,-1($4)
+	extql $1,$5,$1
+	extqh $2,$5,$2
+	mskqh $6,$4,$6
+	bis $1,$2,$1
+	insqh $1,$4,$1
+	bis $1,$6,$1
+	stq_u $1,-1($4)
+	bne $3,$egress
+
+$backward:
+	and $4,7,$1
+	subq $4,$1,$6
+	subq $5,$1,$7
+	subq $18,$1,$18
+	lda $18,-8($18)
+	blt $18,$backward_tail
+	ldq_u $1,-1($7)
+
+	/* Carry the low source quadword into the next iteration. */
+	.align 4
+$backward_loop:
+	ldq_u $2,-8($7)
+	extqh $1,$7,$1
+	lda $18,-8($18)
+	extql $2,$7,$19
+	lda $7,-8($7)
+	bis $1,$19,$19
+	mov $2,$1
+	stq $19,-8($6)
+	lda $6,-8($6)
+	bge $18,$backward_loop
+
+$backward_tail:
+	and $16,7,$1
+	bne $1,$partial_low
+	ret $31,($26),1
+
 	.end memmove
 	EXPORT_SYMBOL(memmove)
