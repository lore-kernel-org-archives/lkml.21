Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847682;
	b=ag5JMQklGUWC3myhiBTDbu6ZIif36FUAHOf9IdHO+BQy9FZOWKpopcX1AABZtbMYpGPA
	 UR+Td85M4lXCjbs6zbk4oRYjv3KtFqELDB3NChu5PaBIhz2RteyWFfxGl5bl7lthovGRX
	 S8jbTl1LtMPPhX8kvhOmzgAhEoh9KdHtAPDjEtCNA/zC9kBN2FCwkT4/Su/PgIEo58Z0L
	 iRWMS9YXcoWNJIdtwUaaJ0SADKWMjWQxCvlZhG+zcUGqa8DVocZErm/9tG7YBfBJ9Y5LF
	 cGcSpdv4zL7joENz92U/g9hluKaG6Jh7FK5R87bBdjVcIT0NUczi+Ips3mJ57yNEG9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847682;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=bYJgonK6icbsw9vpmpCSihuEBqlaKY9lHjgOgijIhE0=;
	b=p1N0HxUDxbHWFyySYP3azds9QmhqASeqxD8+3Ziy74XvFmbQtnKJ8D17xI3VAV8wSPlI
	 laQKpxR+RqYBGffpnUvE/rp+gbzPWkR39ay1tOoAwIZ0HHTdSgoVPcLQb10M9IoZtHCdP
	 u9F++kvOgTXEhkvQyLuPIRNeHuh3wL9xvfRKtQNUR2PgBFLdy+e46Y9AGDAEZQg1Os1Z3
	 BAeroi/ePxWUBHCojKbCT6ryMnLc5PQx5lnO8aVyqg9vGTj2EBARbHw0z5MhjqpetlxQq
	 Rs8F9+XKqJIIZnaBS/LnRXLjzPkENSaz9q0yHICP5zNOll/O+1skBw2w24ZoW8WvIhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499CE606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499CE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S4;
	Mon, 21 Dec 2026 18:07:48 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/boot: add "memory" clobber to MMIO helpers in io.h
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542786.438758.15642953234060751385@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S4
X-Coremail-Antispam: 1UD129KBjvJXoWxCF1DKFWkCr4kJFyfWryDJrb_yoW5Ar4kpr
	WxK397Ka1v9rnrXF9rtr45ZFyrK3W7JrykXFs3uw4kuF1UXr18ZryIyF4Ykrs8Jr1rZayq
	yFWfC34rAFsxXaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxV
	Aaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCj
	c4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4
	CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1x
	MIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF
	4lIxAIcVC2z280aVAFwI0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUv
	cSsGvfC2KfnxnUUI43ZEXa7IU5vNtDUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

The in_*() and out_*() MMIO helpers in arch/powerpc/boot/io.h execute
hardware ordering instructions (twi/isync or sync), but omit "memory"
from their inline assembly clobber lists. Without "memory", the compiler
may reorder non-volatile memory accesses (such as DMA descriptor updates
or ring buffers) across MMIO reads and writes.

The kernel counterpart DEF_MMIO_IN_*/DEF_MMIO_OUT_* macros in
arch/powerpc/include/asm/io.h, as well as sync()/eieio()/barrier() at
the bottom of arch/powerpc/boot/io.h, already include "memory". Add it
to all ten helpers to match.

Not build- or runtime-tested on PowerPC hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/powerpc/boot/io.h b/arch/powerpc/boot/io.h
--- a/arch/powerpc/boot/io.h
+++ b/arch/powerpc/boot/io.h
@@ -14,14 +14,14 @@
 	int ret;
 
 	__asm__ __volatile__("lbz%U1%X1 %0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "m" (*addr));
+			     : "=r" (ret) : "m" (*addr) : "memory");
 	return ret;
 }
 
 static inline void out_8(volatile unsigned char *addr, int val)
 {
 	__asm__ __volatile__("stb%U0%X0 %1,%0; sync"
-			     : "=m" (*addr) : "r" (val));
+			     : "=m" (*addr) : "r" (val) : "memory");
 }
 
 static inline unsigned in_le16(const volatile u16 *addr)
@@ -29,7 +29,7 @@
 	unsigned ret;
 
 	__asm__ __volatile__("lhbrx %0,0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "r" (addr), "m" (*addr));
+			     : "=r" (ret) : "r" (addr), "m" (*addr) : "memory");
 
 	return ret;
 }
@@ -39,20 +39,20 @@
 	unsigned ret;
 
 	__asm__ __volatile__("lhz%U1%X1 %0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "m" (*addr));
+			     : "=r" (ret) : "m" (*addr) : "memory");
 	return ret;
 }
 
 static inline void out_le16(volatile u16 *addr, int val)
 {
 	__asm__ __volatile__("sthbrx %1,0,%2; sync" : "=m" (*addr)
-			     : "r" (val), "r" (addr));
+			     : "r" (val), "r" (addr) : "memory");
 }
 
 static inline void out_be16(volatile u16 *addr, int val)
 {
 	__asm__ __volatile__("sth%U0%X0 %1,%0; sync"
-			     : "=m" (*addr) : "r" (val));
+			     : "=m" (*addr) : "r" (val) : "memory");
 }
 
 static inline unsigned in_le32(const volatile unsigned *addr)
@@ -60,7 +60,7 @@
 	unsigned ret;
 
 	__asm__ __volatile__("lwbrx %0,0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "r" (addr), "m" (*addr));
+			     : "=r" (ret) : "r" (addr), "m" (*addr) : "memory");
 	return ret;
 }
 
@@ -69,20 +69,20 @@
 	unsigned ret;
 
 	__asm__ __volatile__("lwz%U1%X1 %0,%1; twi 0,%0,0; isync"
-			     : "=r" (ret) : "m" (*addr));
+			     : "=r" (ret) : "m" (*addr) : "memory");
 	return ret;
 }
 
 static inline void out_le32(volatile unsigned *addr, int val)
 {
 	__asm__ __volatile__("stwbrx %1,0,%2; sync" : "=m" (*addr)
-			     : "r" (val), "r" (addr));
+			     : "r" (val), "r" (addr) : "memory");
 }
 
 static inline void out_be32(volatile unsigned *addr, int val)
 {
 	__asm__ __volatile__("stw%U0%X0 %1,%0; sync"
-			     : "=m" (*addr) : "r" (val));
+			     : "=m" (*addr) : "r" (val) : "memory");
 }
 
 static inline void sync(void)

