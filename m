Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818171;
	b=KYasAxVwnkxe7P1OD+LhaaDd1JNNRh1jsOScuh/uScctNveOqfeGUCz0LeEXUq8C5hFy
	 sIZ7w5oIzWhPGD53flEAjO3xqIJFc8huAtixkiH/LubCoITKsjn37xWsfGuRT7IxLbTf2
	 yYlw6CQ+05XLPhCInxPV4dM/GUmz7lZRfSbhB9UzZaDCzUWlOf8dsH/ewUQHwh79Qu30U
	 L5CNpsp6LFpCbt4u0cyodnRxlon5mzMfkwRL0c+dxWfPsMVwuznPA9V6BOe/CT8iHUDgv
	 d5t4EZ+lvfjYCUSsWtsZiZfln5mHXoP2skSkNtCPSyHE75b/yOoGlMI/s4CHP9jX/+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818171;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=tR2eo2TAgYC1cjpPgEBt3FiCZ/obJdelGfRXfY6vYZM=;
	b=W8iw3enl3nTiLzyyYdR/dLFZMrAypR8ivQFBbd5RI9I4deuQGpHR3ShosZgc+aFbsYnT
	 ditwWiyJ84F/vkuSjBcoVfhv7KS8WWnVNXU6aPQuHjmXLAiOUPAIGZ6HTfWXP7SNCJrBE
	 ey7A0XsHIsH2qmC07sDlMEEElHqO3AXi2dXlK0EuiC4w0fZxNQWkf6oFkD/VQwXKtxBjz
	 pb07HJqqDXrc6NcuE1XGZN+XxXTOSpbzCJ6rGSAgDTqYeaVqWdDDz4ufvt71HHBHI/c6g
	 OKx2E7hRouX4j7xEfNbLw5obvq1FwQAtP8oL/4UPttpS0TlnXhl8rUFxKANVejXSezg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2248C606A6AB
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2248C606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S12;
	Fri, 01 Jan 2027 23:42:48 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: mcgrof@kernel.org
Cc: linux-kernel@vger.kernel.org
Subject:
 [PATCH] umh: add smp_mb() after up_write() in __usermodehelper_disable()
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814723.715276.17253271407177180673@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S12
X-Coremail-Antispam: 1UD129KBjvJXoW7ZryxXr1xAF1DGF45AF4UCFg_yoW8ZF4fpr
	W2qrWftr4jqa4qva4kJ3W2ga4rX3yUJa43ZF1vgrZ5Aw45Crn7ZFyrta4rWFWUGw4fKr1a
	qrsYvr1xur1kGa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
	vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj
	6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4
	AK67AK6ryrMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bo
	IDcUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In __usermodehelper_disable(), usermodehelper_disabled = depth is
written under umhelper_sem, up_write(&umhelper_sem) releases the rwsem,
and wait_event_timeout() checks atomic_read(&running_helpers) == 0 first
on the fast path without entering prepare_to_wait_event().
call_usermodehelper_exec() does not acquire umhelper_sem; it runs
atomic_inc(&running_helpers); smp_mb__after_atomic(); and reads
usermodehelper_disabled in helper_lock().

x86-64 is unaffected because up_write() executes LOCK XADD (a full
barrier). On ARM64, RISC-V, and PowerPC, __up_write() uses
atomic_long_fetch_add_release(), which only provides release ordering
and lets the fast-path load of running_helpers reorder ahead of the
store to usermodehelper_disabled. A concurrent
call_usermodehelper_exec() can then launch a new helper after
__usermodehelper_disable() has returned 0.

Use WRITE_ONCE() for usermodehelper_disabled and add smp_mb()
immediately after up_write(&umhelper_sem) to pair with helper_lock()'s
smp_mb__after_atomic().

Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb and checked under an
AArch64 ordering model (before: disable reads running_helpers==0 while
helper_lock() reads disabled==0; after: prevented). Not run on
ARM64/RISC-V hardware.
diff --git a/kernel/umh.c b/kernel/umh.c
index 512dc01..cab6a8d 100644
--- a/kernel/umh.c
+++ b/kernel/umh.c
@@ -296,8 +296,13 @@ int __usermodehelper_disable(enum umh_disable_depth depth)
 		return -EINVAL;
 
 	down_write(&umhelper_sem);
-	usermodehelper_disabled = depth;
+	WRITE_ONCE(usermodehelper_disabled, depth);
 	up_write(&umhelper_sem);
+	/*
+	 * Order usermodehelper_disabled store before running_helpers fast-path load;
+	 * pairs with smp_mb__after_atomic() in helper_lock().
+	 */
+	smp_mb();
 
 	/*
 	 * From now on call_usermodehelper_exec() won't start any new

