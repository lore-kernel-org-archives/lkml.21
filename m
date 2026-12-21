Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847682;
	b=lq8DXGifrrKRjV9lsF3ld3wLhktgMtyktVN/ycQaLnWQ7eK+bEkcboItvLIYZcAI42Rk
	 u1spj4ZhIH51MYg1YCk0G6dFn93EEca7zT2wYjEN3hVSGjgpMHfRApeK+AhhrBYaPbZ+c
	 A8oFnYWXayRXC6dmYqoYgRhjbCxycHLXN9XjWe/RUMIZbjp3yLc7+1iLFRWlm4L2GRvwd
	 /CuwdsMyGPdHmTfvfyu4xOa5OUXY1scsM08tkO65KDs5zitP/bA1OHObP2iLwJY8f/0Mg
	 WiunkJ0CYCh/Y2iGjIZTGBglLOnAf5z/KbGr88J2HNJqPDU8noyJi3I58xV3D+DNsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847682;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ypMwQpEsIK2qwXXCr/Vx6Wk4XtQoAHp4txdqb0lQtKE=;
	b=S58gONLM34uartW3I+KuEFy7EzYh9/aQL5bDGYU2XyDNSJIeHIDthWfK7OOhOoET2596
	 l02Ntr94qJ0YQqbdfyxywstr+wNF+sD57HxlytDK6dfzZ8bEqM42WZbw3AuN9C5RonWH0
	 IzKDSDYvIIVcua5l9giEpO5LPYI9FWssopGbsHd7docq9UlSVBXZJxjBYe6utqUeqJ7o3
	 xa/4l9thWkxmNNPH6zK7//hbUyrwcX9FyQAJ+b/HRMIYslKnnHm1Vopa80k3qGKEmEjYN
	 Zxqhp4eRfvQhbtr8w1XGXmqrqtgPi0El/EhkraGFHI9QyJeA1F8dRSOU3Kpx/AW+SmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CA6606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CA6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S5;
	Mon, 21 Dec 2026 18:07:51 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/dbell: add "memory" clobber to ppc_msgsync()
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542786.438758.13907689221729560639@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S5
X-Coremail-Antispam: 1UD129KBjvdXoWrtw45uw1rtrWDWr1DtF48Xrb_yoWDGrgEka
	1Iya1kCws7WF48ZrnrA3WfGFyj93yxJrZ8Kr4Iqw42yF9xZryxAa1xJ3WxZw1jkw1Ivrs3
	Ga4FqrWDCaySkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb9xYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r1rM28IrcIa0xkI8VCY1x0267AKxVW8JVW5JwA2ocxC64kIII0Yj41l84x0c7CE
	w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6x
	kF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2
	z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIY
	CTnIWIevJa73UjIFyTuYvjxUyTanDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

ppc_msgsync() emits PPC_MSGSYNC followed by lwsync after taking a
doorbell message interrupt, but omits a "memory" clobber. Unlike
__lwsync() in arch/powerpc/include/asm/barrier.h, the compiler is free
to reorder non-volatile loads and stores across ppc_msgsync().

Add "memory" to the clobber list.

Not build- or runtime-tested on PowerPC hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/powerpc/include/asm/dbell.h b/arch/powerpc/include/asm/dbell.h
--- a/arch/powerpc/include/asm/dbell.h
+++ b/arch/powerpc/include/asm/dbell.h
@@ -45,7 +45,8 @@
 {
 	/* sync is not required when taking messages from the same core */
 	__asm__ __volatile__ (ASM_FTR_IFSET(PPC_MSGSYNC " ; lwsync", "", %0)
-				: : "i" (CPU_FTR_HVMODE|CPU_FTR_ARCH_300));
+				: : "i" (CPU_FTR_HVMODE|CPU_FTR_ARCH_300)
+				: "memory");
 }
 
 static inline void _ppc_msgclr(u32 msg)

