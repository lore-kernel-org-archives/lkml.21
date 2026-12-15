Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312227;
	b=mwkIADUTuO0IuNRVHBo8hVBR+9xMejNfqOjMB3xDAjgNMg+IUqo+Adn+VWhP3J7lN/EL
	 MoKXdb4uCTUMeurJLIPlD06UiCn8bSZyiRbojILgD9AMmx5txR1vAMws9HFMzpBQS2epa
	 8aCrOa/46Ya9xNX4D2KzQK0r///B1v6irG6DtzfJsO+9DpG5lTpj3LovMP1yHTSWYB8K1
	 JFoIJLaVM+hB3d4uyBIFdzEPIobnlOtp0gX2Jix4KdW1Bl2va9A56PeoEWStKmt5+xD8t
	 QNnqpfcZMbCboCeF3dMHC84ok01YJZIIx7kObEqYoJAzigWrJIpA9A/OhOp9pFPgSyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JprgQ1QO6V/NOxu/i1wQZa9Ehc3uCVIccawO2y7RoW4=;
	b=g1qx+k83fXsGZ4QU7Rkka9yO97CjZRMveX9rdwsyhC+l+PB9f6ZZtp5I1DKXSqzjx6yW
	 0XPgqiz6u9JtCtNCO+WI6HOw7Tnhjdy/oqB01rvVUCm+J/tFWKdtzY1goLPczT64fp7GV
	 Rtu9RCV5wuFUI7SdmjPdBugKY+BA5RYEmpuBWwQ7XrZToA2gxYOL816sq3ybsAPSs/Ega
	 P3Dy6o6ONuP2UTqEIkwx1f2eVlTL6uCtuPO9XmtJprsn5KSgOlP3MgBxO94k2QHukBckv
	 NH8SupBmmnqIcMcwfgJgAdNqtvn4s4ANilEOJcXj25sQkE8qn05WG8a/VagNwHiJzZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=RgJYN8s7;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87532606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87532606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=RgJYN8s7
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so685797eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797312227; x=1797917027; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JprgQ1QO6V/NOxu/i1wQZa9Ehc3uCVIccawO2y7RoW4=;
        b=RgJYN8s7v2CxRcF2WN6ERhXfYgsahRUBxsh0wVVx/O0LSEcLpot66qmRri4GK3LMm3
         Eo7vRAucJtpzTFDMyVZIi83Po7jRgijtWGW73Fz20oKg/FlzC6sGGkL/sh+zVtkncaMZ
         idJhoDLsfvER9RedVr0fHyD9c3phwv43YUrABJG1xC8Wd/9yZ9NyBrtADhEB9MeHQR5U
         6wLCnVlJQDkp6pwI3wtYrJfLL+4X2CbajuFY3J/H9iQG7WRas4aY5bFVYaed4U5Qkc0q
         WWe9Ln22+j0I+6xzz2wmv60h6Cm46hIs2s9D5Py/y2ATz3vwL4nSxr1edeJje2pghr2f
         p9NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312227; x=1797917027;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JprgQ1QO6V/NOxu/i1wQZa9Ehc3uCVIccawO2y7RoW4=;
        b=Y/cxCQ53kozum1upd2BQDguvrCTwvmRSv9tO5bNW7JBWGPY42JWf/H10lYCkEEACqN
         SFVnrGN2UJhMqtZzCyKOEEoHp/ZSb3K0f/XYqGky8bnetJUsn/VZV5ZM4nFirfWBL1v+
         gWDXLxI1kbIWe70V4r4g//7n2xtjilBeSvJjkACyVTbgIFouxI0NtSMYPiVqaiJ1bq98
         s26mu6qXIiEaVhh3x6uNW4xZ02xqcQYTwcHaQY3OKWCEL9ALegr0mUtMQeIX4SFXqKTG
         k/ktXfOaUMhPAAxUmIrjUhtGxxUGNUwaqiB0l4N1iNYf6KY960XqYUP29ebJexZPi11H
         XeaQ==
X-Forwarded-Encrypted: i=1; AL+hErGnjQX3JjiQsLIDDPsBKToWcK4XAWXBF1W8CUFdjUNTFstqelwdoZhZxo90B5JeFqDRQ3nqcJH7krUZAQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF6IYfSFHWVS/f4v0GX+yR7mWmcDvy3BSkjvIRFuTexNGrfqjM
	gU65WY6t34kHOwM6pRhuabiyBRIo9iyuJhj3XYXqpVNTnejm5gzBdM3NOQhS3cAQZaeL3u5Sav2
	rmfQdtEWS9HfdeNVFk4szYVhF8o5Afc9UHob/DYUlCtKJVShByY4B7FATBys12YrBYrOTekjmD7
	3YrUkR5DZdAamd5bur59Px9Cz9BAtIwXrJvQrom6xsw3b7k3TOgRezmbl2/A==
