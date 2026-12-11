Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016401;
	b=brHoLgfzX3HNqvui3+cbYovFqKwAwOfn3p/u9Ekz/bVMVC9VWPBRA7KAxM+DC2OcYTGd
	 tprkMcclPBBSb6NundmwGrtu8w/wxsXFsnWbm2lVxiYgvyVIggjKW+Ew6xOQb+Hz1GJNN
	 XYMlUMkDxYrVji6dOu/dq+6gXDYY2ppPf40HNuTygT2n092Mybg+y4o8iwEezVKZZ3VG2
	 DURGbVWGtrmshc1eBcGjs6Xl5kqVQeimVcLsVyfWq+pwBFYqbe1foXQSRKcGotxb2N5g8
	 OY2CIKISZmXoh4whkxNGZXTtjWA2m4/zVnMsxnC6LqZtH03BzY1/B1rIKiWf7mM1mkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
	b=uiCtl7t3BtpwAF4KSfmHDujM69kRhsL3YDu57/xkw7KVBIjZXK7IiNcMk4S0e+/nW5C8
	 8S3bmZzyK6s19IF1AhJj3XVMOgTTPhfkMujl6nje5RqqjzU35lke6LFwC1/ReDQ6gYrY8
	 n7qCbIKLVPJuxhbdFswLgh2H8gGn+pwEilIwZOpzNzxuJQPGbqkSTavSZDNX7WslSOyX8
	 CEnqHB0xE9fcFYZYVdAt/gVkaIdWYOXnoOp06ZdY+po/PQlAlsjlEjK3/nbEnzwrn/q86
	 XGxpw39W4mDHFf8gAZ8KmG+1JY+T/axtofdVeWuzyQy8msZOR1jdOHPW4+WWqrQUXBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CnQvtuKN;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E399E606A684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E399E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CnQvtuKN
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso1067805a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016400; x=1797621200; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=CnQvtuKNXVifcmBAW2jfuyBbqLTpOAMDExHQ4ctg2q14GVJAJnO3KHNMlQC5LFEKyZ
         T2zCyyLNE1Arx/qSVDspSLb2SPbIPieXA+qZRWrvGlHrZVFeO8I/5fCEwDhjTOC4ZXqa
         bhFOjqM939FjgDSGJoj17Kd/2okYlGx995LCfRzpAvVvHkmayLePpObslgmmk8Ub4aKc
         xgKF2UG20YGP1WR7vXuphKxYUmRL5zMe787EL4oEexu6/nGKMaPJNKlPbKTYsmOPrB++
         aGM4ICFPw6CY3n406/RSYjtIVzlauhnHjUP7FahxaMhzGgRt+CpXWH6CTWr4SHpj38LO
         +pVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016400; x=1797621200;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpHU9Uot7FP81ah8BZ4cjm+vwJcgyzPIOwDfapgUMxQ=;
        b=h0iLejpjccbiccA8974rheXdNk+OQ3b/0kOB4mJaYd7MsnMyR8zN2IGd3ggRbzLfJF
         ZtC/+Biu5xhUPLyvDIMhV4D1S6SPND5caO9JxR2ZtWINmB3id7bWG8+6u5cniL2SsAin
         FCREiPllqorXm1sifbCvnz4aU1/Wq3DgisTrgNPRAWXty8umvpX5CDpW13RqX4pBaV7V
         oJzxwa4pdOD226PXwMKDDL0rMtuf72gqGEOZhNO+DOG0KTQYaSYcP0LjnbmtN++s5uDv
         idmdotu24xKQRSW5xQ7Kgcu1GS+fCvAGDwhuPEJB77KxooqGtCYQumNCiSxgmaALSI/0
         lrlg==
X-Forwarded-Encrypted: i=1; AL+hErF8nMpFF5fwAVYDbFobKnRHWxBAWdys2bg7bNjbUKCuc1FM4rppQpbNS0ejwsrzrB7JBM0na2dgwrgieBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUOVM47vmnnyro1Zn5Vj2rfmzZzasnGMELuScKHCYAHf9yBuPL
	d3ZS4w6zuKtNMjBkJpGM1ujdgouV3nBMo2nCQevvzjFb3LZf8GiiOX/UJPxtes8MUxkib6Gmc6u
	R9gVocmZjBSn62I43sPds1g==
X-Received: from pfbgo14.prod.google.com ([2002:a05:6a00:3b0e:b0:88f:9775:7fcd])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3843:b0:3ac:9669:8461 with SMTP id 98e67ed59e1d1-3b8c27fd982mr1848239a91.15.1797016400000;
 Fri, 11 Dec 2026 11:13:20 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:15 +0000
In-Reply-To: <20261211191316.1122535-1-ericchancf@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211191316.1122535-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191316.1122535-2-ericchancf@google.com>
Subject: [PATCH 1/2] dt-bindings: arm: coresight-tmc: Document ETS configuration
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Document the Embedded Trace Streamer (ETS) configuration alongside ETB,
ETF, and ETR in the Arm CoreSight TMC binding description. Like the
other TMC configurations, ETS uses the existing arm,coresight-tmc
compatible and is discovered from DEVID at probe time.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml b/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
index 9dc096698c65..90946d07d99a 100644
--- a/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
+++ b/Documentation/devicetree/bindings/arm/arm,coresight-tmc.yaml
@@ -21,8 +21,9 @@ description: |
   sink.
 
   Trace Memory Controller is used for Embedded Trace Buffer(ETB), Embedded Trace
-  FIFO(ETF) and Embedded Trace Router(ETR) configurations. The configuration
-  mode (ETB, ETF, ETR) is discovered at boot time when the device is probed.
+  FIFO(ETF), Embedded Trace Router(ETR) and Embedded Trace Streamer(ETS)
+  configurations. The configuration mode (ETB, ETF, ETR, ETS) is discovered at
+  boot time when the device is probed.
 
 # Need a custom select here or 'arm,primecell' will match on lots of nodes
 select:
-- 
2.56.1.987.g2ec0ab4260-goog

