Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696095;
	b=hwrg1rdm0e+bTrKH8nhxB+k2H+wu1aKg/kpwLjYwuFx2+diaijdmk3VirPbumY01HENR
	 fdefdyIRQIyUuBPXcBvGnh1HcQjwatYADpqDLsdSKU4dn0RTczQaoX3L2NYvkmlqh+E7+
	 0ybQUWqUcYWtOa/Xtg5BitEHlJbHSM+CV3OI6J1nsZ6aulmkTkh6ywzLE0syJJ5cI3E0m
	 wYpiDCQCT/pSqHt9862WYZA4rVVXB0JBrq7a9cMjXJbHPrcgOT35S6xm6mt7osJzgxf1o
	 J8s+Z5umzXsJ3DCUvO/ay1LZC5Dvb8FTS+euXffaFgFAM1baoZ63t80CR5y+zxF5pzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rUPtxLdpe54FoOYRXP8KRt8YHCNNmpTa8tF0OxNdk+Y=;
	b=i+qRk1l82xNI/6Pi1k2mQOKA3l3pZuirSkJQaFqeOcf3rFq13sZSZel/5VEewqlyGQSN
	 einX1Sq9FA+APy9+1UifXA9Qf1EaK5soyo8NnRu8jsw21Q8Gus6d1XFdtZoysJa8jEsNj
	 tiMzDhFZJsCKBVq9DNFutj98v4Bl9pZESQAZ3uVPvlggvKDp7sh4OUIVDGntW3GRjPRFF
	 o5ZbYByZpJMfo8tDLj97fU5keM9jDrbTzkSwFkTjTWH8AM15EFqQGVJD8cL7OUxZhd7no
	 dlIgOcDu70IW2opiTWvEZCzOiDWusCPnGIjZ8DyLDKBqGW9z4CHVWJhMCDKPH26RjyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vroK1VDY;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB299606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB299606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vroK1VDY
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5f67966adso35992017b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696094; x=1797300894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUPtxLdpe54FoOYRXP8KRt8YHCNNmpTa8tF0OxNdk+Y=;
        b=vroK1VDY0Wyl6wLqvKDYv2LKgW2pXDTtPzYTyOXvzsO/1DtvVDCS+3uIrGDX21Hsf7
         EipxbP9ploHZhf6vClMqlBKpcp8zfZ1vbGDcxg268g1mHCgdrshOB/kwXeE4mPaLiVeS
         IXs5hwqxTJWdVBrYxyVBF24kJnGiTfG5HCoeErXnHwPm/lQxOuM/8mQKPbtSdR3QR0Iv
         zzv2o2twywaUxABD6VJk69HihwvFM249jFjmAV+8TEAqbh5hCkizesdrvoDvGdWSSaIm
         t0NznXECfQ+W53cjPLou+MYHZYQx8ZyZrjWE1fojAvvu+LSdFnF4DzJ5+m7hN+eAgvh5
         GeXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696094; x=1797300894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUPtxLdpe54FoOYRXP8KRt8YHCNNmpTa8tF0OxNdk+Y=;
        b=h+NLCZphuqaRgp35MgorcnPurDsoEGUu+Kphv0D/x7O8ESCQpoMuAUVYCiToeXcurt
         uvF6IDKBk38K7TPHvCqOYTxM9Cf4jzJAsWW028JWAbY/ta9DtDR/q1XLAn9UsT/+YQkm
         5O/sHKBHD34X0KdUcMyFiRbuHg2plyMsy/LmOzoxp9Brn95Z7e6RLvgCLh+nDlItErwD
         Z7nMTq3bRPEyPC5HZVCstADYcF5Aa4KgLJlardsvKHbqaWcXPTWjDj0k1RgDvQRVwU3g
         p0OBjWvC6vCkBvyTyhDVw1Zk2GIPaHT4Q4rwXoAZvjHvJdaJo41ad07yJYp+IMfpu9i1
         yfuQ==
