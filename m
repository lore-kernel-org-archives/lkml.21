Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853809;
	b=HfMzQsk46H4V5rLA+g2cgrs0My77Z27nzu8B3iNBwvDtZYVe3+ZhsQzLGGI2LUlS7zgK
	 TIoD1o/xNe67z7Xd9pu2wtn6uNd5p3yiOD54A2/Kv5uHRwexBG9b/63lvamRMgsCyP6Ea
	 tTUfL0/j22jcGmZ7/9ILTAquoesxfA3hNXwJCx+Y1givKIWTV1r5EXwppnRxxjtKJ9fvu
	 5FjGVoGxyEvoyVUK4vxcDZiRaSSq5brXC/q6M/o7pf6Ppo2uoD08Qmc5TTEHfBOw7kBVi
	 2jV7ESfDgcT5yE+7MVW7nlsnGBB1sdiWXvnHM8VhXKNFTNAl6cmlgBxY/YfPVaJA5Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853809;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=CvJvwmIWJaeEns9hHr3/UhkxMB/kM1Gzd02NfIEbWEg=;
	b=nz6hpLJfg7AQyb2rBigqQ89Qk+sbOgDkE4g/JrG4SBDZswXwkH0baFHkN3dKB/H0ND/M
	 Kd++dn2O9z+aVWYGAkoZ/EpHkPaNcAHJYsBvMDgnCK1umjSHgFUhsgb+u3hnAtCKZpvyr
	 d6GtuCIvkiiieKsGQ0LiEQ0CT2e+N3dxuqXZQfd40rSdBqt56fBB5BUG14oKrYRx9rrDd
	 o7Q98THvOF2ZK9X7VF7jKz7qm9eIz4bIVtPW/8g2irg6VoYi9VwQB8jDLR721SIgiUyfp
	 y/ECAfw4UbA+wbnfFt8FtbTAbuLX6rZzB1QM2uRRYKmHqycrWmmYthzjI17lVf4/u2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAA4606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AAA4606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowADHU19nEilrw+OSAA--.5973S3;
	Mon, 21 Dec 2026 19:50:01 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Max Filippov <jcmvbkbc@gmail.com>, Chris Zankel <chris@zankel.net>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] xtensa: add "memory" clobber to set_rasid_register()
Date: Mon, 21 Dec 2026 11:33:28 -0000
Message-ID: <179785280885.659214.17428935625850449955@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowADHU19nEilrw+OSAA--.5973S3
X-Coremail-Antispam: 1UD129KBjvdXoW7JFyUKryxJFyrKw45Ww17Jrb_yoWfCFb_u3
	WxA3ykWwn3Gw4fuw4kA3Z8Xry0v34ktrZ3Was7Xw4fA34qqr4xJw1ftanrAr1jgr4fArn7
	WFyUX3y3CFZrCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbqAYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r18M28IrcIa0xkI8VCY1x0267AKxVWUXVWUCwA2ocxC64kIII0Yj41l84x0c7CE
	w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6x
	kF7I0E14v26r1j6r4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2
	z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4
	vE14v_Gw4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr
	0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxU
	qivKDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

set_rasid_register() writes the RASID special register and executes
isync without a "memory" clobber. Because activate_context() and
switch_mm() rely on it when changing address-space IDs, add "memory"
so the compiler cannot reorder memory accesses across the ASID switch.

Not build- or runtime-tested on Xtensa hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/xtensa/include/asm/mmu_context.h b/arch/xtensa/include/asm/mmu_context.h
--- a/arch/xtensa/include/asm/mmu_context.h
+++ b/arch/xtensa/include/asm/mmu_context.h
@@ -57,7 +57,7 @@
 static inline void set_rasid_register (unsigned long val)
 {
 	__asm__ __volatile__ (" wsr %0, rasid\n\t"
-			      " isync\n" : : "a" (val));
+			      " isync\n" : : "a" (val) : "memory");
 }
 
 static inline unsigned long get_rasid_register (void)

