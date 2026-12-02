Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195019;
	b=0UneQ/HLjP63bIgp1zJHWN1PSynAAGG2wMezZEel4oTPSZ602Fmq9hiHMjEm+3+hgv95
	 y8brPCS7/IxW0XDh4CSWNp6ww2y60Jm4/F3YORLHKIxr1pCYIlJEzd08M5ZLtNvgDQ3VT
	 6OJx23LLjJiJS2rcBdRWVv9PcIxPnwz4B1dqVIXUGsoHezmtj9d16VPRL5vF/orryN2GD
	 0NBcv30xafZnBMiT4GMw3w+pjmih4SLlet4uuBDF3oyxpoBG6bspxnDpnhx5imLcJ2UKu
	 X6bdstK7citSlYcFmZqRLcdhoEeLEnTxrgx/XVvGNxtvTUBiUAHPVanSANcMM2/0M9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
	b=Jtnk2tQ5L/+NVmRgOEi+7zNeTAhRjH5KOUBZTyGt+EVDxpTDsTTgUp3f9cHZeST+4jdd
	 gANQDhGi3npUbg40GgFSEjP6LY/yUGhoeSluWuHCj3TaDpdH9vUaFneP38Ml+BcrcFkCw
	 UNoQi7i8q7huqWF2Gpr7rFEBhGykCeKm3Y7RMRjxHtiEW4Q6M9aNF7KUUuB1TVOkoqXfs
	 3+KfeFAry/0bSWHip9AutamkdLVld5v8/ehxNJAWrcOPdc92+Nqm2VxTyaUPIz2YNy6Gp
	 k3xt5iZovDCLZkiUj1a9DF0ejPSmk0lzotrE3G4sgBoxUkA6afDrVR8lrpVJbKl2SzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DkmXwj1L;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E992606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E992606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DkmXwj1L
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38644aedba1so21426832eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796195018; x=1796799818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=DkmXwj1Lqh4DyqpidOTcuXdqiZhDDeinHtrq1Xyc/mnCHXbKztS503sN3M1Xh4jGhG
         wWNyJL20qhhDyEScjBAwBhX5KzWqr8KqHDEo2GeEJAtXc6TcoODErn/AtAVLzbJfEIMv
         Z2Upbbdmc1ToaEmigXnyZ/DSsxGFV+BZ/FW+otWoxvLW1pZDGNZakPVI9ApAukIrIXgo
         /tpjvJkZ3XilP8yD+gx7cXYCP1PvddVz6HH0yFqBuPwgXceLJBpgzEP0EXtBS6QQzs5l
         nXNKIbq3ZtBGQv1TAvyUJe7v7klqPTX3ilfVmNGCtdourd+lMYi9pHRSm4dFOoTYK36Y
         Po4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195018; x=1796799818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYLDQ+yf8AHdWNChzIaxivscwK5yCyOEEBVUQLHdUIE=;
        b=yLsqV0Q8ohjw0209LG1Hc53i8acvld43xrwrDljvJ46sC7mUdSUbU2SZRhivfQUUT6
         h1HhNzhOMz3Yl1u8MGAdZ22rCJ7kOJ6Bzehh+D4rqSdx6AEVVollDQwJzi1rOl+N1/qt
         Mh1Fqd9G7jRAPKznySNbMbHvX2Nu/tQ2WNqXIB9szNZwc6169K37XLBMK+A9Ba7hMdWo
         obNpz+bD4pwTgzlVIvVzGAjLLwy/LoW1FHWj0YR7U8A6EOCe+65Ta1lC0z/1QY+SeKQi
         Zt1YZh8fZKbZjZkMVkPR9LSdTR6IZxLWNEh5o0AOc4ZaJqs21q8uotSiH6B4v56BfNT3
         n2AA==
X-Forwarded-Encrypted: i=1; AL+hErHYXK4uDHEnAt3A6aBohD4DbvYHDEZRddk/SI0bnPstOtpTOYCp5W4t4+7Yx172QcqueRfLG9eDQdDlG+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2A7wnqnww199Se2F+1AO1fRMZubNM+yCVCmfw8xEbI+IlCFiE
	HZk5QPVQ1BwcIjQgAT+JlcnL/4uIpaWm8SxOAXSg1d+7wcdFngBegt/8Djmy7Qwl4lE=
