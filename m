Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247104;
	b=mG2cu/NrVobOrxNzeo4/xHTyM4necMsSJS/1lL8BgVNhkxrmsWeAJhAsOROe8bjUMNKJ
	 BPTN8vrnioCJifyzQPtqyMF1VGwk5fgfzSmpzABTe3uVlZQtakR+cTMOrq1CUhS3Cg7Kg
	 mR+onKjcUVUYs7euNsUpqO0jKMaNBDXiD7Ct3KMr2kaT908CaSnQZKuwvhxPJZjnofx8H
	 mKvpLuSoBzFeAas2OasPW84DwBHvUd/5Jb3PQBd+7da+uSAGfCO+rrT+NSXCZj8THh5Zl
	 1NHGRVw2UkmHng0c9HaCOfM7Cb+BFQYY6vSE34J1SkoAOLjGKQEkKrvVbH4ZouNcxOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247104;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=+vwEi4TcNwyR0sngBu8G/S3+NHgujV2YWgKTLNfjq6Y=;
	b=rb69zNLleEj3PiVOa/OH0OdwRnmcCOMTGaioChjPUExcvhYbPGPGkCkTMgO5ynUYq5B7
	 N38o0gdSMv5uph1B5vtOjQBdr7EaHFql5fFbu6KhVpeeKk4JprYVUvsU5pKmqaJxZafOl
	 0DSQhqsQlxu69n3pJ9ZUdjbjGVqblgZOaTYCCD1NbXyA8fvfApnIuzZhR4pCfcn3Se+0h
	 609wz+nOlAQHGD61nRvfcdg7cZoGm1wG1so4mCLykak9r0/U6rfrATbxQcyNKO/FYE/tP
	 Iw7uzb96VrsQykYzRNbnNE6xjBOVXmx0n4yM7H+fgRfpyT4osBX50I9KWpfd4FTEjeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=alP2nIuH;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D0E2606A698;
	Mon, 14 Dec 2026 11:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D0E2606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=alP2nIuH
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3127720B7168;
	Mon, 14 Dec 2026 03:18:17 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3127720B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797247097;
	bh=+vwEi4TcNwyR0sngBu8G/S3+NHgujV2YWgKTLNfjq6Y=;
	h=From:To:Subject:Date:From;
	b=alP2nIuHJcZqt4HERy8NdniMv9Sw/6efmUg46jvPGlx6m9ZBCO1FcYuM4BMQ5VGiK
	 rG/criMAv8ZKZVm+VrskmhFkBaCgHUBLEPsU/evWVs4i43Z0w56XpqNL64Ot2Czbm8
	 eQTTeIjD/8yK8/Wrr0ZTe8S3VMfA9kGa2+V3Q0GY=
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
Subject: [RFC PATCH 0/3] arm64: Report EL3 residency after a backtrace timeout
Date: Mon, 14 Dec 2026 03:18:14 -0800
Message-ID: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A CPU that remains in EL3 cannot answer a kernel backtrace request.
When the request times out, the requesting CPU knows which CPU did not
respond, but not whether it was executing firmware.

This series makes the existing backtrace stall-check hooks available on
arm64 without changing x86 behavior. On systems with the optional
Trusted Firmware-A (TF-A) EL3 statistics service [1], the requesting
CPU can query a nonresponding CPU without interrupting it. If the
target is still in EL3, the report includes the duration of its current
visit and the saved lower-EL PC and PSTATE. This is a snapshot at query
time, not a determination of what caused the timeout. If the service is
absent, backtrace behavior is unchanged.

Tested on arm64 QEMU by holding one CPU in a TF-A FIQ handler. The buddy
watchdog on the other CPU detected the hard lockup. After the backtrace
timed out, it reported that the target was still in EL3, about 16
seconds into its current visit.

Log:
NOTICE:  QEMU TEST: CPU1 in EL3 FIQ, SGI 8; holding for 30 s
[   11.240693] watchdog: CPU0: Watchdog detected hard LOCKUP on cpu 1
[   11.241003] Sending NMI from CPU 0 to CPUs 1:
[   21.255123] After 10 seconds, these CPUS still haven't responded to
the NMI: 1
[   21.255745] el3-stall: CPU1: still in EL3 firmware at query time,
visit #13: 15902 ms so far (ELR_EL3 0xffff8000801cf3f0, SPSR_EL3
0x400000c5)
[   21.255809] el3-stall: CPU1: 12 completed EL3 visits: <1 ms total
[   21.256174] Kernel panic - not syncing: Hard LOCKUP
(note: log starting with "NOTICE:" are from TF-A)

[1] Proposed TF-A ABI and documentation:
    https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/57400
    https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/57401

Prasanna Kumar T S M (3):
  nmi: decouple backtrace stall-check hooks from NMI_CHECK_CPU
  arm64: add NMI backtrace stall-check dispatcher
  firmware: report EL3 residency after an arm64 backtrace timeout

 .../admin-guide/lockup-watchdogs.rst          |  29 +++
 MAINTAINERS                                   |   6 +
 arch/arm64/include/asm/irq.h                  |   4 +
 arch/arm64/kernel/smp.c                       |  27 +++
 drivers/firmware/Kconfig                      |  12 ++
 drivers/firmware/Makefile                     |   1 +
 drivers/firmware/el3_stall_check.c            | 180 ++++++++++++++++++
 include/linux/nmi.h                           |   2 +-
 lib/Kconfig.debug                             |   4 +
 9 files changed, 264 insertions(+), 1 deletion(-)
 create mode 100644 drivers/firmware/el3_stall_check.c

-- 
2.49.0