X-Forwarded-Encrypted: i=1; AL+hErH3BX3BWRH9mw3XXd9HfFw3jBp1kgA0XzQ7mpiytEe7M8drHyd8kdwOoV2kSuHx0bQ2FWfFndu5qWKJp7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqXpfo6Ixy2E1I1T2YknGFNLoT1DE9s6BN1g3ab1EOraRnuz2W
	6EAWjDcv97Qaoz7XWib3UvaNjZvyWqL0Z/KiTFnPHPTJQTfzqZlZY/A/
X-Gm-Gg: AZFdTZdh7gg9ripQybM/mkdsNgEGLjY/SDaykn4U65cNZQvGrMCYDIv7NniaHdtUdC9
	gF6SbJdd7caeR5mu2KOQS8osqcP7XjgA1zzMTrj8y4rEG1c2qIjP1mI+ZErwKhTGxGM+3x4Y5dS
	+OXx3/UDmM0l8fbh0UKQ2ymnEa9ARWMa2oACf02w11sUW6Tp5Eer7mQVNjf2dj8gVEjJxfGdEbv
	t5GmBMLWr+m+gZVzWcU+5Klb9JgMPb7tM2yLuizwGFuOFz24oPZuU91lQL0m4OCfhCJK4OpE31B
	ynJxTrK2uLjLc7F1LsvOi3sTGCkJq6VSjvEgdi4v8jAwTvjS8+9N6prsjZfmDmBpzirLCj5PQtt
	K/ftpcHf7IkZfn+4nRluVIneP4Fe3AWo2b6ON3yNcJJX0AcjrijwA7Wlud9bYDQCe8/I1cU7zpU
	PAIFSBNmSn1CHmsg9JndbqReEgbQBr+W9FPZLpovOUCs90owHI0FMJZNdVm4Nylm2Ynj/1tjck/
	Nl6eI5QD9It05BJ22gPaifi9vdvWQ0Drzrc+8dfL62uvDJIjT1Z2Moy7WPa02kfTZ92OvVMaOcs
	ybYV9y/AgiGJTYsXt8TaS/M3kf3PxRn3QTBd32FnoyWIG4anQhTL1Loo/rtQGhY/PD6reOoI5eC
	bDi85WuAZ7uZpRjwGm+J/60vT7fXgyO+HA14gl+ycWDVbEwi+Z+QhYeetxN3LZW0=
X-Received: by 2002:a05:690c:692:b0:8b5:6a83:5e05 with SMTP id 00721157ae682-8b660ddb2a1mr60648557b3.62.1796696093728;
        Mon, 07 Dec 2026 18:14:53 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fbbasm54341687b3.3.2026.12.07.18.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:14:52 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 07 Dec 2026 21:14:45 -0500
Subject: [PATCH v2 3/3] alpha: Synchronize rpcc across CPUs on SMP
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
Message-Id: <20261207-alpha-rpcc-smp-v2-3-12c3c524cf34@gmail.com>
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>, Matt Turner <mattst88@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10936; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=uJ+TOOhHbdIwYGFos4xbzNKJ+y5IPPSF0KwHahzNWPw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFM4T5mcsMrT6k/fYyeFKuYXFw+2K+juROs4v5cp9mK
 cb8LdjV8ZGFQYyLYaaYIkvcekWWWW07lvqclv4FM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RvEQOT0Gjczi4tLUIt20giKHvPySxJLM/LxivfyC1LyC9AK9tMy0koyM/KLiVKARenmpJaa
 ujm5GhgYmlo4WZk4WjqYmzs5Ohk5ujo7Ork5GluYmBs6WjiauluYMXJwCMNeYPmFk+H+qmXnz9H
 jGNNlZ0e3h66b7e4XFrNp+YALz1c93Qg9UfGT4n7yw0bF1xbmmbWu1hf8db2+aZ1dhwXV+ptsUh
 npl5yp3fgA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The rpcc clocksource is registered only when the HWRPB lists a single
processor, because the CPUs' cycle counters are not synchronized. SMP
machines therefore fall back to the jiffies clocksource, with a
resolution of one tick.

The counters cannot be synchronized directly. Firmware zeroes each CPU's
counter separately, in PALcode reset initialization when that CPU starts,
and only PALcode can write CC_CTL. The Marvel firmware's Tru64 PALcode
never writes it and offers no CSERVE function that does; Tru64 itself
never corrects the counters, because it does not use them to keep time.
On an ES47 with two 1.3 GHz EV7s the counters differ by about half a
second.

