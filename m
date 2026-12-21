Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853826;
	b=VE1JLR4Lu1bNA+LW6IPI14vL9dZQs74aRJXxyB4//jstp/D6ZDR+mKVbsV+PstQvCg2d
	 LUTpOGTQYWXgHau7t1rC2cD6dsfSmVVPW8zGMqiKEVPk0KRNKrHYxlR5RsAonCjgfLJNG
	 oJ8Cgyqedz8i9SJI4XxyKNbHI+G0J8OCUc8u+PoNA910U/xatsguV1PG/s4iyCaUMlPdn
	 jG6yNFuvgj3GRtGq4ANUXaLJHhoa4t4lvQ+2jd9xEmDqH7vVekSLvq9J6pMWb7LDrHlEi
	 43Zdlprl9WSUuJaoHEgpcldbc+OD4svx1lZufu5E2uYDS7RFljmfKl0Ld2UudaJFpJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853826;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=v/hyYCRC8yrGC5Kr4G03/ordJJDf4ziIjve4bNeXG28=;
	b=VyFmWRRbV3+3na1kdHb3LQDnlfmC1DdYComGdsAxjvmSpBOCa3TsBBVlkKzigB2rZecG
	 i8zIdNtrfEY+AUA7p1mRkgFJou6mZPA70iCAWVPnkt7vwAjEHeL1hZeio7sBOi5Xsb0Q/
	 qtrJXXwln0GqXNwRQVCCGO3Y8Gl9fOw9XZMe8z5nA8dnZjg9/EcSkgSdxl4TKVm1j8LUO
	 WVcPoJnIe2S93V46phUnz2BIAZXCXUKt4ABl2VQmUhscdwwpq6aQOxw4vcohT+0cwheW9
	 s9asesW1t3cKW3uzTpNTewldl8gdrTw3hvoOo07iQ7bO3BKDotFm7xa44bIgrLgYW6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD7E606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD7E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowADHU19nEilrw+OSAA--.5973S4;
	Mon, 21 Dec 2026 19:50:04 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] x86/mwait: add "memory" clobber to __sti_mwait()
Date: Mon, 21 Dec 2026 11:33:28 -0000
Message-ID: <179785280886.659214.7769099653982198428@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowADHU19nEilrw+OSAA--.5973S4
X-Coremail-Antispam: 1UD129KBjvdXoWrKw17Aw17WF1ktw17Zr1UWrg_yoW3trb_ua
	4xG39rur1rX3yfGw17JF4Fkr9rC3yxXFWkW34SkF4SyFyjqa1UGayIq3y7ArW2kw15JrZr
	ZF4Yqr4UAw1UCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb9xYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r15M28IrcIa0xkI8VCY1x0267AKxVWUCVW8JwA2ocxC64kIII0Yj41l84x0c7CE
	w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6x
	kF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2
	z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIY
	CTnIWIevJa73UjIFyTuYvjxUgiihDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

__sti_mwait() enables interrupts and enters mwait without a "memory"
clobber (unlike native_safe_halt() in irqflags.h). Current callers
immediately follow with raw_local_irq_disable(), so this is primarily
an API-hardening fix matching sibling interrupt-enabling helpers.

Not build- or runtime-tested on hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/x86/include/asm/mwait.h b/arch/x86/include/asm/mwait.h
--- a/arch/x86/include/asm/mwait.h
+++ b/arch/x86/include/asm/mwait.h
@@ -93,7 +93,7 @@
 static __always_inline void __sti_mwait(u32 eax, u32 ecx)
 {
 
-	asm volatile("sti; mwait" :: "a" (eax), "c" (ecx));
+	asm volatile("sti; mwait" :: "a" (eax), "c" (ecx) : "memory");
 }
 
 /*

