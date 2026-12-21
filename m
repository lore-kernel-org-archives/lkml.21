Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847679;
	b=cuOz0QbT5ny21dxRw5vIG3Su40WjNffU3qOqSYXx8f+TWrv2v+PgHIKTBaDRssjfmAcR
	 xRO/SeuLypO5KYgTAB6kpT15PJxpysoxKiM+oV6oKjyNEsxIk4RoEK2iLSWGuOzl4ilvi
	 OiyTjY30qLHxGELDJI3YDq8eFaleecnu3/tERH4HL1uFFKV0p/To+nMd1Up9MRfYMsnbP
	 oxyiNjyEe1ZRp74AkGhZN16NPeQXdXRYtSpc38E8a/5aD2pmIZIDjvO1RlOrmBEcWoXUP
	 WFWYX/JvJ2PIBrIUlwnl9P1V5Bqkx7Blay89pYkOOWyH7e54VOGo9Gwp65eogMU6Hgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847679;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=SUspEoEUr5bi/K/y9o/kvMy9BFY2sjkgnVKdTxPlT7M=;
	b=VV36/6MAsNZ/A6XGik2hBn1SnAX+cNV0IkJLQyMus8E2c0wETRlydimuAvHBNzFlR0Pq
	 KeSCJgnyOfds90Wz7eOpZsIK/RX31uLUP675t4+Yufu/Vol7wEFbptr+1RDEa76GZsid/
	 MCFbn2x+VW4SKT0YumlQWK5GCyokSn2P1Xc961U7CITZkLpWaR+nHeUJ96/b1d4c31QTq
	 u2MHgs/jlHzJtIy8ZMjocB33IHPXbiiNfUE9LTk8aWdDj6WbfhAISYQl09Z2q6jhqpUz/
	 PweNa0at9/lpq32HlbGSG0Yn2p+jRXSbu0Itv34K5lHk2/3uprVFv/KPPlw8eqduiWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FEC606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FEC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S7;
	Mon, 21 Dec 2026 18:07:56 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Max Filippov <jcmvbkbc@gmail.com>, Chris Zankel <chris@zankel.net>
Cc: linux-kernel@vger.kernel.org
Subject:
 [PATCH] xtensa: add "memory" clobber to write_dtlb_entry()/write_itlb_entry()
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542787.438758.1801734325778820647@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S7
X-Coremail-Antispam: 1UD129KBjvJXoW7GFW5Kr1DGrWfKFy7Jr1rtFb_yoW8JryUpF
	WkGrs7Krna9wn7AryktFy7WFy3ua4fG343t39xur98WFnxJ347tFsxGw1xtF9rG395GF1x
	CFW2gr98XF17AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4l
	Yx0Ex4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXV
	WUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Gr1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IU5aeHJUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

write_dtlb_entry() and write_itlb_entry() issue wdtlb+dsync and
witlb+isync without a "memory" clobber, allowing the compiler to reorder
page-table or virtual-memory accesses across TLB entry installation.

Add "memory" to both inline assembly clobber lists. (Note: the sibling
invalidate_*tlb_entry*() and set_*_register() helpers in the same file
also omit "memory" and may warrant a similar review.)

Not build- or runtime-tested on Xtensa hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/xtensa/include/asm/tlbflush.h b/arch/xtensa/include/asm/tlbflush.h
--- a/arch/xtensa/include/asm/tlbflush.h
+++ b/arch/xtensa/include/asm/tlbflush.h
@@ -130,13 +130,13 @@
 static inline void write_dtlb_entry (pte_t entry, int way)
 {
 	__asm__ __volatile__("wdtlb  %1, %0; dsync\n\t"
-			     : : "r" (way), "r" (entry) );
+			     : : "r" (way), "r" (entry) : "memory");
 }
 
 static inline void write_itlb_entry (pte_t entry, int way)
 {
 	__asm__ __volatile__("witlb  %1, %0; isync\n\t"
-	                     : : "r" (way), "r" (entry) );
+	                     : : "r" (way), "r" (entry) : "memory");
 }
 
 static inline void invalidate_page_directory (void)

