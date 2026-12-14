Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247108;
	b=dU96BC4MTT4VLfILpW+VYTcjbGvobdlwediAHCR8U2XdAd8ovjF1nLI2M77Kk4yiszKu
	 to2DBlTZ/4wu6DhFtBEpu3T3dSWS+IJ4m85OjnnelmRhis/LgvYz4lqre2t80pmDRWOht
	 AcCA7DdpjXzNcZQGDkU8Jj04EeS4bzrYFM0RpeT/j5ezqOR15JlikRAbXu3UnjFkj479y
	 5lTFZAaId1Va9j9Be6cD2CkPpr3MNK3encAl/UjHm9YMhxC9Jynp9wlopgTp1oMu+dWa+
	 T+NQUWiUo0qNVuWntTQg2f5XSNh8zi5zITAUhv/yZsPPYwz6nSQn5BWTa6hGlIRZ5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247108;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=J1ugD7xMGmqM0wVbtsspGEFIG/dzXaCmt3PwKjY8+H8=;
	b=elqcok5yTMrDB7gFMRD82xgBH8Htd6m4ByucNuqlPQNplnVCE/YriPb23InIynH0Qztx
	 piiAENwWI98bHcRIeFvLORfO0rfV7xlgVhKZm+78dBgO5htTrXDkhCOUyh8tLo0eweB55
	 Y2+amwB+pQYT6lSlYwT+tjxjD1COuU2xvVqKAeeZDyZI6w3kIrmT7WJOob5j+siVTEU6A
	 7RS2csrUvSHAU2uuR3Qjxxx3HMoD5wcWxmncxKEc2qj8xHkhMwNwpeImi2OmlEeCM18Dg
	 vO0JYTLzAGBA0L/vbjsBiyGKtVfAxDZOHkMsmP2xB1+Lna3iWMWPjNkicb2UDM/4Z9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="kFl/3Jld";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF27A606A6AA;
	Mon, 14 Dec 2026 11:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF27A606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=kFl/3Jld
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id DB6EB20B716B;
	Mon, 14 Dec 2026 03:18:17 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DB6EB20B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797247097;
	bh=J1ugD7xMGmqM0wVbtsspGEFIG/dzXaCmt3PwKjY8+H8=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=kFl/3Jld0HanXcUx2df3dq6LEejPhA5UaoKCUT9oX7LnRDohx080NORYDsoY3i7Py
	 Fxg3Dqfxm023e7zXmfFpCyrbnM4qnZDm8P3JrTbGQg2HtXq1t9ZsG2kJaS2B7EFQML
	 2eToRfxudDI4eds69K/9huRIR8kRLUEdR7iVOfoI=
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
Subject: [RFC PATCH 1/3] nmi: decouple backtrace stall-check hooks from NMI_CHECK_CPU
Date: Mon, 14 Dec 2026 03:18:15 -0800
Message-ID: <20261214111817.1971632-2-ptsm@linux.microsoft.com>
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

When a CPU fails to respond to a backtrace request, the NMI backtrace
framework calls nmi_backtrace_stall_snap() and nmi_backtrace_stall_check()
so the architecture can explain why. Currently these hooks are gated on
NMI_CHECK_CPU, an x86 debug option.

Introduce NMI_BACKTRACE_STALL_CHECK to gate the hooks independently and
have NMI_CHECK_CPU select it. Existing x86 behavior is unchanged.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 include/linux/nmi.h | 2 +-
 lib/Kconfig.debug   | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index af69712df5f4..c8d15863a28a 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -224,7 +224,7 @@ static inline void watchdog_update_hrtimer_threshold(u64 period) { }
 #include <asm/nmi.h>
 #endif
 
-#ifdef CONFIG_NMI_CHECK_CPU
+#ifdef CONFIG_NMI_BACKTRACE_STALL_CHECK
 void nmi_backtrace_stall_snap(const struct cpumask *btp);
 void nmi_backtrace_stall_check(const struct cpumask *btp);
 #else
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..34be1278f396 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -1737,10 +1737,14 @@ config TRACE_IRQFLAGS_NMI
 	depends on TRACE_IRQFLAGS
 	depends on TRACE_IRQFLAGS_NMI_SUPPORT
 
+config NMI_BACKTRACE_STALL_CHECK
+	bool
+
 config NMI_CHECK_CPU
 	bool "Debugging for CPUs failing to respond to backtrace requests"
 	depends on DEBUG_KERNEL
 	depends on X86
+	select NMI_BACKTRACE_STALL_CHECK
 	default n
 	help
 	  Enables debug prints when a CPU fails to respond to a given
-- 
2.49.0