Instead, keep a per-CPU offset that the clocksource read adds to the
counter, the way the parisc cr16 patch under review does, and measure
each CPU's offset against a reference CPU before the clocksource is
registered. The measurement is a ping-pong over a shared cache line with
interrupts disabled on both CPUs: the target CPU reads its counter, asks
the reference CPU for a timestamp, and reads its counter again when the
reply arrives. The reply is assumed to have been taken halfway through
the round trip, and the round with the shortest round trip out of 64
wins. The counters are 32 bits wide, so all of this is modulo 2^32.

A counter read that must follow a flag passes the flag as RPCC's Rb
operand: RPCC waits for that operand and nothing else, so a memory
barrier would not keep it from running ahead of the load.

Measure once, at boot. On the ES47, measurements repeated every minute
for 20 minutes differed by at most 275 cycles with no trend, so the
counters do not drift apart. Alpha has no CPU hotplug, so no CPU needs
measuring later.

An offset cannot correct counters that run at different rates. From
revision 13 of the HWRPB, each CPU's slot can give its own cycle counter
frequency (Tru64 reads it there), or zero to defer to the frequency in
the HWRPB header; keep the jiffies clocksource if any two CPUs' effective
frequencies differ.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/alpha/include/asm/hwrpb.h |   1 +
 arch/alpha/kernel/time.c       | 235 +++++++++++++++++++++++++++++++++++++++--
 2 files changed, 226 insertions(+), 10 deletions(-)

