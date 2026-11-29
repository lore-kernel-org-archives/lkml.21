Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983068;
	b=jsK4ZsqCw3H93c88j/v2qZbwNHxsJ8h/bJFU10rU2hKEnMHPeBGYsmxLY185pvut3tPb
	 YB4dVv8utBETqKqRiCOmJVanPK4d4RjPmd+2TGpq+uDzoAzPXMLwD6ZCkAP/Kz/qYhGYA
	 03gqsxBmQ5xCwRh/SeKHp2soa+Sg81mACLxNEpVyhgZSfHa+Ckjx1idMuUK2RyYsQAF8S
	 eFiYpi+05vx9BxQE2V5zsj8QYBJ0l/Y1I9oQNQICnTgVprM53Bm3+nOEIzSTNU0KBUdvf
	 UwllXfPmzTuiz+QcPdodZzWDCLPSbb5TNQaIRRKnXz495sQw+T4HYpJbp7DjFaLOrGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983068;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ctk0WiQDG4poQQhb8VFcb6VgfJLG4XuOrqMgP7iouO0=;
	b=MhhwKOlUP/v+ESA4mq0lOCguQdSHXpbgs83uLJBFLSRLlwG3/pAYfQ0D+dajiSsLE+Nk
	 bcutdwXADNZKXItKv4nxp7zJN4v0iVMBvg9Mn8QADdzQ3TIPxq8Q91emPy1xHCbigVfCs
	 FfdfM+ZhSsuQdudtkuf9E4D3wgHSUQynhFo1XkVkCOR7rYXoM15Apj6nBjYwsQdzMrQHo
	 mNR0chQmYSOGJXq0aeC+KO96UhkgsDK1/Zh2/OLCdLCo5tDyrNYG/bB8fb9T4CGZaBJHJ
	 BXxdxHHv2lJ6aMKPYO8bFZHXSWvn9WU98Gh73fgDGtXTTe5LsZZAsVeJYEhAEcYndlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nm2eMwvl;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5EE3606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EE3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nm2eMwvl
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D1BC81575;
	Sun, 29 Nov 2026 12:11:03 -0800 (PST)
Received: from e127648.arm.com (unknown [10.57.71.175])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id BA8A93F632;
	Sun, 29 Nov 2026 12:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795983066; bh=DCWo9IF5Pw6XhjK7Wzjf2UlpqUXiOkFrdakWm2EMEhY=;
	h=From:To:Cc:Subject:Date:From;
	b=nm2eMwvl/zJEkYY9pShlwAg0ubH4rLb2B86CxrUPjESKLZKFLiCCCFAmZwKS0g0C5
	 IoT8U67/kP9Zn6GzXWLEMNVLzqfD7OuNq394yr7eKsBLuuDjJ2EgYunjsBuK+BkiLZ
	 g3M3DwTuqjSASsyQPUbnB2ZfnNA0A17OkynlmDcY=
From: Christian Loehle <christian.loehle@arm.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	mehmet.fide@gmail.com,
	linux-kernel@vger.kernel.org,
	Christian Loehle <christian.loehle@arm.com>
Subject: [PATCH] cpufreq: schedutil: Allow use on UP kernels
Date: Sun, 29 Nov 2026 20:10:53 +0000
Message-Id: <20261129201053.80590-1-christian.loehle@arm.com>
X-Mailer: git-send-email 2.34.1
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

Schedutil was restricted to SMP when the scheduler did not provide
utilization data on UP. Commit cac5cefbade9 ("sched/smp: Make SMP
unconditional") enabled PELT accounting on UP, but schedutil's Kconfig
restrictions remained.

Allow UP kernels to build and select schedutil, including as their
default governor. Keep the existing performance default for ARM UP by
selecting schedutil automatically only on SMP.

Signed-off-by: Christian Loehle <christian.loehle@arm.com>
---
 drivers/cpufreq/Kconfig | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/cpufreq/Kconfig b/drivers/cpufreq/Kconfig
index edc1299098d4..da6dd2acb3ce 100644
--- a/drivers/cpufreq/Kconfig
+++ b/drivers/cpufreq/Kconfig
@@ -37,7 +37,7 @@ config CPU_FREQ_STAT
 choice
 	prompt "Default CPUFreq governor"
 	default CPU_FREQ_DEFAULT_GOV_USERSPACE if ARM_SA1110_CPUFREQ
-	default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if ARM64 || ARM
+	default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (ARM64 || ARM) && SMP
 	default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (X86_INTEL_PSTATE || X86_AMD_PSTATE) && SMP
 	default CPU_FREQ_DEFAULT_GOV_PERFORMANCE
 	help
@@ -97,7 +97,6 @@ config CPU_FREQ_DEFAULT_GOV_CONSERVATIVE
 
 config CPU_FREQ_DEFAULT_GOV_SCHEDUTIL
 	bool "schedutil"
-	depends on SMP
 	select CPU_FREQ_GOV_SCHEDUTIL
 	select CPU_FREQ_GOV_PERFORMANCE
 	help
@@ -187,7 +186,6 @@ config CPU_FREQ_GOV_CONSERVATIVE
 
 config CPU_FREQ_GOV_SCHEDUTIL
 	bool "'schedutil' cpufreq policy governor"
-	depends on SMP
 	select CPU_FREQ_GOV_ATTR_SET
 	select IRQ_WORK
 	help
-- 
2.34.1

