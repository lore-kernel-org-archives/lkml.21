Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290526;
	b=tBeLhmOpXtCbku73KdL90H+McDV1LtpfoF8TZbSaed6aAfJ6QhiPPRKODsOZ/gg8oGxX
	 njkM27B13dBzIei8bJkb5LaeD9h9UAiCOb/f5U4sPDmjJJP28FR8SuJ4xrwfpOoyeLG42
	 1kjw5tmbRPxwFtb9ayOt0vbY4Nhw6i6qlFssnb2KrkRLlskuHKt0gtu0wGCH0leahIL1F
	 4/gCs2yr2HhdytBV30VonT16okvt8kQiq9TnpqOSDo3YDpjghKfV4NY7GP7VDfnen45UF
	 fRF980K8zxcDLDiN/CKmAaSkL8xtyyDQLDtPviSar0LUGQ1wBfEGkbQXeYjWD3qioVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y/zaCzzc7zes4wMabpVtEiPKV8/vXr8bM1tdHCHoLv8=;
	b=CTWkjF3xl/0IXocmVYYYGUTTrcLqPJeA8ScINKky0BSLpFAQkPIleu5WkVAi41Ot0ELU
	 AyRpCesbFVSYSyzKtkdXC3ESY8pMEMU8Y5RBcuQ0pNQQGrzLMVVNKiU4g04DYlegjRJaI
	 /YDMD5AagyHJhcA8gD+tqjMszbTzsV6B+jO0rM5k+nXCDYjgn3KVF/zihz70YHsZtstqg
	 bPIF4emd3wkBAs+kr1YmxXdzKVfdr1YtAY1XkK3H9C1wDysBbqpq5jEDofusHGMIoDGmQ
	 6tvumWw4F0wcEeY6fJ0QWokH+6swtn7e8c30k7isSNHjMNnDnLTyIGZht87O+NsRA6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PGF4TxeP;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D48606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PGF4TxeP
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c3441515fso512842285a.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290525; x=1798895325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y/zaCzzc7zes4wMabpVtEiPKV8/vXr8bM1tdHCHoLv8=;
        b=PGF4TxePfLugx4M/xi6n9+ITNRo283fHqJE0o+j1TvqylD1hLR8e1eXaq9dFhJrqOl
         YlloTAdKBNP/Xnkjox8gI5o2Y6PKi5+yrfZCSjf9Q8z9RZ2rqu3B4NsUglSZqr13Qhcf
         nr26mv9UTMFo0S22cPAPL+D+TM6p3M46B4mA4ppxFD06O5wXdn4s6TavUS/+OF2rDCk3
         j1TBzerD3RE7qjeV1pO2sN5sby4GhSj6erm67To7cjNgfSjCjj1gDTPyV+LYsGkFYRl6
         NEAvXjZ0t3gbISoUoBurIHvLwJKywc1hohlf3i0Vn8f8F3jVi5dkNKSQgKl7eF5w+Xmr
         9yZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290525; x=1798895325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/zaCzzc7zes4wMabpVtEiPKV8/vXr8bM1tdHCHoLv8=;
        b=vvzPsQ0LKuARV4xVmZONbpmRZdMr8nUx95KwV+L2iJ+6OSYGyYOtpsODqMcxTgfbhq
         CMwteBoFrFc3+YcuVas9DtEYvyyQ0UOd5lxHwYaL7EUxR/LM5/e2rYsWI16Z+ZUIzCqA
         MYl6MLS3Nh8sIj6pQsitdQjlOETCxisSkGEBmnjN+1R52kkjmrswsd2RiZclOXRhjwG2
         R+zuhxslWC8kuBGEjGfmDRORP+VuEfHts3VcbXQV/f5mIkZcgeDnR594xI471eyJIwcb
         +ZgJguPnSfWBP/J2934k2isRYApQ0O0N0EftPnBS/pjB2SzMw+kmR7WkwpIIV+ToDfOX
         LDfA==
X-Forwarded-Encrypted: i=1; AL+hErE/tw4XDP8NycKEJ9C8AoLLIDPegQejy61vNsFVtA2kU1VBCcTX2i7c3UjhzAgyXqhPBv0wzVuyssSmhWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM3fhHFlQ929wOK99sf6uP39eHVB8HYwfIiitJy6+8+EYCrq9j
	8AykKsbRfos1xnpf/hYcTvzCcDAzZgaclr7eHaS0AgTzwky12tAESAuyTuF3ksXEw/c=
X-Gm-Gg: AZFdTZdYOV+rC7TtTXxT8RQgM8jaoeFi3zGEiHhUz4arXaSl54BNT3JrF+fDlSgrf/8
	HyzHwUmTjJuxsvuEdXElxBy/nsayGWy/rvsR5J3mmhDVnHH/0DtBAMo2LJc74HVrDfmYs9eZ/f4
	4ohNltbuIjtHh9owxHnKiP9Le0HOS84SPcO6Sf1NzjKLkcRwYgRO1tghyuJqfCTe2iWHEHN0GZa
	x5YI7vN33wriJdOiLJucPzXvkG5Rkiyf9x7NYB0GrjOddy87/lF9BpQqdUjkNTm9eNM117drcrs
	wFhrFNdXIutOBHmpB9z5a221Nrq3HlMxlAGTAy2I60LUYwjCaXH8IouLCPEP6KQuzUmhzFJwiMb
	eGxPK97cXDmXa1fuwC2y9DUDQ6ctLWOFHaHd7TrX60+I/Znv6AA5j2xbqex5CpOAHQaM1tIbAt+
	qZsk4uvTxybuKTVbwLI6xdrqWjS1w00V0n8EXSb/bWbAq7YFDVJWz4G6XwHGOOcUo/bIK8vM3tJ
	M3xkULyqB9rlAZvIuwHeXEgLpRcLN5urhGVCNykgERYKLI0jBTp/BDleCXWbeTCxs4IdWgaVpzi
	hB3D6yb/y+GAXNGR2IYwLGsFFRI=
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id af79cd13be357-955a225818emr2648280785a.25.1798290525390;
        Sat, 26 Dec 2026 05:08:45 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525408749csm1637072285a.29.2026.12.26.05.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:45 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: hamoa: wire aoss_qmp on rpmh-stats
Date: Sat, 26 Dec 2026 08:08:43 -0500
Message-ID: <20261226130843.25875-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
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

qcom_stats uses the AOSS QMP mailbox (qcom,qmp) to sync DDR frequency
residency counters into MSG RAM before exposing ddr_stats in debugfs.
Without qcom,qmp on sram@c3f0000, /sys/kernel/debug/qcom_stats/ddr_stats
reports zero durations for all frequencies and DDR low-power states.

Wire qcom,qmp = <&aoss_qmp> on the qcom,rpmh-stats node in hamoa.dtsi.

Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Verified on Dell XPS 13 9345 (X1E-80-100): /sys/kernel/debug/qcom_stats/ddr_stats
now reports live DDR LPM and frequency residency ticks (200-4224 MHz).

base-commit: fe13a9e3e62e (qcom/for-next)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -6282,6 +6282,7 @@
 		sram@c3f0000 {
 			compatible = "qcom,rpmh-stats";
 			reg = <0 0x0c3f0000 0 0x400>;
+			qcom,qmp = <&aoss_qmp>;
 		};
 
 		spmi: arbiter@c400000 {
-- 
2.56.1
