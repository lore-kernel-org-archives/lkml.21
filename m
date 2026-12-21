Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829981;
	b=S5QyJLZW7zYO8E27iE3d+JzxQ6HlIofrEow6eVDqNKMItgTwRBzZXQPFXvhPtCtHdpZm
	 2UCFdWCJZmOSIg8OVM6EwdN2pD+S82x9mIl95BWw+9humBdSbVVaql/eET+29jDGV6pU+
	 erN3hkEGMg330vLr04enzjQmJwoANeQRBN+VJWFpHFCJ83gJN3RLrRG03TXe560Bz+Q2J
	 ckiQ6RnymmU2cBfpmv2eTud2TKlw7ue1hXAu1ZfhQJ5oAfBmxAVZFGk6PC7K45fTdNRm6
	 rkopy4NOs4nKa62dP9hvhSMfoH1bHi+hydLW8ctJ6S5M7AlY1n+rc00WasyExENirOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829981;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=N+acUeOo7HkucESgyh70vsBqO+3N8xe11Taw6BnLqgU=;
	b=V1SR9aHsvyAPq3hh56iin+DbWg3KZFVBTcG3l3Tk2DzpOkr2TzqoBxt/VX0Rq2Rs99tr
	 LRVwp3+4/XDQYXyboZC2GbgfdHHceol69bVB3b833Q38PU9YCXnq1pXZ08Dpw9eK2TIsx
	 Dh5McNY6N46Do5q7DOs00CYA/PICfbIkEgk7ejBs3VFUlheqEfYDwW81FkjGNa3EvSLHo
	 0RpjWBu/whcC11m3zv5iy1NskW91zn/45jSr9xpneIFT3GHG+jn5nsSNqsDAybLbNm4bv
	 nrr0E3uky36Uan1jIbCgU03B4u2ThKeBdaUq6Sh/Fl111vKGB//dXgdHkBNKuk9l2XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2C0606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S21;
	Mon, 21 Dec 2026 13:12:55 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, linux-kernel@vger.kernel.org
Subject: [PATCH] sched/core: add smp_mb() before wake_up_var(&pending->refs)
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992660.3852368.13599813462117143676@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S21
X-Coremail-Antispam: 1UD129KBjvJXoW7WrW3GFy7Cw43Jr1fWw4rXwb_yoW8WFWUpr
	s8tFy2kF98W3srtr4fKF1kWFWDu3yrJan3C3yvk3s3Cr17Ja1aqF18Kr1UXryvvrsak3ya
	qr17u342yas0vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmEb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E
	4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGV
	WUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_
	Ar0_tr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4U
	JVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IU56KuUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Insert `smp_mb()` after `refcount_dec_and_test(&pending->refs)` and before `wake_up_var(&pending->refs)` in `kernel/sched/core.c`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `kernel/sched/core.c:3105`

```c
			complete_all(&pending->done);
	}

	wait_for_completion(&pending->done);

	if (refcount_dec_and_test(&pending->refs))
		wake_up_var(&pending->refs); /* No UaF, just an address */

	/*
	 * Block the original owner of &pending until all subsequent callers
	 * have seen the completion and decremented the refcount
	 */
	wait_var_event(&my_pending.refs, !refcount_read(&my_pending.refs));
```

Analysis:
Store-Load missed-wakeup defect in `kernel/sched/core.c:3104-3105` (`refcount_dec_and_test()` directly before `wake_up_var()`).

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3101,8 +3101,10 @@
 
 	wait_for_completion(&pending->done);
 
-	if (refcount_dec_and_test(&pending->refs))
+	if (refcount_dec_and_test(&pending->refs)) {
+		smp_mb();
 		wake_up_var(&pending->refs); /* No UaF, just an address */
+	}
 
 	/*
 	 * Block the original owner of &pending until all subsequent callers