diff --git a/arch/alpha/include/asm/hwrpb.h b/arch/alpha/include/asm/hwrpb.h
index db831cf8de10..5469c97b9733 100644
--- a/arch/alpha/include/asm/hwrpb.h
+++ b/arch/alpha/include/asm/hwrpb.h
@@ -114,6 +114,7 @@ struct percpu_struct {
 	unsigned long console_data_log_pa;
 	unsigned long console_data_log_length;
 	unsigned long bcache_info;
+	unsigned long cycle_freq;	/* HWRPB revision > 12 */
 };
 
 struct procdesc_struct {
diff --git a/arch/alpha/kernel/time.c b/arch/alpha/kernel/time.c
index 7a5aa0ce5ac5..f0f1e632efad 100644
--- a/arch/alpha/kernel/time.c
+++ b/arch/alpha/kernel/time.c
@@ -44,6 +44,8 @@
 #include <linux/timex.h>
 #include <linux/clocksource.h>
 #include <linux/clockchips.h>
+#include <linux/percpu.h>
+#include <linux/smp.h>
 
 #include "proto.h"
 #include "irq_impl.h"
@@ -249,20 +251,232 @@ common_init_rtc(void)
 /*
  * The RPCC as a clocksource primitive.
  *
- * While we have free-running timecounters running on all CPUs, and we make
- * a half-hearted attempt in init_rtc_rpcc_info to sync the timecounter
- * with the wall clock, that initialization isn't kept up-to-date across
- * different time counters in SMP mode.  Therefore we can only use this
- * method when there's only one CPU enabled.
+ * Firmware zeroes each CPU's cycle counter separately, when the CPU starts,
+ * and only PALcode can write it, so on SMP the counters of different CPUs
+ * disagree. Keep a per-CPU offset that aligns each CPU's counter with a
+ * reference CPU's, measured once before the clocksource is registered.
+ * Only the clocksource applies it.
  *
  * When using the WTINT PALcall, the RPCC may shift to a lower frequency,
  * or stop altogether, while waiting for the interrupt.  Therefore we cannot
  * use this method when the PALcode implements WTINT.
  */
 
+#ifdef CONFIG_SMP
+static DEFINE_PER_CPU(u32, rpcc_offset);
+
+static inline u32 rpcc_this_cpu_offset(void)
+{
+	return __this_cpu_read(rpcc_offset);
+}
+
+#define RPCC_SYNC_ROUNDS	64
+
+/*
+ * Read the counter no earlier than @dep is available. RPCC waits only for
+ * its Rb operand (Alpha Architecture Reference Manual, section 4.11.8);
+ * MB orders memory accesses and does not hold it back.
+ */
+static inline u32 rpcc_after(unsigned long dep)
+{
+	unsigned long ret;
+
+	__asm__ __volatile__("rpcc %0,%1" : "=r"(ret) : "r"(dep));
+	return ret;
+}
+
+/*
+ * The target CPU asks for a timestamp by setting @go, and the reference CPU
+ * replies with its adjusted counter in @ref_time (never 0). The target takes
+ * the reply as having been read halfway through its round trip and keeps the
+ * round with the shortest round trip.
+ *
+ * Each flag is set with a release store and polled with an acquire load, so
+ * that a CPU clearing @go or @ref_time for the next round, or writing its
+ * new offset before @done, is seen to do so before the flag it then sets.
+ * A counter read that must follow a flag takes the flag as its operand.
+ *
+ * The counters are 32 bits wide; all arithmetic on them is modulo 2^32.
+ */
+static struct {
+	unsigned long go;
+	unsigned long ref_time;
+	unsigned long done;
+	unsigned long rtt;
+} rpcc_sync ____cacheline_aligned_in_smp;
+
+static void __init rpcc_sync_target(void *unused)
+{
+	u32 t0, t1, tm, rtt;
+	u32 best_rtt = U32_MAX, best_mid = 0, best_tm = 0;
+	int i;
+
+	for (i = 0; i < RPCC_SYNC_ROUNDS; i++) {
+		t0 = rpcc();
+		/* Orders the clearing of @ref_time before the request. */
+		smp_store_release(&rpcc_sync.go, 1);
+		/* Pairs with the release of @ref_time in rpcc_sync_cpu(). */
+		while (!(tm = smp_load_acquire(&rpcc_sync.ref_time)))
+			cpu_relax();
+		t1 = rpcc_after(tm);
+		WRITE_ONCE(rpcc_sync.ref_time, 0);
+
+		rtt = t1 - t0;
+		if (rtt < best_rtt) {
+			best_rtt = rtt;
+			best_mid = t0 + rtt / 2;
+			best_tm = tm;
+		}
+	}
+
+	rpcc_sync.rtt = best_rtt;
+	__this_cpu_write(rpcc_offset, best_tm - best_mid);
+
+	/* Publishes the results above; pairs with rpcc_sync_cpu(). */
+	smp_store_release(&rpcc_sync.done, 1);
+}
+
+static unsigned long __init rpcc_sync_wait(unsigned long *flag)
+{
+	unsigned long val;
+
+	/* Pairs with the release of @flag in rpcc_sync_target(). */
+	while (!(val = smp_load_acquire(flag)))
+		cpu_relax();
+
+	return val;
+}
+
+/*
+ * Align @cpu's counter with this CPU's. Called with migration disabled.
+ * Returns false if @cpu could not be measured.
+ */
+static bool __init rpcc_sync_cpu(unsigned int cpu)
+{
+	unsigned long flags, go;
+	u32 tm;
+	int i;
+
+	rpcc_sync.go = 0;
+	rpcc_sync.ref_time = 0;
+	rpcc_sync.done = 0;
+
+	preempt_disable();
+	if (smp_call_function_single(cpu, rpcc_sync_target, NULL, 0)) {
+		preempt_enable();
+		return false;
+	}
+
+	/*
+	 * Wait for the first request with interrupts enabled: the target CPU
+	 * may be waiting for this one to answer an IPI before it can run
+	 * rpcc_sync_target(). That only lengthens the first round trip.
+	 */
+	go = rpcc_sync_wait(&rpcc_sync.go);
+	local_irq_save(flags);
+	for (i = 0; i < RPCC_SYNC_ROUNDS; i++) {
+		if (i)
+			go = rpcc_sync_wait(&rpcc_sync.go);
+		WRITE_ONCE(rpcc_sync.go, 0);
+		tm = rpcc_after(go) + rpcc_this_cpu_offset();
+		/* Orders the clearing of @go before the reply. */
+		smp_store_release(&rpcc_sync.ref_time, tm ?: 1);
+	}
+	local_irq_restore(flags);
+
+	rpcc_sync_wait(&rpcc_sync.done);
+	preempt_enable();
+
+	pr_info("rpcc: CPU%u offset %d cycles (reference CPU%u, round trip %lu cycles)\n",
+		cpu, (s32)per_cpu(rpcc_offset, cpu), smp_processor_id(),
+		rpcc_sync.rtt);
+
+	return true;
+}
+
+/*
+ * An offset corrects only counters that run at the same rate. From HWRPB
+ * revision 13 on, each CPU's slot may give its own cycle counter frequency;
+ * zero there means the frequency in the HWRPB header applies.
+ *
+ * The clocksource itself is registered at the header's frequency, or at
+ * the estimate time_init() made if the header is too far from it, so the
+ * per-CPU values serve only to check that the CPUs agree.
+ */
+static unsigned long __init rpcc_cpu_freq(unsigned int cpu)
+{
+	struct percpu_struct *slot = (struct percpu_struct *)
+		((char *)hwrpb + hwrpb->processor_offset
+		 + cpu * hwrpb->processor_size);
+
+	return slot->cycle_freq ?: hwrpb->cycle_freq;
+}
+
+static bool __init rpcc_same_freq(void)
+{
+	unsigned int cpu, first = cpumask_first(cpu_online_mask);
+	unsigned long freq;
+
+	if (hwrpb->revision <= 12)
+		return true;
+
+	freq = rpcc_cpu_freq(first);
+	for_each_online_cpu(cpu) {
+		if (rpcc_cpu_freq(cpu) != freq) {
+			pr_info("rpcc: CPU%u counts at %lu Hz, CPU%u at %lu Hz\n",
+				cpu, rpcc_cpu_freq(cpu), first, freq);
+			return false;
+		}
+	}
+
+	return true;
+}
+
+static bool __init rpcc_sync_init(void)
+{
+	unsigned int cpu;
+	bool ret = true;
+
+	if (num_online_cpus() == 1)
+		return true;
+
+	if (!rpcc_same_freq())
+		return false;
+
+	migrate_disable();
+	for_each_online_cpu(cpu) {
+		if (cpu != smp_processor_id() && !rpcc_sync_cpu(cpu)) {
+			pr_warn("rpcc: could not measure CPU%u, not using rpcc\n",
+				cpu);
+			ret = false;
+			break;
+		}
+	}
+	migrate_enable();
+
+	return ret;
+}
+#else
+static inline u32 rpcc_this_cpu_offset(void)
+{
+	return 0;
+}
+
+static inline bool rpcc_sync_init(void)
+{
+	return true;
+}
+#endif /* CONFIG_SMP */
+
 static u64 read_rpcc(struct clocksource *cs)
 {
-	return rpcc();
+	u32 now;
+
+	preempt_disable_notrace();
+	now = rpcc() + rpcc_this_cpu_offset();
+	preempt_enable_notrace();
+
+	return now;
 }
 
 static struct clocksource clocksource_rpcc = {
@@ -444,7 +658,8 @@ time_init(void)
 
 /*
  * Registered from an initcall rather than time_init(), which runs with
- * interrupts disabled, too early to probe for WTINT.
+ * interrupts disabled, too early to probe for WTINT, and before the
+ * secondary CPUs are up to have their counters measured.
  */
 static int __init init_rpcc_clocksource(void)
 {
@@ -453,9 +668,6 @@ static int __init init_rpcc_clocksource(void)
 		return 0;
 
 	/* See above for restrictions on using clocksource_rpcc.  */
-	if (hwrpb->nr_processors != 1)
-		return 0;
-
 	if (IS_ENABLED(CONFIG_ALPHA_WTINT)) {
 		/* Returns at the next interrupt, or traps if unimplemented. */
 		wtint(0);
@@ -463,6 +675,9 @@ static int __init init_rpcc_clocksource(void)
 			return 0;
 	}
 
+	if (!rpcc_sync_init())
+		return 0;
+
 	clocksource_register_hz(&clocksource_rpcc, rpcc_freq);
 
 	return 0;

-- 
2.56.1

