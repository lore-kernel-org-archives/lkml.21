Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310012;
	b=VshJyZHOFkpH5AJhZWB2Q9qqzkDpK4O8giw51z73+z8dFOvql3kjctMDfygKrf9uHNk6
	 WhOXVCxaoUuidrrlNi7An2gIvm1dSQ23ojUn5JqdebCUcmhnclmqOB7yDqbMKAqFyUyX7
	 quOgNsUt57yjLrAhsWNas7+3sJMB2AmJ/GRpUHwkNYrK6E+hFQU2LZAYDzeTYWgz3+aZL
	 PSWYtlRV0g0EkN+g2tYwoEpj8B0TQoUQ651u3jvJ3khTl/gJgp3nppK7dn4kD5vhBOnEH
	 dddjXa9MfEsrDPz2NZXGci8XG4cb9MPKjnds13H1rURKZrK4dQ70/L1i2ABbfi91yRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
	b=h5IOKFzFMvPIwylPS2TK/KgUfJStaA66IUmPsfOU0mwXBzdWt/DxTPs0cL4nM4Eq6Efm
	 Ypv/irXzWpq1GkZsW7AZ9vnJFY3tu5NFas1pG+k3NA99UUgHCB0rrBSps1dF+iGY9RwxJ
	 I91NOG33ADm3IDcy7OF5Pw9f4p9tOfP6vHKD+OBvCA2bdy2QzHrpzGYNDEbBayw75XZOp
	 Gi/alLZ1QEmASFbGg9QmrAYr9dwxt+zZmSViwwmAiz7xET3G/2Iugy77Ai0nborVwB1bg
	 o9CofmLLkahaoJzKQf4ApcNUYrk5CbxDH8LCCZxXoKZuf3FxLVgzDKKbd15Om9OFcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuiyksxq;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E62B606AC70
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E62B606AC70
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuiyksxq
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7513618a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310011; x=1796914811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
        b=cuiyksxqtsuc961tmrVSY4ir2NuCEkI1D9LMOZ6HskGfx4lfskWKEwGLzXAPnE3Ozh
         KzhnCIMHZQmI1wHbShhDZJG9JS1Ew69JqGK/wMEAF2BoMVKdblBdGdc9oairkKLftyWr
         HEZCCPdn3ThtXwgZZU2WzZVND0y4tKy39Pjv+6sRom7P+QrzanZx8q3cJmmCTT4Km7f3
         W8F9XLOrrDgR6jTY8KdBE086xUB9Qx50j78vBiiE0jQKYz4QzhTUMWzoM+fXM/S/zBRm
         ctmVIGB6xJQ7zUW6Y5CbWhlku2QSe/9JR1jRuur60V7WRu2c1P4J/8gVG/GReh6otmqw
         kuIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310011; x=1796914811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5T6B8wof2Y9sfrCFOOBvJQjlH26bBqToo2SclkwBvEY=;
        b=2SdtIutoyXip7SUGkDUzUoHwjO9a2KccZbOnpqlsMtGy4pgaN6PcnNRgaBz4+TFBaq
         5UiI9QqmmPfp3E05eDnEb/JZ7OuC7c0ku5zNJXiiJpUUwQ72n7nG9WqCK7/Ci1O/xxpC
         OUxuBmytUooiyY0vdUQQ2XahG8mX6lruIJwDKV8JWc53cCTNeiTUqbktHIBswdGZ5gz8
         1Biwalm4/jbMSyiEQxik7vqUgNtotDT7dix/81lKmoZF2TJknjz4XqJ1CiRxw5FYDJdN
         wQ8eGojiFkOUA16V5gdeg6S64vGArdwogttSJLfKdcDAqO7LGrDJBUXPK5ko9TtGUDns
         cCtA==
X-Forwarded-Encrypted: i=1; AL+hErGjCvsUwFZw9zj5/9feYSM27MDpcA4lC2AXVXcL6i3xbWi45S9FiBlA0EogfPotDCZWMNQDFqnCyfeOvZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6lX++pU5+cxkeiZ91+iikJssHh9UJy/6OibTUHMWwun5JPA/o
	ePw7WwSMiXQ3IyE5hNvBjCGzzQVRpYNNLeFdgxNQ1EnA/x0PeeRhRLku
X-Gm-Gg: AZFdTZedHbl15pXKA7HLmRP4GEqfcs6fAAGQ8E0Chiyz9OR9gIBjnXzIXvIzhBRWCwk
	faMU2sH3UN2JY1sDnsRPcNS2KtCAsfCjNmpwb2KSNdC4/YAcUFmfCCIcNb0620CU09dLAcAC79K
	2P231m5q4J07MOGcDeUhuJOEVi3ZWoWVGmdOUEVcoSITBjjTCpuKJnH2CHprXcf58VZNUnivDry
	El+B7kuncMFsNmDlhmIQNEws/mMjCeHnInJPQavfeJgFInFR1qmNgLNYgrpul9qtES/pCAKOxgh
	TupVWL1iWBkXq5RlwiFkGZC4k4h1oYqqf5pIbS0A7xavkL7lYt/zqimBiq5PF+UChTwKxR746jW
	iG+fxTl6WS00tFRWvGWshu6KVvt+QJOXEO2cg+8q5qBjECsfsHoL8WjEtyk9M0A8dkgwEAml+9L
	qgD5vFIYh0u9DbHevuG86rmnVmC+9n8TPUY2VQSbm2dGvEGKRS41Fma3OeFrqcg/J+i7ncoIUYW
	oW7P+mumh2625V/VhMfG4Y2AvC1Ip5KSovX2zg6p7yq3jZjJPaeN0K31lYIUx74+Tj2B0L22Azi
	UVJgzkNvodi9C70+jOVPtLjArFwuhnFoZ58QzuSff8TEE+VM5Z3nEHVmJA==
X-Received: by 2002:a17:90b:2c84:b0:3b0:9fbf:894c with SMTP id 98e67ed59e1d1-3b41c8fe256mr41609285a91.17.1796310010379;
        Thu, 03 Dec 2026 07:00:10 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.07.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:10 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM
Date: Thu,  3 Dec 2026 23:59:53 +0900
Message-ID: <20261203145953.1889-3-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261203145953.1889-1-26rote@gmail.com>
References: <20261203145953.1889-1-26rote@gmail.com>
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

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
AMBA bus reads them to match a driver, so the boot stops there and the
watchdog resets the board. Older firmware on the same device allows the
read and returns 0x001f0e04.

The vendor devicetree for this SoC sets arm,primecell-periphid on this
node, so the registers are never read. Use the same value. The upstream
TPDM driver (0x001f0e00, mask 0x00ffff00) does not match it and no
longer binds to this TPDM. A value it matches would let its probe read
TPDM registers, which I could not test on the affected firmware.

Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bfb..ab87d6b7ad295 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4761,6 +4761,7 @@ stm_out: endpoint {
 		tpdm@10003000 {
 			compatible = "qcom,coresight-tpdm", "arm,primecell";
 			reg = <0x0 0x10003000 0x0 0x1000>;
+			arm,primecell-periphid = <0x000f0e00>;
 
 			clocks = <&aoss_qmp>;
 			clock-names = "apb_pclk";
-- 
2.53.0

