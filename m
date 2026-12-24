Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137980;
	b=K1A/mwTNv6LVZAd2k8pXUCF888hNmH/yev1uKaE1iYDg7Pj+K08nRG2QTB3RVUZlDXlS
	 LdNJk4fPt55P3Vlo8v1Q9xCA65fQUKqBeVqreE3Gnpu5QFQ8RuW9cNo+mOABtqkbPA6g9
	 bTZpTTiMDzLSoD8P+4XoX9Q8DV+UEVo+lR0KQcN8qwgwQ1LLJ2X3I0D2PtBKz0TLxDAI7
	 eJvMSvuI73Y3TGwNpoeYx1hqZv5LcxtiDVxysrulSdmYBoWqgDfqYYNkRj1Ebpnpj0zWa
	 sa/mkgABM6IEvac4lpgycnAdAPXh4o3vWAQLv3vQx7Et8lRXTCgVgSohorl6YoeRnzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137980;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=IgknRn4mUwuirLcHSAIeEm0vAyBmmTBNxbN8jy3lunM=;
	b=HvyX8EMp7gnQ6lui+UwGod1WUlKWsbbaYX5nrusTu6XTjJxGbULIJrHLfjjkRk9E1lvF
	 Oj39TnqXGPaaAEt8POHRfeBsB/FEn+loSh8Rtj3fByLbRqk2vG6WcIiFBkEmWTV9ayuhD
	 I6AKVFERnR9f0dEP+o+Yu0PrOp8lk71gc7vdzZIQFkIlW/jEib4r/0SLK9D/RhvWn2rHN
	 CXb2tv7M4jTzKCUs+L2g7hGxndHj8kYhy4HN+tkDq2dsa/PtWhcjxCWhlzMWAhM4KIfMm
	 fKED/CL/GmO+fq1BiarD1thEzTWuimrAj5gz3JsB9kO0ugqS3P8PSf8F5T9Lj4pHtRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TCb5p65J;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758F1606A321
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758F1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TCb5p65J
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2CA1F4E41A97;
	Thu, 24 Dec 2026 18:46:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EBDCD608A0;
	Thu, 24 Dec 2026 18:46:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C7D31155015C;
	Thu, 24 Dec 2026 19:46:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798137973; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IgknRn4mUwuirLcHSAIeEm0vAyBmmTBNxbN8jy3lunM=;
	b=TCb5p65JdsxuIjqYRyhmeyB4V8m4j1YkMXmALOJ4gEpcPcQj5+SLu9ZeLVW/CJl5vF2QNB
	C2PdznpWeSbRqmGH6km9ySrWZAsbuXHRIGgz3ZVFLAM3+HnIPA1pQyOJXLGFnZiUMQaTz8
	HBhIar4wuH8Rzbw9Obf3ER6OGCeiwVQzRa3SPhQqMB1QlHe1XWR9iADo3p8LEM2n7yR8n6
	DxzweemIcXuzg83jcx0NomVkL4BTW+bHRsis5XNpTav5uxTQywogv+Ykpsj/PY+ZV9vXN3
	Vwflin/zHBAsLqdRlEHEQIkd+wxRUhtu8WDT5CeZ4Z4e28zLppNIsMM6BUa4GA==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:33 +0100
Subject: [PATCH v2 03/33] MIPS: sysrq: make show_lock a raw spinlock
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-rt-mips-preempt-rt-v2-3-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

show_lock serialises the TLB dumps of sysrq_tlbdump_single(), which
runs on the other CPUs through smp_call_function(), in hard interrupt
context.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock.

The critical section can be considered long. I don't see any easy
solution avoiding the raw spinlock. Also note this is a debugging
feature only used by kernel developers.

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/sysrq.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/mips/kernel/sysrq.c b/arch/mips/kernel/sysrq.c
index 2e98049fe783..fc6f1534f4f3 100644
--- a/arch/mips/kernel/sysrq.c
+++ b/arch/mips/kernel/sysrq.c
@@ -18,13 +18,13 @@
  * Dump TLB entries on all CPUs.
  */
 
-static DEFINE_SPINLOCK(show_lock);
+static DEFINE_RAW_SPINLOCK(show_lock);
 
 static void sysrq_tlbdump_single(void *dummy)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&show_lock, flags);
+	raw_spin_lock_irqsave(&show_lock, flags);
 
 	pr_info("CPU%d:\n", smp_processor_id());
 	dump_tlb_regs();
@@ -32,7 +32,7 @@ static void sysrq_tlbdump_single(void *dummy)
 	dump_tlb_all();
 	pr_info("\n");
 
-	spin_unlock_irqrestore(&show_lock, flags);
+	raw_spin_unlock_irqrestore(&show_lock, flags);
 }
 
 #ifdef CONFIG_SMP

-- 
2.56.1

