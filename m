Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274882;
	b=sQQ66gb/YFlCWwWB8gMVGZrLTNAw/pokx/aPZpEkfoOeAln99hFxVRWJsXi9iVsAM2Rb
	 OCMNftgOk47Faq9ZE+fXc2rOcdVzX8Sts9/kGqEmQxQNUWqE1v3tlaE7d3RdU/0XJ9J1F
	 BChAkSpSyUgOHGRzJhDWIl1Y5LSiVghA5b+QhNjnpjdSgMyL/DOSsVwejCMjvhPJ90d8i
	 3ajlQu9OQ7ZjNhuRiblhZJqKGb9+xQ0f2GCTJ2T303LI7MLJnx6lioOYNL8cewY4s5zx5
	 +vQYUU+tjpmfGPzo1km8G9ei578BqTIp8PmwrdwNirouvqbehnlEAJWhernFZHC8lvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
	b=swhuI6cH4HpYK5SMhkN50iUj+I+r/zCFEegyFREhOCPj1QnTT7NWC6XXO0Bp1CakOTxL
	 ezocfS90Qc20G6T2i+0cn1MeY52tSO4JPjimpmz0kgt/YOHXEd2GJ/ftTNQV3JUnydiYe
	 ATPCPEEJI9NzupdNvR2UbzZ1/JAc3+SBuaIJb1RVL7+/vgtGH82420xLjAfQ5w70FPFDR
	 GKRy6iFl18IEuYa5yAFoQofIWNd7NO7N3esh7VOViUOmgV+x9RvSrDJZWxB1nXIgEQruG
	 yGfrqAthe9FFu2pm8PKTzenzcpktxpUIGNoF5znOMG/vvUc3BmCzapKkrG+AKOaCJUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BOIsBxzf;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A52606A693
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A52606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BOIsBxzf
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-574f8578e48so4593389b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274880; x=1797879680; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
        b=BOIsBxzfro+Ml94VimnxIquLlCiKhe5WtkfH6zTojSt68mBxHrkJbc1RQGe1qJWcLV
         AGYy3SsnQMXfTKDAoySRnKrbQfbS5ZJ1g/WZO1uChkOl+NMfV2Zr9eSdHHV9tBpyZMMk
         +dlqVaWFEP37mmTKdNST/ik4TSdHVICsoXOwObnk5JbChjQ+53NMm8ZEtIWrtWZ1Ujj9
         4XRiFS0bLWsFUKh+tTFpw1s4mAG/EllMtuy+PVQnG7ziOv75vLOGqFUZoBiGSkI+nsaG
         Uo9/R7pfRYlSCEq319712znI47Z2ApCRPeoVarvME5rU6Xfji2HcBPDAbjBvP1JBGEgz
         wYHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274880; x=1797879680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ms2lbWRungHnQa08b9wWmdwwYIKAV50TVe0+olnObF4=;
        b=YmgP9NNeLY8rsP71MzdDHiTXJRvFDccPKHQVjBLhw/xaC09otnF8nneADaueve+o2E
         UJrAOfj7QYkPygZ2uchxHXX9lGG3exWilyzBcDo86Ig/pprRigdjAxlnYw60R4baEtB0
         7gByPGDoNg9C1BLA4OByoJTXg6k6oubHf+s2Dj2hFSA3C6TA1BlVXSwlMCfy1egmWsFP
         8X9QKLSPE6PE0LP+LB9WAVmI2nyVuSgNPplmEVqTLPBTeKuBEul6kM8trTVhK8ZuRcH5
         PONcxzwZVS9lcbR/8iCPLmTy8aheq7Rk4wsKKkk1PXY5q3qyoOOC0n4aAMEBBgcDvkK3
         3gNQ==
X-Forwarded-Encrypted: i=1; AL+hErG0qU06F18sZqbydm5c0Ejk/4t2wFIvDF0cr8ONl2TK4iSvreNbx1X9vlS25gXjz2u9mogpcvH4i+g6G0Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4I3iWV727UsGC7SGXViCRjmEZLxcjL/5w4AonOZAL+UM0PIbR
	CQFw+ZvEZWQ6o2uO2vkdehH0+cKdbRCnfK3UP2DvYpNfRhD2FNuDCbzrg26v+39QkKYEYafXSLz
	RHIsWAuHixw==
X-Received: from oijd7.prod.google.com ([2002:a05:6808:5c7:b0:580:1469:65da])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5193:b0:56a:dc07:f216
 with SMTP id 5614622812f47-57fed857a3fmr7945361b6e.5.1797274880346; Mon, 14
 Dec 2026 11:01:20 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:11 -0800
In-Reply-To: <20261214190113.793840-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214190113.793840-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214190113.793840-2-irogers@google.com>
Subject: [PATCH 1/3] ARM: dts: broadcom: bcm2835: Add AXI PMU node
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

Add the Broadcom AXI bus performance monitor node for BCM2835, BCM2836,
and BCM2837 SoCs in bcm2835-common.dtsi. The two register ranges describe
the System AXI monitor (0x7e009800) and the VideoCore VPU AXI monitor
(0x7ee08000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
index 39eea8ce1058..9976d57dfd81 100644
--- a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
@@ -49,6 +49,12 @@ dma: dma-controller@7e007000 {
 			brcm,dma-channel-mask = <0x7f35>;
 		};
 
+		axiperf: pmu@7e009800 {
+			compatible = "brcm,bcm2835-axiperf";
+			reg = <0x7e009800 0x100>,
+			      <0x7ee08000 0x100>;
+		};
+
 		intc: interrupt-controller@7e00b200 {
 			compatible = "brcm,bcm2835-armctrl-ic";
 			reg = <0x7e00b200 0x200>;
-- 
2.56.1.987.g2ec0ab4260-goog
