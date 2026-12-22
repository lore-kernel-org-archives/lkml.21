Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908263;
	b=XDQ4cH8zlOUrMxn4wod/lln/33zo2lJRHgAqlZP57h07IILU6YGQpkTHAEc+UnjAz7nF
	 nYWrQHgeQTMaYtW2HyiZnyGB4jnLlO+lCd7yuQGeuzEl+eYVttSy1fz/sTl9WHt+BTNF4
	 ZcjQYETx+/hTClNONd8vQTc5MXIIML4rTXti8CNxR6VlYdclsiPM1ROzNCjc5bxWIFE6q
	 IHpRnxvvMW8dVvTgLlnZoeljDVi65rrzZPiAnj+K9J/Ck4ACM5XeHH6iACgDRIOAHcC2G
	 0UV9HdxVxbA+KgnWi0rJ2N6lo4TIUcjup/CH0IFyj/eSS7ucF0SHgaMuUq3gQULRSnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908263;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Dxz3Q4MpHF2/DFH10VsJfTn0/0S6v3K5sOrbfy5LtoM=;
	b=20k/6eTCQW5fInxH5sIgjmGLCyGbraFmKDiuyfvDoJvIUfZ3JoP/cHssQcSfyu2jvUUO
	 S4EpeIfz2s2i1xSJILyJc2A11F9FOe+2AR8hL+inJ6/c12382HPEEanHF3gB+ja7z8FFG
	 uZ1fjZDRNT1BN5jtTK4bSnrsUswE9EwqFNhGZdfed2MIscOiKrycCwIPdBPZSoa59n8+Y
	 WhKb8QVBVHhZme8WANwosIluCMt6ZkAejOVC0YMTcDNL3QVUCCXOXGjuUJv9B/2TCRtVK
	 8U9h6Cmp6mbWa9fDoudYBGu2rNReN11Q3KSr7UuucFpnyP/HALyv8c07aUhu8LTEi+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B231606A69B;
	Tue, 22 Dec 2026 02:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B231606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S9;
	Tue, 22 Dec 2026 10:57:36 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/msm/adreno: replace smp_mb__{before,after}_atomic() with smp_mb()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806012.1290947.4377342161022995082@otcaix.iscas.ac.cn>
In-Reply-To: <179782992658.3852368.11965616434980953511@otcaix.iscas.ac.cn>
References: <179782992658.3852368.11965616434980953511@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S9
X-Coremail-Antispam: 1UD129KBjvJXoWxAw1UKw47JFWUtry5Jw15CFg_yoW5XF1xpr
	4DGry0y3yIya1YgwsrK3W8Z3W5Ja15taykuryYg3Z8W3W5Kr45AF17Z3yUJryDWFZavr1x
	t3WkJrWDXF95AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnI
	WIevJa73UjIFyTuYvjxUg9jbDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

set_preempt_state() in both a5xx_preempt.c and a6xx_preempt.h wraps
atomic_set() with smp_mb__before_atomic() and smp_mb__after_atomic().
Because atomic_set() is not an atomic RMW operation, those barriers
provide no hardware ordering on weakly ordered architectures such as
arm64.

Replace both barriers with smp_mb() in a5xx_preempt.c and a6xx_preempt.h
to match the ordering described in the comments.

Found by static analysis and manual code review. Not triggered at
runtime and not tested on Adreno hardware.

Fixes: b1fc2839d2f9 ("drm/msm: Implement preemption for A5XX targets")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Update both a5xx_preempt.c and a6xx_preempt.h consistently.
- Add Fixes tag for A5XX, restore freedreno Cc, thread under v1.

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_preempt.c b/drivers/gpu/drm/msm/adreno/a5xx_preempt.c
index e4924b5e1..2a8327d2e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_preempt.c
@@ -25,15 +25,11 @@ static inline bool try_preempt_state(struct a5xx_gpu *a5xx_gpu,
 static inline void set_preempt_state(struct a5xx_gpu *gpu,
 		enum preempt_state new)
 {
-	/*
-	 * preempt_state may be read by other cores trying to trigger a
-	 * preemption or in the interrupt handler so barriers are needed
-	 * before...
-	 */
-	smp_mb__before_atomic();
+	/* Make earlier updates visible before changing preempt_state. */
+	smp_mb();
 	atomic_set(&gpu->preempt_state, new);
-	/* ... and after*/
-	smp_mb__after_atomic();
+	/* Order the state change before subsequent GPU accesses. */
+	smp_mb();
 }
 
 /* Write the most recent wptr for the given ring into the hardware */
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.h b/drivers/gpu/drm/msm/adreno/a6xx_preempt.h
index df36c945b..20088fd29 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.h
@@ -24,15 +24,11 @@ static inline bool try_preempt_state(struct a6xx_gpu *a6xx_gpu,
 static inline void set_preempt_state(struct a6xx_gpu *gpu,
 		enum a6xx_preempt_state new)
 {
-	/*
-	 * preempt_state may be read by other cores trying to trigger a
-	 * preemption or in the interrupt handler so barriers are needed
-	 * before...
-	 */
-	smp_mb__before_atomic();
+	/* Make earlier updates visible before changing preempt_state. */
+	smp_mb();
 	atomic_set(&gpu->preempt_state, new);
-	/* ... and after */
-	smp_mb__after_atomic();
+	/* Order the state change before subsequent GPU accesses. */
+	smp_mb();
 }
 
 /* Write the most recent wptr for the given ring into the hardware */