X-Gm-Gg: AZFdTZei9zJiSj03O93Y+CJAo+cBYbPHKRfZPs4PJ8R3O+NTkxro3W1/IWDoyenlwCu
	e6o75dYSNoNGvklUs0xKhA6O4bqFdy2GF6nNfubH4lnUM8z8omTll7SN079pwz+5VYXwyXJ9E88
	I1qKpUAnrx9I/U+mK4SWZva0Bwi3casb1aLDyi/0fVYKnFNmJ9OsNih3SZuVA8mOhZYx5dGeuYg
	+fAZf1fjMRX2oB3e93Sy08kFN46CuqbBYl3NAtt7rB6jFIuag2mczIdBAM8IAQa+0EXOIc94gIZ
	6N5KPybTRzwH3IxmnFFmBISVKOu/XGAZ+yO8zFcOV3Zt336h7f7aburMQfNT2JhCuVL61dN6Cy2
	JsbX8kHrpN2t2TUDrShfDt++7ytiBg/wwm1iHPCKV61g9HkcKcKA15lnY8wdV4vzDSftMShQ8jZ
	bgapmL7SNIzX60blt2SloFzI2zZKGtS4R4Re2rFRvBcyhRsn+fcg2Yvz9LYMdtpJtas1Pd4H86Y
	A9ANOjJ4+bon/rI5s7zLfZUzoF0LYqzh6ioZg5s8ePKuVe0vuQ8c0xF+z4BZr4Nc9WjQ9ZTZCw7
	vRR2mzr0CW4yum+Tkw2ZEjoj4mfm9zRTg4zZte0uGAmyg9NvK51lKvkH5unzPDcXx1+A4SE=
X-Received: by 2002:a05:7300:2d07:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389fc953553mr10654417eec.27.1797312226347;
        Mon, 14 Dec 2026 21:23:46 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm2064379eec.19.2026.12.14.21.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:23:45 -0800 (PST)
From: Yong-Xuan Wang <yongxuan.wang@sifive.com>
Date: Mon, 14 Dec 2026 21:23:43 -0800
Subject: [PATCH] riscv: use Zawrs to implement TIF_POLLING_NRFLAG for idle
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-zawrs-idle-v1-1-d242983a42ff@sifive.com>
X-B4-Tracking: v=1; b=H4sIAN7OIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3arE8qJioGBOqm6ahVFKmmlyaqqFsZkSUENBUWpaZgXYsOhYCL+
 4NCkrNbkEZIJSbS0AMxOG4W4AAAA=
X-Change-ID: 20261214-zawrs-idle-f82df5cee836
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Anup Patel <anup@brainfault.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>
Cc: greentime.hu@sifive.com, vincent.chen@sifive.com, zong.li@sifive.com, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Yong-Xuan Wang <yongxuan.wang@sifive.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797312225; l=3900;
 i=yongxuan.wang@sifive.com; s=20260424; h=from:subject:message-id;
 bh=hFg0N/yt5n4hEAyBXUHtsI21vuDxjXjeg4FDEdMHUFQ=;
 b=i0uAKgfDqFLBFO8gy35WCChxCa/cu9DLkExQLedkGo04wN8mzShfV5nNpahOJjxzYHrYQoNu2
 XMRSTd3Q7u0CZsp6+X7Qc8LRHnVJk77i1afHX8jYk9tIi6P+eXlafEx
X-Developer-Key: i=yongxuan.wang@sifive.com; a=ed25519;
 pk=+8NCHB1ZJvZthQAmZspOAaqjo+/snaW8mFSiDx45HxY=

A CPU sitting in cpu_do_idle() currently always needs a real IPI to be
woken up for rescheduling, even when the only thing that changed is
TIF_NEED_RESCHED being set by a remote CPU.

Use Zawrs (LR + WRS.NTO) as a MONITOR/MWAIT-like primitive: take a
reservation on thread_info->flags and sleep on WRS.NTO until it is
invalidated by a write or a pending interrupt. Combined with
TIF_POLLING_NRFLAG, this lets set_nr_if_polling() skip the IPI and
just set TIF_NEED_RESCHED directly.

