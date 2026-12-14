Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247109;
	b=kt/oLDVWA8bTQpXiNP6tGKAcPAR2XGpre+k7FvEnFQGptAilE1chFaHnTVHdWK9tN7Ga
	 rAT2quGZGMSi82/hBM4k5f4z9tbgNrkAOjQCbJKeCEekjC/eXVU61kgP3ZihPR4NVSfAV
	 Je5SiMwWWJEtcnmK/MD06VlmcqqfO912uCSU4B/8QfjjcN1PITCoAR7mBRfOB9/j3sOiJ
	 eDUl5do2rnQ7i3pT3qdCt03t9crIB6zFAG85MHq7xV4Ez4ONpGovYedGY0UVmCIH2OD/g
	 qWWHrs5cjytr36gys0evJ/S3JIM+J0U3ElYs6vEuyoIn6UwqgIx5bbt/gyqqjlysT0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247109;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=CUu8gnwTX23kwTj/WLsUcVfcIxcjbedHJoSg1hDdgto=;
	b=L/07oUbexbbhlY8HS0hgWpqiHbR7y44meTBbLaAbx9F57InrYpsFdAs95ijXHGrTrNZt
	 mQrkffQ49sD7zg3TYqaiASuapvWCpyyQmgQJMI5zF/A3RmvyUYuWHuMhAQgiOwLup7P/v
	 nX0sKG+YTa0kYiYycnOK+cwZMaE+0IPT33ig8mrB86NN0wXj2yGdbicRYyrXK2vn9lu/m
	 XenjP8DprVk9XdEGt2zLszid4CllTblqZr/hNW7E9n514vlXye2Lt/Gcncim9PE8mGf+W
	 IqDA7hWt45DkGblywEopaJwWZBAFGLyUMzQZxAgyz5rzU28rb9CcAZLu/gX4h3v6btQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rjXnm1lX;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 234D1606A6B3;
	Mon, 14 Dec 2026 11:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234D1606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rjXnm1lX
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id CCF8520B716D;
	Mon, 14 Dec 2026 03:18:18 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com CCF8520B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797247098;
	bh=CUu8gnwTX23kwTj/WLsUcVfcIxcjbedHJoSg1hDdgto=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=rjXnm1lXVSp4O6jE4yznDQ+Bw56WwUZJtQE6JjhfxY3ybL4KpVLQ3BwVrAgZRfG/D
	 m3kpdcBHq2ASrUr4LdhlEO3ggMgL5On07jtasPqe3JLPRqvjZQQ1yJ+OIrw46rQ0Np
	 AmS8ynKfryaVLilEQcpK5yy4K0mBDtmxGDLFTEBQ=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	akpm@linux-foundation.org,
	dianders@chromium.org,
	mrungta@google.com,
	pmladek@suse.com,
	ruanjinjie@huawei.com,
	kas@kernel.org,
	vladimir.murzin@arm.com,
	fuad.tabba@linux.dev,
	zhangpengjie2@huawei.com,
	sean@starlabs.systems,
	tzungbi@kernel.org,
	tzimmermann@suse.de,
	wenst@chromium.org,
	jonathan.cameron@oss.qualcomm.com,
	suzuki.poulose@arm.com,
	aneesh.kumar@kernel.org,
	steven.price@arm.com,
	edcr1790@gmail.com,
	feng.tang@linux.alibaba.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	asdesai@microsoft.com,
	tgopinath@linux.microsoft.com
Subject: [RFC PATCH 2/3] arm64: add NMI backtrace stall-check dispatcher
Date: Mon, 14 Dec 2026 03:18:16 -0800
Message-ID: <20261214111817.1971632-3-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
References: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Define nmi_backtrace_stall_snap() and nmi_backtrace_stall_check() on
arm64 when NMI_BACKTRACE_STALL_CHECK is enabled, and provide
arm64_register_nmi_stall_check() so platform or firmware drivers can
register a stall-check callback without symbol collisions.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 arch/arm64/include/asm/irq.h |  4 ++++
 arch/arm64/kernel/smp.c      | 27 +++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/arch/arm64/include/asm/irq.h b/arch/arm64/include/asm/irq.h
index e93548914c36..4b55ccbd7b17 100644
--- a/arch/arm64/include/asm/irq.h
+++ b/arch/arm64/include/asm/irq.h
@@ -11,6 +11,10 @@
 void arch_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu);
 #define arch_trigger_cpumask_backtrace arch_trigger_cpumask_backtrace
 
+#ifdef CONFIG_NMI_BACKTRACE_STALL_CHECK
+int arm64_register_nmi_stall_check(void (*check)(const struct cpumask *btp));
+#endif
+
 struct pt_regs;
 
 int set_handle_irq(void (*handle_irq)(struct pt_regs *));
diff --git a/arch/arm64/kernel/smp.c b/arch/arm64/kernel/smp.c
index 014b163ce658..11d7d293ba02 100644
--- a/arch/arm64/kernel/smp.c
+++ b/arch/arm64/kernel/smp.c
@@ -972,6 +972,33 @@ void arch_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu)
 	nmi_trigger_cpumask_backtrace(mask, exclude_cpu, arm64_backtrace_ipi);
 }
 
+#ifdef CONFIG_NMI_BACKTRACE_STALL_CHECK
+static void (*arm64_nmi_stall_check)(const struct cpumask *btp);
+
+int arm64_register_nmi_stall_check(void (*check)(const struct cpumask *btp))
+{
+	if (!check)
+		return -EINVAL;
+
+	if (cmpxchg(&arm64_nmi_stall_check, NULL, check))
+		return -EBUSY;
+
+	return 0;
+}
+
+void nmi_backtrace_stall_snap(const struct cpumask *btp)
+{
+}
+
+void nmi_backtrace_stall_check(const struct cpumask *btp)
+{
+	void (*check)(const struct cpumask *btp) = READ_ONCE(arm64_nmi_stall_check);
+
+	if (check)
+		check(btp);
+}
+#endif
+
 #ifdef CONFIG_KGDB
 void kgdb_roundup_cpus(void)
 {
-- 
2.49.0

