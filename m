Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916497;
	b=nhhfbpi5QYWfRc/2x+Lak4AMde5am2fY1ayExGieUcxHc1Z8g24nzrdT3/ZSJVg3yx5D
	 Zq4yPHBAqO4jp2qoiHGq/3KTIFLMkl9OoAIAfGGw/EPZN79IqAYuVplk8iQxk4JlldSVY
	 q95rr2x9ViZuDxChG9K7dZ7fwzLx1I+fIFQ3+nBIHAJJXFX0B7gg746oAQJxAKEK1qCsE
	 58+yZrN4/hMWMuZ7ForBNE3Siv2vQ/W21dLzcg4Ins2KAXxnXKlENn4KYLEULxTf27cTh
	 ZADKwLbT1pTVI75pKItrOgb1pYODAgHaKG8nYnWWO1sQdTMxj85PblhB+bmXUfky14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
	b=XH0R1xf3EhSp08Dg8RQvV+0KCzq8DFmt72ONDfMHJ7kMeTa3KAmRkLBMDbGbaJ6cI5cL
	 b0OH8KC68Z+Nxa0p+LsflzgzZCeED94FEv3UIDjBoIvTrab60Y3GE9j2/xORlbVeWb/t+
	 fh2K7MMk7gohLJVE8hYJG/4Wz05LfN81IBiQNBIGI+HZnuAe30ESW4DQgMn5sicmGcvd8
	 aiyyWVeKaTZ03gRDJ+sEK2K0XRM91tFiGqVF7itbv/LYbHZNnKyte9wXqWfRFU3cKRMMe
	 yYMsvc873kUWbcLaZhWewx55oFoC0hdrrapw/VAiKRWJaVf4Ag8hUGWI795LViqDQvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvPOTWNY;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C6E606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C6E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvPOTWNY
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0621eec70so19847915ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916496; x=1797521296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=GvPOTWNY/84nqvXemhPILmOtZpSe9y0Ko6MGp1hgfuGBwosmrEq+CqzxKA5uqhU32l
         YP9CWLaKDIN/x50v/BD+0DpDdXxy2KlW6nATEiskFG41o2DiHxcZzU7CnOLGMhsLelZm
         BgZtVlLVneqLj795A4ptslLFE4sQfl06prxjaEuQqJ9qS0ITDsxyhOFwTWbtjsFMIHsz
         evPFEe7864jVUS5vNk5ENvA1r2WHiUi6lo9GEV49oRtECKE2SOvhovOfrgDfiF7MBYTV
         /VzFNPBN339IYUzykhm28yrBz4Xk1HS2CLseMbjEJbmFocV19GuAuDqgwo3Pi5eS1IC7
         03JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916496; x=1797521296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=AObQUMNXw8mAfD3HSyd/RvYkZCMwLYzarQC5Ox8RdDKYLM4zVBudYkibCrxOsc2BEh
         8vCLbhhGJ5dbMBBkqCNW7zLl6BIS404adGAAXrKLyQKckfI1kcM2KBT6IxWlidSElRcS
         iB2IgpekBgn/eqo5GDO/m6HNLwIpqDuN7ejSVAG+/AFaJFjMWIX11tZc31tLHypvKCxv
         uvOD73u5sJcDoRf5xNNe+sr2wraAN1uaqCv6i8bi9dzVthoRPBAQNtlpx/m0KA29ECqK
         HLQzyQQTFPyhFdKhkTad/joA9nrkDz/8XOYdOBYv6F0gz6HJ3wk5IJjJaaMe5wDBtrgS
         L6uA==
X-Forwarded-Encrypted: i=1; AL+hErHU/E5dFOS/1iryJIWZx1WAoLbM/8/7Ss0rNVnNwNwn9oU+43XGoQ8jmF/b4JsCvlsi5P//gcVQ7oATkvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgKXYIlKDMfbdq3Edk3WWUXgjhaJ5lvALpPCqzBL1lNXxOwfpH
	WtW16sAXS/g20zc2z4bvWLyMnGA1mBBdFq+TyFXw9ABeN7Mwrotk7WNH
X-Gm-Gg: AZFdTZfWS4YSx6UaTz/Z1si6mE/fDYjP3CuGDvvsOLmSNgI5K+u0D1vFbDK/n5iMxb2
	NbbohSR9MKeSX/L/Qd6t4CyTwrlByEeY4Ry2QbLGAORhJBkFl2GyB5I/v6yl4SwX69viwSHko20
	wpIiIWoINqEQi0vkdRluA6ohPaFXa8vZqyrYvJRtkgoBD/uEzYPKYX3F/RzH3hPzpd74jJnuZj4
	985w0Xffd7D8vWEo4wI50ySGdt9V7McHe2i77qSY/b6N6V71Ug2a90aqnN6XmxgFTT+dGWTtcMe
	pq+keaDIuFsVYYVsRbFuWVebW5d/KO+o3dVaJrSBmLmCXPeMbpSibJjbzf9/JRra3I+w3RZwoJW
	4zh0COQ5Gxo44gC7B9kSiiggP+0Dr7RYotTZkiTdafOd12OGTKKsYWgV0zJ55aBINK7kh1y7CW7
	CoPZSSIWgSFvk6/etym7cUcHRGoeaGxKy0pPuAzpcN3Ov/QTeZFWVJOAqdjFdgi0a7cs+q0M3Dm
	/eV1slfacFe05TUxKfYIcuOIvBv+CLqqW7bWBFEcakgyNHK3Q4tNF0KbWxE7jwhrddCysvCWe7L
	37iCS7wBg5cS34InyRvXKg0=
X-Received: by 2002:a17:903:350c:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f42c54e7dbmr74670515ad.31.1796916495951;
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Thu, 10 Dec 2026 23:27:27 +0800
Message-ID: <20261210152731.95070-6-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82cef..bea5ebb5ac874 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -331,6 +331,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.47.3

