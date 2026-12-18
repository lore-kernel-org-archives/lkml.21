Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559429;
	b=xrMSLpP+Ukn2XzGw/xIvv0mT+F+aEtUBXY2VWE6vU83xcVS7//USbOIQTBqm8xNI0umC
	 ghAN7Q1oQoN+JXgt9YXU7ENkrLRPoPkEOsxJTebngynIwHtRYl0dbhkf7vU9idGicO1fR
	 P/qykLmN4V6s6QVmYKoPoum9LXe/MDw9uxsPxidQ522mv+HhRoyXTY6Kk5xjDvKLvq5ll
	 1HlcpnYgPCe/U3QX91AbsipjingfkLBgN0CC48Hsr9T2lMw8eHDk1ZhIM1pfSa/xtLdt4
	 T5eRPDjN6Kz8H+K9reCuEA7vB1RknxUNXEI+MIzL+5oWjw63s2Gj6jlwEdhtoerNC2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559429;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=q57IXXVaP5WYdLkxqUzu/cNGFKCP156VaJ2fg1L+TkE=;
	b=1McMLd2kk0TS3IBdcbuzuQ80vc9R0l2A6rxviaKPPr2rKrLakgEOb+BgK83RNjfzP+yN
	 MFk2OZW7V6ZIz2H8pmzh+X1ry1tHL/rlYockp8LmBaiLxRLThNC75VaeRejE7tg7s7tyA
	 tBbS6LS/mKRnk6Cj85CP3vPwBOVeIHpLohoEQAw7YDY2FhZoW66uGlvK8MUgZ8lhrKxl7
	 xYzAfvRL3Ii+uFiYagaj1L3QCUIKUb1Z9yDaJDeIedwJL3WDN9EcEENR0oktFXk0YTfVM
	 k8pBP13JyYSAHbsqLEQtO7nxaUBSo8+ifzr92aUEEeWX59LWx+cBhhLFTVAeNF0KQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LjPanyHR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RiDerksM;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EA8606A6B9
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EA8606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LjPanyHR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RiDerksM
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559416;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=q57IXXVaP5WYdLkxqUzu/cNGFKCP156VaJ2fg1L+TkE=;
	b=LjPanyHRiDd/2E377beCeTFNdKJ+umpkyi+g6ZXj+qNjbneo2HSvqe1/ZhDP50hqAXG82e
	wqZdHwn3oxFMJIX1Qn+sXZ9hZDweGfk32adr62ChBZGkZn+u+gQEpdNht3tV+OV6e6v2A9
	g5bX6qFrfCqLqLJgaRQi2EIkNpwOLbDlMZpv8ULX2SoY0d+ar/zUEM5GkZo0QWm8ZyZxpL
	xkCVXIvpjYEO4STV4Eq/mdAVwTp2uhMM7KN1Fw3n7M2ErDh1/zXTMfJ3x9sBAyPBtgvSSY
	QZG66bfeWdwCkqVBvIIxa11UTk1k/xquIwMciN8btY9WqsHjNDfkGskMMbSUFg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559416;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=q57IXXVaP5WYdLkxqUzu/cNGFKCP156VaJ2fg1L+TkE=;
	b=RiDerksMf8Yms8WKAdgYYomMeogZlE9k3Cwg8wK+QYHm4ytnOcixxbse/pMJKHHIIPBmCC
	/oZ7+CaL6eshqCBA==
To: Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>
Cc: Thomas Gleixner <tglx@linutronix.de>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Christian Ludloff <ludloff@gmail.com>,
	John Ogness <john.ogness@linutronix.de>,
	x86@kernel.org,
	x86-cpuid@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	"Ahmed S. Darwish" <darwi@linutronix.de>
Subject: [PATCH v1 00/11] x86/cpuid: Parse CPUID(0x2) and CPUID(0x8000000[0234])
Date: Fri, 18 Dec 2026 03:03:17 +0100
Message-ID: <20261218020328.438216-1-darwi@linutronix.de>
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

Hi,

This is part of the CPUID model work:

    https://msgid.link/20260528153923.403473-1-darwi@linutronix.de

I'm cutting that into much smaller pieaces, where each queue parses and
converts one or two leaves.

This series converts CPUID(0x2) and CPUID(0x8000000[0234]).

Patch #2 is new.  The debugfs patch is not for mainline, just testing.

Thanks,

8<-----

Ahmed S. Darwish (11):
  x86/cpuid: Parse CPUID(0x80000000)
  x86/cpu: store_cpu_caps: Snapshot the CPUID table
  x86/cpu: Use parsed CPUID(0x80000000)
  x86/cpuid: Parse CPUID(0x80000002) to CPUID(0x80000004)
  x86/cpu: Use parsed CPUID(0x80000002) to CPUID(0x80000004)
  x86/cpuid: Parse CPUID(0x2)
  x86/cpuid: Introduce parsed CPUID(0x2) API
  x86/cpu: Use parsed CPUID(0x2)
  x86/cacheinfo: Use parsed CPUID(0x2)
  x86/cpuid: Remove direct CPUID(0x2) query helpers
  [testing] x86/cpuid: Introduce a debugfs interface

 arch/x86/include/asm/cpuid/api.h    | 112 +++++++++++-----------------
 arch/x86/include/asm/cpuid/types.h  |   8 ++
 arch/x86/kernel/cpu/Makefile        |   2 +-
 arch/x86/kernel/cpu/cacheinfo.c     |   8 +-
 arch/x86/kernel/cpu/common.c        |  23 +++---
 arch/x86/kernel/cpu/cpuid_debugfs.c | 107 ++++++++++++++++++++++++++
 arch/x86/kernel/cpu/cpuid_parser.c  |  60 ++++++++++++++-
 arch/x86/kernel/cpu/cpuid_parser.h  |   8 ++
 arch/x86/kernel/cpu/intel.c         |   8 +-
 9 files changed, 245 insertions(+), 91 deletions(-)
 create mode 100644 arch/x86/kernel/cpu/cpuid_debugfs.c

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

