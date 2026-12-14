Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274880;
	b=G6fxPSK5Mt+bxXD1sKNAEdBzYod8XKi1ca0EcJsQUhd+oUV7LMWkbTtNccaeHNvqynMJ
	 i4HuzjXC41eaJeOuZhbb8a6dSERLghsAFA+DoFDiEOZwh6ABhiju2Atj2570AcAzjNONe
	 YB29xxyQjdX2i6UOPpbC+GwUvk4v7JtgfzkluhbhJDkjN8rXw7K1aKJIn79s4C6OM5n56
	 6rZFnLkPNOE7A0xyiWPdUmtClCweh/kodSZ3zCabkP8AvEqdhwhvjVzvewoBfXXaOhIiN
	 IZY14n570uhqHYimnmAhR3EZeLAUYXIqLgZPUqLMxPsYKQ4Ns/pVbG01UL3/ekbLfLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
	b=oeYwiB0OU6DqIEpRaAQ7uEHryRMNvPPChWuKZEO3kZTjkwHIGx4jlf809oqrgmFTFjVj
	 wAX6LV32iaDPhVa0SUv3m1r2iIuV8wjrQ8R2kwH2Cmx+1YvOMgXe6faE+Pzplvu/4GZS3
	 AffAhRqsPO00miT7O/BkYknXhvdZap/IWC13Zgj8IDc/QoRZ6etmhfXGLdegJQhWOCTVk
	 ESOCOeuhg7M7RqeR8m+RUF8tLKuHpRBNyYX48/L+yaP2FQ6q8WITAcpMHVjvCdOJhM7PD
	 fNaf40Xk+raSY9TcRwP4elIlfdFPXFmb9yK0aocxjY3Q4RI5Wfg903r56HHD6IfUV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kooBn0b4;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D53C606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D53C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kooBn0b4
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-58032f0f20fso438903b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274878; x=1797879678; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
        b=kooBn0b4b+Ixqd6mlKrx8ZNBZ+KHmZEOTV7VDN0W8F+J0T7AZb7iky5MWzRUx0r/kg
         dOFUPmV54qeFI9YpuaAYZU0xNOmZ/G9vpW5aQV4xVFTLGS2BDPUl1qgQWGD5IbIm1N/I
         QfP9bap3c/KuUG++2Db0gCCqQW/nrips8hyWLuHiNqERLfCb+5RyY/0vdir5Y0Sh2HYe
         CWi7OmR6VbPl/umCmTbfo5d5qEHL+BIrOgI2Xta6ApOjq30BCJbXocZJhcSJYrmwBSoV
         EPywewQi+Q1+43bmwyEVq4OgHVxPEm8uJadGmsaDAAJk1Lojq2uMSPDLf/yZZ8vGUxVQ
         GBpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274878; x=1797879678;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rU1Ry70tG2RRb6VHIEGBwABtNthZESRv1/H3VuLe+wM=;
        b=oJqrfCIJTsl5CzFuMxbJ3t1BKzd64q/LvH92wfZYC15X+u/F8yfaReca4A7QqozUeG
         EKH8y50MRGEXxxrs9FJIfvfGr0luebul69x7FFcGR9V13s85xXugRBSN+sDjC4OSOhks
         t0LRG2wx2b/RHmwn6gzgV7FJgE+5hWj7zYY+W2MZyln+MVTi+60lb4s7bP3RdCbIruDt
         qNy5i8u7WrvXLdqadWpgB5mEUqRL8h4GukafhVPitj1IOaiJuXEccHBoVIcDHC4LTles
         8lXGhQa2kmv22B5KOYs30ptkQxpXxMAEJtvUjZgdYPi2MNa2Jf332rof9Vj3n4y3Znli
         Ys0g==
X-Forwarded-Encrypted: i=1; AL+hErHFuj9ri8058Wn0bmF+Tf3Xph9jojplE3OqiZiKMdOvM6qO4q9mc58DC8WBRNU736r2wRR/48ZHxDwCn8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iir07TzldFE6V7b7UXzOYXw1kBvZknX3poq/XCDe2tlAMbiIZ
	6zVPPbGOjZr42pMXWrlxUxbiK0trgg0K5rKL/O9kuXojf58y2+MjWqVsAPeFbObfxaAj8otlUbG
	byqSZDNxo6g==
X-Received: from oank18-n1.prod.google.com ([2002:a05:6871:ebd2:10b0:4a6:d38f:a0b2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1301:b0:57e:b7c8:aef
 with SMTP id 5614622812f47-57fe9b79acfmr8276620b6e.44.1797274878096; Mon, 14
 Dec 2026 11:01:18 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:10 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-1-irogers@google.com>
Subject: [PATCH 0/3] ARM/arm64: dts: broadcom: Add Raspberry Pi AXI PMU nodes
From: Ian Rogers <irogers@google.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stefan Wahren <wahrenst@gmx.net>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Dom Cobley <popcornmix@gmail.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add the Broadcom AXI bus performance monitor (`pmu`) nodes to the
BCM2835/2836/2837, BCM2711, and BCM2712 SoC device trees to accompany
the Raspberry Pi AXI PMU binding and perf driver series:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@google.com/

Patch 1 of that series (`Documentation/devicetree/bindings/perf/brcm,bcm2835-axiperf.yaml`)
has Rob Herring's Reviewed-by.

Each node describes the two hardware monitor register blocks: the System
AXI monitor (direct MMIO) and the VideoCore VPU AXI monitor (accessed via
the Raspberry Pi firmware mailbox when supported by the running firmware).
Nodes are enabled by default because the perf PMU driver performs no
background polling until perf events are opened.

Tooling & AI Assistance:
Prepared with AI assistance (Jetski) and verified by compiling the
affected ARM and ARM64 Broadcom DTBs with W=1, validating them against
brcm,bcm2835-axiperf.yaml with dt-doc-validate and dt-validate, and
checking patches with scripts/checkpatch.pl.

Ian Rogers (3):
  ARM: dts: broadcom: bcm2835: Add AXI PMU node
  ARM: dts: broadcom: bcm2711: Add AXI PMU node
  arm64: dts: broadcom: bcm2712: Add AXI PMU node

 arch/arm/boot/dts/broadcom/bcm2711.dtsi        | 6 ++++++
 arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 6 ++++++
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi      | 6 ++++++
 3 files changed, 18 insertions(+)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1.987.g2ec0ab4260-goog
