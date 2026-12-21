Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847684;
	b=kgNaD8ZzAURfteZL8f4kxDhJfby7ppdK1NlroAgyMoD9Fq4ksjFMJDI+gE5uvW0n28JD
	 rYUuudd+Qd8uCXW3rl7S2S7mlIkxIaUsk6eoi59dzMGG4HOWd5htFW+a0qRg5N9dMqLJa
	 GPey8cxFCr6rIApTkVW05Jt3EIxH+iqTwN/gRiFwS1fPmfwkfbVe5Yn3k3vR6p6Qd29os
	 jaEn76I68QIfPhvjkn35nZsWRQaZ+OnJp8x31JnAAe2j0OkUv36ix2X68g3yWQRpFjbeK
	 iChAZcgPg3dPtWXdJrkRE5BQDyEWQptcR5tEDmR9rDUeQay05cN6osQqz0SyBf1C66A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847684;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qnXQYZehq/InkegJLZwqtViLRYt2TEzyqssqstmpvSI=;
	b=caSVnEptz3QVG9kwJgUyEY/wpVMTQvLxeSNzNlCYLvc+wH4hyuyMbGQ5DF64w4tBi56+
	 R5PQHLei6fl2ikHrl+Lnl8rzUzXm6TLth88tbSFQc6MFaQKqjHU+TgbpE5bO08dKNflIx
	 VH7Rg2TuNIdCvpH33Mgp5LM0AHPwcw109DjCl2RjmkTCQ/6ucyBnMvKRqVKyce/ZVLElY
	 V/uN+jgX64UMaQr4KBdT5asRHfJ91lPiP+U7FZBBWHKMKLpq8Raf+m7IeqKWybr6CoPWg
	 V10P0RpnR5sSAiP2wr1ci18jUa2qHdQlgTduTg24EXJrJsYBbx3T0zu84/8cqkb+k3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FFA606A6A4
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FFA606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowABHDe1v+ihrwWN9AA--.53655S6;
	Mon, 21 Dec 2026 18:07:54 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/code-patching: add "memory" clobber to cache-sync asm
Date: Mon, 21 Dec 2026 09:30:27 -0000
Message-ID: <179784542787.438758.5085458909128796548@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:qwCowABHDe1v+ihrwWN9AA--.53655S6
X-Coremail-Antispam: 1UD129KBjvdXoW7Xw15Kr1UCF4DuryxGw17Jrb_yoWfuFg_Ga
	10ka4vkr9rKrWxZayDtF1UGrs2v3y7Zw4j9rn2q3W7Awn0qr1DZr4aqFnrZF1DtryxGFZ8
	AF95Xrs0y3W0kjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbB8YjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW8JVW5JwA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv
	7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x
	0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWw
	C2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_
	JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4U
	JbIYCTnIWIevJa73UjIFyTuYvjxUyTKuDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

__patch_mem() emits "dcbst; sync; icbi; sync; isync" without a "memory"
clobber (unlike mb() on the error path right below it). Add "memory" and
explicit volatile so the compiler cannot reorder surrounding memory
operations across the instruction-cache synchronization sequence.

Not build- or runtime-tested on PowerPC hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/powerpc/lib/code-patching.c b/arch/powerpc/lib/code-patching.c
--- a/arch/powerpc/lib/code-patching.c
+++ b/arch/powerpc/lib/code-patching.c
@@ -31,8 +31,8 @@
 		__put_kernel_nofault(patch_addr, &val, u64, failed);
 	}
 
-	asm ("dcbst 0, %0; sync; icbi 0,%1; sync; isync" :: "r" (patch_addr),
-							    "r" (exec_addr));
+	asm volatile ("dcbst 0, %0; sync; icbi 0,%1; sync; isync"
+		      :: "r" (patch_addr), "r" (exec_addr) : "memory");
 
 	return 0;
 

