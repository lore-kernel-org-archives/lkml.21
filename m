Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901794;
	b=IeGHs7NKci3cl/IyMR1/CFdMWMUywQG1B+2fu5JPLmjuvOQRZEnXM8FUENgOeNIfO+K6
	 H1axLOlaK+Y4AlL5JINv1ZXTeeFBk8OypBM/IEFm837DAHcLmmWpFbUVpFRRcF1QWA6ud
	 OX4uW6IZxoBAL1E8DfHbdAVKlFpwm9cIl4Tfb9RRYpvWqRYop7fr2aVNN6PoLIF8Zb0LG
	 LuoFhDviX3ZDYbbuWjh4Lbu8qH3hvX+x5MhxEUEMv8mCS7LO0h/s/TV9D5f5ZSwhQ2jHK
	 o6ih0IMcFa/iAyKSuufJnXb/sNKL/4Tq24Vp6UGADKQRPGbPXxIAUzCmzv54Zpm3eHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901794;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ghsDFrBGbzFjyMh6I1NDFMX4a0SKhNku0RV0XPdXF0=;
	b=QSGSGEWZSJkEf3PIAo8CVeoJQFlEovLNSyTJCp8Jbhr6jcL8IStNR5iV3CDTK/yDudy9
	 M+gXmquUbzpfEkMHeYuJ2SSHtTve6BHZlZyYIpUm7CHvX3hS2vO+BG51ZTQdymAyx5qdr
	 OtJ20ATSeAJr1FQ/1XQXWJ7nSZEJJEI4C954KZ6QwUtEq0FHuUszGpyvpMG0KICkW74NQ
	 GeO+vJhGdqmTbp+H6VZfOWeHdaucXxdh3oreR8XB1Y7i9UJwDD6yEANVhwEQRQYT5o383
	 mc6XPko2MvOtep2Z4//QQyLwQx3dk8l9cl2mJGyk/7cLeukslUtmwPbgPNk8O2NMzQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Okb2nWQG;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3330606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3330606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Okb2nWQG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6BEE1175A;
	Thu, 10 Dec 2026 03:23:10 -0800 (PST)
Received: from e127648.cambridge.arm.com (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 0357B3F7B4;
	Thu, 10 Dec 2026 03:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796901793; bh=qOOUiii8O+QI04FcKjk+40stN8Ii0+84Fvh6oUuMKL0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Okb2nWQGIlYkqg4sWHBDqptfRTW9bwHNSko/F0P6kh0Zx7PzAb1jc+ETFZJRRcRPG
	 zNwHBSRdKdYBsTJ/3DCs6Xlcnnlu1Z5u5txn3vuqpiDz5HxDa/NkgD2HBN79z8tFQ6
	 eGWa+A1gIVNfvVY9Ri5d/AtVwFLNuS3cWJH/DDWg=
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
Subject: [PATCH v2 2/2] cpufreq: schedutil: Allow use on UP kernels
Date: Thu, 10 Dec 2026 11:22:51 +0000
Message-Id: <20261210112251.143643-3-christian.loehle@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210112251.143643-1-christian.loehle@arm.com>
References: <20261210112251.143643-1-christian.loehle@arm.com>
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

