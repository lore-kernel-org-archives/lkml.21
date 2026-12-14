Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274883;
	b=xHJylHceazsQzoKvuxyUtzK6Fg8a0PXMCSVrXuIzg6w/g8kGezVzTgvTj1AqnlhKXs9+
	 uvts2A5Of/RLOr1H4TB/m70lxCmL37nFEhLh2w9/dAt782lHPUmygcZZxrkv3DxD2cPrC
	 3OySIjDEv/spv2yztgQllh3nxDAGdc5J8fUJVO47C4MSIYA0QGgxRANVCjs1cZIsbE44z
	 yIcNVthFWsL4Cd7S3KHcT6Rah4SMRM6NaYyLGOCBXIfK9epK4iSysaMLMXs/WyEVY9vYi
	 3O4nrhi9QuawZjLHySIw+BAeNyKd+pI+ybllwJNM5TaPODcSjgAzVBfTS2V9yd3+Cqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
	b=AGALBtXIN4HhP92rSN9b1W0lL1l2H4U7e/Q1QEB8ZCq58wbeNXQ5oI+aThR/uFs6zCaw
	 VR+TH/pAIi2uFMbVT+JrccFF7BycSWXKM+JFEp17gm1ZOaujIQR7ANVcWtiKNCsGsvsJZ
	 kkisWwQLHnOGFcpwbge4jHJyzDyu2YKuvkAWVU5tvUFVgy/2R2F6hJfQOXnIE70roRG6b
	 7ZpyJo/vTHZ+DiM968DU01MXQTy0AuGeknCpFrHsJV+a9/BgQRNmjdjVQea76rc70OB5Z
	 AEn6oR4d0LKx3n7zrbNGsSk7VSQuzCN/TbWU8QzmD2Evso9d0xMbPW7CewtWSXuU8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LgNUoEws;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773AB606A6A2
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 773AB606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LgNUoEws
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3be03de8so409203eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797274882; x=1797879682; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
        b=LgNUoEwspp2+sCZlZo2K68GrnIBtpxYmG1KOOEuhmLxX2zYmpTar+dGLOgQuV2Ccd7
         x0hHmTUkJfutqzKRO4YXRH4P7GADwBIpH1XnhHkQXRSYDn74p2cUkySNqFlW108uUywR
         JwJrFSkIMkWv/PCnYaunAAYtUvohpRYdzRwZuQsgYoouVQi8B+FUkeRd8VaUiJP37YhJ
         zz0rZaox7ook8IHC60DSmQPjOrqRJMyyawVs57sywHyTWHzXrO7CLIPxihyMhCCf0clM
         +XCgYcam/v2qaGf0BaqBaVhQ+ctBRrRpWksJzUqut6Yx+9kX49GkBKh8RJd2yRWCtN9g
         7teA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274882; x=1797879682;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VtXCzUx2MWpVuV3jHH1zfWbq1oCmkE7aI3UEPgk3YI0=;
        b=e0q2mZnRnliXuTktJw+TBthhHWLjjqphQh/td5YO6ZOaiW0sVav30Vs3acBf0AycDm
         YBzQAIYbhxmWk/w5ZJ38ZYvzm9cSmUYKTdsdSSKWTFTHLv3Xn7vGGvmqEn0P43QpOmmx
         1Ay8/zOpNJ6fXC+EIAiSmhpn33wQRcELOjkQ78CHhmQnLa5robtDT5AnF3lbS0wZ3CDh
         XWnQS4/3m9QBS5nonfBw3wNZ1b0LIW7fKBwXvNV5kEBlFgXt2t4sneYv8GrGF+eeaTnw
         eJMI5w3DJTT+1xZc2Z8kZ70LM1KdG80+uTGgBTIjTPdQp4QDMvdi33flyeR3jNSzUKCY
         DeNw==
X-Forwarded-Encrypted: i=1; AL+hErF0HxPd0j95rH1tcSwKZ84oEMiYqbZ41oFpwN6sabHMpSfRDX9wgE2Ec2VXqvOH2XWsxzXpsJcw/31q6KU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7qEZFssJMk9lYL7HNKZYTkr1qj17TvZhIpeHLC8647eJhZg5m
	kcu/8vTVi9nKOwKepNbNF2nYFjqd/UzRBcgD/+x0dyYp8Z2wQUD7okHcteAg5WEa1mW9++F9RzR
	OQjp6wW5vMg==
X-Received: from dyw27.prod.google.com ([2002:a05:7300:881b:b0:389:e839:7f8b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3b07:b0:386:bb1a:bd09
 with SMTP id 5a478bee46e88-389fc909177mr9245662eec.12.1797274882048; Mon, 14
 Dec 2026 11:01:22 -0800 (PST)
Date: Mon, 14 Dec 2026 11:01:12 -0800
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
Message-ID: <20261214190113.793840-3-irogers@google.com>
Subject: [PATCH 2/3] ARM: dts: broadcom: bcm2711: Add AXI PMU node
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

Add the Broadcom AXI bus performance monitor node for BCM2711 SoCs
(Raspberry Pi 4 / CM4 / Pi 400). The two register ranges describe the
System AXI monitor (0x7e009800) and the VideoCore VPU AXI monitor
(0x7ee00000).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm/boot/dts/broadcom/bcm2711.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
index 5e3b4bb39396..f3111e562fa6 100644
--- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
@@ -106,6 +106,12 @@ dma: dma-controller@7e007000 {
 			brcm,dma-channel-mask = <0x07f5>;
 		};
 
+		axiperf: pmu@7e009800 {
+			compatible = "brcm,bcm2711-axiperf";
+			reg = <0x7e009800 0x100>,
+			      <0x7ee00000 0x100>;
+		};
+
 		pm: watchdog@7e100000 {
 			compatible = "brcm,bcm2711-pm", "brcm,bcm2835-pm-wdt";
 			#power-domain-cells = <1>;
-- 
2.56.1.987.g2ec0ab4260-goog