Falls back to plain WFI when Zawrs isn't available, either because
CONFIG_RISCV_ISA_ZAWRS is disabled or the hart doesn't implement it.

Signed-off-by: Yong-Xuan Wang <yongxuan.wang@sifive.com>
---
base-commit: 52318cf0fa6e095371c3a93715fb7634ce71ac46
---
 arch/riscv/include/asm/cpuidle.h     | 49 +++++++++++++++++++++++++++++++++++-
 arch/riscv/include/asm/thread_info.h |  3 +++
 drivers/cpuidle/cpuidle-riscv-sbi.c  | 11 ++++++--
 3 files changed, 60 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/include/asm/cpuidle.h b/arch/riscv/include/asm/cpuidle.h
index 71fdc607d4bc..f4b64f51930c 100644
--- a/arch/riscv/include/asm/cpuidle.h
+++ b/arch/riscv/include/asm/cpuidle.h
@@ -10,7 +10,43 @@
 #include <asm/barrier.h>
 #include <asm/processor.h>
 
-static inline void cpu_do_idle(void)
+static inline void riscv_zawrs_idle(void)
+{
+	if (!current_set_polling_and_test()) {
+		unsigned long *flags = &current_thread_info()->flags;
+		unsigned long tmp;
+		/*
+		 * Add mb() here to ensure that all
+		 * IO/MEM accesses are completed prior
+		 * to entering idle state.
+		 */
+		mb();
+
+#ifdef CONFIG_32BIT
+		asm volatile(
+		"	lr.w	%0, %1\n"
+		"	and	%0, %0, %2\n"
+		"	bnez	%0, 1f\n"
+			ZAWRS_WRS_NTO "\n"
+		"1:"
+		: "=&r" (tmp), "+A" (*(u32 *)flags)
+		: "r" (_TIF_NEED_RESCHED)
+		: "memory");
+#else
+		asm volatile(
+		"	lr.d	%0, %1\n"
+		"	and	%0, %0, %2\n"
+		"	bnez	%0, 1f\n"
+			ZAWRS_WRS_NTO "\n"
+		"1:"
+		: "=&r" (tmp), "+A" (*(u64 *)flags)
+		: "r" (_TIF_NEED_RESCHED)
+		: "memory");
+#endif
+	}
+}
+
+static inline void riscv_wfi_idle(void)
 {
 	/*
 	 * Add mb() here to ensure that all
@@ -21,4 +57,15 @@ static inline void cpu_do_idle(void)
 	wait_for_interrupt();
 }
 
+static inline void cpu_do_idle(void)
+{
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZAWRS) &&
+	    riscv_has_extension_likely(RISCV_ISA_EXT_ZAWRS)) {
+		riscv_zawrs_idle();
+		return;
+	}
+
+	riscv_wfi_idle();
+}
+
 #endif
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 55019fdfa9ec..21551379a9db 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -116,6 +116,9 @@ int arch_dup_task_struct(struct task_struct *dst, struct task_struct *src);
  */
 #define HAVE_TIF_NEED_RESCHED_LAZY
 #define HAVE_TIF_RESTORE_SIGMASK
+#ifdef CONFIG_RISCV_ISA_ZAWRS
+#define HAVE_TIF_POLLING_NRFLAG
+#endif
 
 #include <asm-generic/thread_info_tif.h>
 
diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidle-riscv-sbi.c
index a13e90bb43bd..6574007a0bec 100644
--- a/drivers/cpuidle/cpuidle-riscv-sbi.c
+++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
@@ -304,8 +304,15 @@ static int sbi_cpuidle_init_cpu(struct device *dev, int cpu)
 	drv->states[0].exit_latency = 1;
 	drv->states[0].target_residency = 1;
 	drv->states[0].power_usage = UINT_MAX;
-	strscpy(drv->states[0].name, "WFI");
-	strscpy(drv->states[0].desc, "RISC-V WFI");
+
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZAWRS) &&
+	    riscv_has_extension_likely(RISCV_ISA_EXT_ZAWRS)) {
+		strscpy(drv->states[0].name, "WRS.NTO");
+		strscpy(drv->states[0].desc, "RISC-V ZAWRS idle");
+	} else {
+		strscpy(drv->states[0].name, "WFI");
+		strscpy(drv->states[0].desc, "RISC-V WFI");
+	}
 
 	/*
 	 * If no DT idle states are detected (ret == 0) let the driver



