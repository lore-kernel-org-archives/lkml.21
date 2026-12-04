Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346017;
	b=BAm8Qohe2ycAk28HLW9FyHN7fx0uVbPLrt9vkCCP3W2SBvQXuT0TpuWlwO+3fVnz6T1V
	 hY/83TsBPfBy5Pmeb8bUgJTKSRYK/WChlqGHd8c4DmPIOO6jcr33IucA5SfJICnXfFZE3
	 AhIu0VkYBXDha3Ozv1R6UXeo8aEMZrdP/NeENW4pq5J2ZZpTMrKRUcO4UoAgFLBSN9t3B
	 0KkhDFKRkSz7VRadYy8KXOsk4puD4vGK+8yJ4fT88qc9jGoo3UEFMm/C2AKMeKAH0YEvm
	 KOAWPbSx8F3PgyE89e8LqaY9UMMPSnno/mMXfF42SSNEqRN4dgWRrd6dYkEovorB4cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
	b=hakMcGFtjciulG9PYz/GlGoU/0/7ktTY5nM7AIIv4xh0lYwkUnXymWY3/htsioIIzKHs
	 aHoU72oU9t7lRJjmTE+MvkXzUAeE4vmaQl4t4dyV6S7kZlapwMNbcNvElkLipmJH6+gVZ
	 7Te0xANDfaUeSYKb9NpbRmPWS2DtdzkD15bla2zALM7Whu6EizsN5Y3PQSTPmCOXek67l
	 3o58iXHm2BUZv303BITbDMzSXgXiFmBGdxe46/3C3nAjb6yXQ65agekbtUZvaeVOekv3h
	 sTEioSKspL5k1Yg2vzosAUn7Sg7888x2s8p8mP8OnQaARgrACw8kgz6rqGleyqhEtuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XZiva/C0";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B8E606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B8E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZiva/C0
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f066274caeso2931575ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346016; x=1796950816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=XZiva/C0pHbIDwDe/XyY/ryP57FxzDroBylaTo16JW3tg1HkAxxYJ4fK7V50vWooAC
         O5zc2enWJKEx3PuLuEw+Olhu5F2uQ9GYI4342Zxpx4WBlpF7fdXiOFkUIQBYVhHeqzoD
         pbvP+ZZxLxgYzjaZ1sF7e1+sGmkUy+AM898lcnn2dTImtyK7fCKTUd42aPJqX5KBTJuB
         diyqw2L+7mnbsz7qUVxwylGi09gcM9eN0ZcLdpwM0P8/uamA6PGlbF+p8Dc+YU/gZjgv
         vADLjKLgIqP9d1T6/3IIymzPUZpW61IT0CSEOeHZeesH9xu56gI2XC9riW3GiIVKSamZ
         n1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346016; x=1796950816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=PQTag6KAjFQH/Yz8mcjWByuCcYEFWR9IvpibVopHBrgc5Bqy126Dbyw/q4ZgaFdpxF
         z9EmCrQl/HvKvMunysHb4KD1ghAPyJ3yms+B5h0+vrwTz2OiZgPAePT7300zbl9hiKyo
         4954PjZecbAcoj5Ei+HgeZkm/3roNLO3PUX15rXYpTw8v1GFUEtHKkSInq5mTSmK+2Cy
         KUn5sW+8C7DXw9s4fwhAt9VBpzA01CYSGCpmHAA7dxZ2rK1jWiMU6Svy1sIKfQa1Vk9W
         WS8kb4QJqzMjO8yffmN6beFGcgBi0+Q2L75mU6PfjpzgsnJ1Kw6pGbtLf4ZuF2uUlCqM
         1obw==
X-Forwarded-Encrypted: i=1; AL+hErHmx4HccGoJ41NZ2e4dePtEkl+lQF+GiFyknoKAmPyDSSkK9lz4O9g2QwAcAF+fawEKYeuvtvUY6XrqUFw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9R5DE/6VGPp8Qp84TM9mGkP45uQzeYSIYJk/w6hLRcg4FgzQKg
	UYEytzohIzzJIBz2az7oUK2vtJ4Dw3o0yUXUVtSrfzOHAWNTNoYhSW0A
X-Gm-Gg: AZFdTZd3ozgXd3vTEBBGtHWabs6IbWltlFZqXAKOA9ZseK+xyEjIOLFj63r3G+wY8n9
	buC4nLWAI4KsRn+65CAF+aadtNOs+hP4gVEXEmfsZ0v7lzBMtGdfSQymtLJ9vI1obZ2BdOrTpIA
	JDsEtTe4FeipEZ4RCYgVxom4Q63yDptFUNsSDuwif3KtvDkW+5ZgOrNBufp0W0ihOBEfX9M/Twc
	CBo5BRMQaLFuvBVjxLojBYF7DN3Qsw8+qB+H3FFyL5Sw9ExqL1fsHuaMQjZwAc1+WQPs+UkmjLf
	1AcP7FCznpZ/Vd6Fj8rsCFQ3QmGUpp4L6PtKj5uj0NffjMO6dItafGMaD548Vr2weMfA1dOvj+j
	WcQNqqV7bRdpkEwuQmm1gAbY6c7Sqnkc4ZTZ46VP4++BBKdccTSaX526pvsvsrSb9SDsVs7cP6g
	33bA8+bfQzHpbJuNMlp1/vUFLGITyFqjBhVVMVApNmMdO0lfCUbsxh8WN8GuDE0etOUZmTsWP0t
	CvQWIcPIf0XYvrnMoyHLMloANNctDp//qIrDAJBwv9VYJhOM1W+LDXZ46JDd2XfZs0299mHh30b
	tpthqVXjT0dCGIZs38CBB3o4Ln0HYBfAnnqHge9Dq/iypzA+FsReyNcikCE=
X-Received: by 2002:a17:903:234f:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f1ba142861mr3146165ad.10.1796346016311;
        Thu, 03 Dec 2026 17:00:16 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:15 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Fri,  4 Dec 2026 08:59:04 +0800
Message-ID: <20261204005905.29740-9-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b..704713ad96 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.47.3

