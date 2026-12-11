Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983787;
	b=Kajy1C22PXray4ANiOyaAMC1SLBpYVw8dMlkMEzuCfZRkcQfcqX5uhr/DvQSgj1UVxKR
	 OB4jqNGWr4nAaZWchTWNCnNXA8lLoOtR36B58CDpbt5Inufnt69SaN3a6g8S5jxSbz61A
	 m67xvDdORNfkeaCoFLjhHn0tYUQvio0UsijdW+KPrUM2sWOEI7ONsvyfab1Wu0jCJXuT7
	 wPx0x4ONBL0MbstM6qC1QZhYRG3i+fXz5ndEVbf7pjGo3eSFq8p8fLdlAMhJxxr3MFa/I
	 4jMCXLKf+70DhnfLgmC9+XhpY4asNa4wNr/wjBkiOhusCXo0VmzKtUzbf970BTh3f3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983787;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ghsDFrBGbzFjyMh6I1NDFMX4a0SKhNku0RV0XPdXF0=;
	b=UCR6+HJIAQ2S8ayXSXfgMD99BoEZlnITvp05ojls7c45aD45F9DhSFclcLwXd1edSVig
	 4u/UnY0LvN0quce64vE1ydMszousvj+WnfF+K4X75DEuuqWbQ/iojy5w4dEGFQ/Zdz9lS
	 vA3Do8MVdQyl8/DOsFvB0rS+7wccIIjTlA6CdBscojx5CftzY9RcFHOjCjNCtqH/dre60
	 02g7PZaZGKpS3xO55/4bt4KLxXCqpi5EmaK9B3GCikOBe29X/Ys7qUC39wzpgVOab76Fk
	 bdO+J1wvhfLa0HvKLCBkQ7NpMbErazr5wZsohMbUIIqSuBzf4FHsaIUHzNIDZ8TcdqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AYQVGF5I;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A043A606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A043A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AYQVGF5I
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 004811682;
	Fri, 11 Dec 2026 02:09:42 -0800 (PST)
Received: from e127648.cambridge.arm.com (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 1894F3F86F;
	Fri, 11 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796983784; bh=qOOUiii8O+QI04FcKjk+40stN8Ii0+84Fvh6oUuMKL0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AYQVGF5ILOqvq8pCiu2PCOlvxwnrxKsLd7K5pGcM3V8Z0HT+eHzg6eyAOGOqlCK1n
	 Pvs6EwTuUOUQK7Eg/ZCf+DwW1VA8+T9oAZINy28q57e2V0xZEHzj2vSO0GCIaXCYMp
	 wy2zMaUx4NV9yn6jvwtE+6vLwD1Xu1JawVsJ99qE=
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
Subject: [PATCH v3 2/2] cpufreq: schedutil: Allow use on UP kernels
Date: Fri, 11 Dec 2026 10:09:07 +0000
Message-Id: <20261211100907.680042-3-christian.loehle@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211100907.680042-1-christian.loehle@arm.com>
References: <20261211100907.680042-1-christian.loehle@arm.com>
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
default governor.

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