X-Gm-Gg: AZFdTZcRbcOmM8JTrKmSStsyLatE4k4gyus5aay7T7XA9I8Lx08KdBrB7m0QGs5wD8g
	a2Cf/hA2No6OCVqAiuL2FmUWX+YAdIr4EHnQG8UTugX6hABH+dk+T4PMSBwL9ZocVpQRfwaGA9J
	s/6h/1nzEMXxXON07fjgKOEgn8JnspY9Up1mNBvKCq1jjFdOrtxYpIynPMuFi4HO5cAIqGjA4Mp
	uyRdk9oi7tZBsvVGH9eVSkGuS5LCSChGNfHpGI16X9zIoM6S5lBh9Dy5CXKeV5xIWaDMmy7efD3
	6qsqV/Y4+LtRH6PxBvQKJJCj9tFS7v8GnqYOxTNTBO+SKMzkz3IiA+y6SlXR3VC6ZmRC6FDBzI3
	+U9tLg6gA3EPGy4r+Y97GaMbgE552VqIIsBnuffz0QgsDOLf3kbDHeVb7pOzFnIsuEC8fuDo752
	HwjXnkU3Cnr1wZbsejCIenlVzl36nFV2yd2zwE6Z9NOpTXQdERKnE//w7JN7LDvQFUPDmcmpDoA
	qmcdzbp2XdmejBluxB11M0F5YwI7BchowjXM0cmoMRZi+wY52DD8B6oM+4Y2Q4YqwAbpvfld0A6
	Y3FKmw0iFW7pTlvUVFrliXRgqTPqMB225ANyVJmcFz4lS+W5WV1MZNDbfH2cEudE8uL2xFJON1X
	HK/gaWHL+RkYLtewweZ/UXrJOUYE=
X-Received: by 2002:a05:7301:6405:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-38570355b25mr41258847eec.27.1796195017938;
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.03.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:03:37 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 08/10] MAINTAINERS: add RISC-V SSE maintainers and file coverage
Date: Wed,  2 Dec 2026 15:00:12 +0800
Message-ID: <20261202070003.42491-20-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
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

List Zhanpeng Zhang, Himanshu Chauhan and Clément Léger as co-maintainers
for RISC-V Supervisor Software Events, with Yunhui Cui as reviewer.
Cover the architecture entry, firmware driver, PMU documentation and
selftests in a separate patch, as requested by Himanshu. Also add
coverage for RISC-V firmware drivers and the architecture selftests.

Link: https://lore.kernel.org/r/as79MHtNYd-VbUug@hu-himchau-blr.qualcomm.com/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 MAINTAINERS | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..c2d283895ef4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24060,6 +24060,7 @@ C:	irc://irc.libera.chat/riscv
 P:	Documentation/arch/riscv/patch-acceptance.rst
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/riscv/linux.git
 F:	arch/riscv/
+F:	tools/testing/selftests/riscv/
 N:	riscv
 K:	riscv
 
@@ -24072,6 +24073,13 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
 F:	Documentation/devicetree/bindings/iommu/riscv,iommu.yaml
 F:	drivers/iommu/riscv/
 
+RISC-V FIRMWARE DRIVERS
+M:	Conor Dooley <conor@kernel.org>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git
+F:	drivers/firmware/riscv/
+
 RISC-V MICROCHIP SUPPORT
 M:	Conor Dooley <conor.dooley@microchip.com>
 R:	Valentina Fernandez <valentina.fernandezalanis@microchip.com>
@@ -24128,6 +24136,7 @@ M:	Atish Patra <atish.patra@linux.dev>
 R:	Anup Patel <anup@brainfault.org>
 L:	linux-riscv@lists.infradead.org
 S:	Supported
+F:	Documentation/arch/riscv/pmu-sse.rst
 F:	drivers/perf/riscv_pmu.c
 F:	drivers/perf/riscv_pmu_legacy.c
 F:	drivers/perf/riscv_pmu_sbi.c
@@ -24176,6 +24185,20 @@ F:	arch/riscv/boot/dts/spacemit/
 N:	spacemit
 K:	spacemit
 
+RISC-V SUPERVISOR SOFTWARE EVENTS
+M:	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
+M:	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
+M:	Clément Léger <clement.leger@linux.dev>
+R:	Yunhui Cui <cuiyunhui@bytedance.com>
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+F:	arch/riscv/include/asm/sse.h
+F:	arch/riscv/kernel/sbi_sse.c
+F:	arch/riscv/kernel/sbi_sse_entry.S
+F:	drivers/firmware/riscv/riscv_sbi_sse.c
+F:	include/linux/riscv_sbi_sse.h
+F:	tools/testing/selftests/riscv/sse/
+
 RISC-V TENSTORRENT SoC SUPPORT
 M:	Drew Fustini <fustini@kernel.org>
 M:	Joel Stanley <jms@oss.tenstorrent.com>
-- 
2.50.1 (Apple Git-155)

