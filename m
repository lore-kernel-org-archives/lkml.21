Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829965;
	b=qUg6ebTP2vLUwoTKjUnsK/NX+an5Tcr51StvOqy/+B8sMjuI/oineunFlghAPCiWYunC
	 x0dOB2+SvPgohuiwQgEmVV1txJhAdY2hxbj9outUX5AClLg2mSRXTduEFgQlCGvVeXcKX
	 M94FRSqdvJP0q8KySC+L4cD5bbWbgnCxr8myKmpu+zAP/CEk5vy5WFjv0B/kCfweH4FlI
	 bri6OPdRox0WbnSyu+A0fzg8oiQxdo/zk1R1YsG3mq96cDvIDFz52DRKb+8bhHE82rNcw
	 BKZ+WsqZ0Zn6V3XvBCbe+wIojb42lc/C16KNmyIMHmDTqWpirYNWMi5rijL1obF55Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829965;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=WZHNrDFmeFV9+kMoFdADcYwvEAHRZD62SledOsvTAao=;
	b=LBQGy9yZAk31MfMV4bsyY4ze6iK3CpBeTKQEkwKDS/cdfRH8oI5ZxZurR+PzbeFfF+Mf
	 7b6Gj+tOpeno7G6zVPQwgvqZjNlV2DY5P0i/BhBiPtNZGgRzmOrOmoHIoAokw8f2Xi0TJ
	 gukQ2PR+epvVOF3R5zWSn7WgKo5rUnldkXatgMH9TBRUdJ81+zjI+jNnLNy81q+rWehwh
	 XpPMOlzqGB6uKBozUgHkOkJ0FbXi81VpaniRBw0pWWpdugnnSpptR7suDLoGSphiLC3k8
	 wsEg7h4DkdE1c0JzpSI4Hvn0Qpb0yIfs38k8oEKGzYss/K+ftfaZGj6j2Q/KHykUVMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE9F606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE9F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S16;
	Mon, 21 Dec 2026 13:12:42 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] irqchip/bcm2836: use wmb() instead of smp_wmb() before
 writel_relaxed() IPI send
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992659.3852368.15714944206299442250@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S16
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF4xCF4rZrWDWFW5Kr17KFg_yoW8GrykpF
	48ArW2vr48tw1DJw1fAa18Zay3K3Z5K3y3K3yxt342qrZ8JrWkCFs7CFZ3Xr1kGw47Cw13
	CF4rZrykW3WDArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_wmb()` with `wmb()` before `writel_relaxed()` in `bcm2836_arm_irqchip_ipi_send_mask()` (`drivers/irqchip/irq-bcm2836.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/irqchip/irq-bcm2836.c:191`

```c
	void __iomem *mailbox0_base = intc.base + LOCAL_MAILBOX0_SET0;

	/*
	 * Ensure that stores to normal memory are visible to the
	 * other CPUs before issuing the IPI.
	 */
	smp_wmb();

	for_each_cpu(cpu, mask)
		writel_relaxed(BIT(d->hwirq), mailbox0_base + 16 * cpu);
}

static struct irq_chip bcm2836_arm_irqchip_ipi = {
```

Analysis:
RAM-to-MMIO barrier defect in `drivers/irqchip/irq-bcm2836.c:191` (`smp_wmb()` before `writel_relaxed()`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/irqchip/irq-bcm2836.c b/drivers/irqchip/irq-bcm2836.c
--- a/drivers/irqchip/irq-bcm2836.c
+++ b/drivers/irqchip/irq-bcm2836.c
@@ -188,7 +188,7 @@
 	 * Ensure that stores to normal memory are visible to the
 	 * other CPUs before issuing the IPI.
 	 */
-	smp_wmb();
+	wmb();
 
 	for_each_cpu(cpu, mask)
 		writel_relaxed(BIT(d->hwirq), mailbox0_base + 16 * cpu);

