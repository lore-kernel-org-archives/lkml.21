Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345995;
	b=ANPBToEpqlQeOK0m/E6CozVzrnoSnUbVjJnH4uxd7HjTswcbVuofeBfr5FOnXENqhAYS
	 eovAbgjezV+4eTDQrj8Jfexczo0mjaNFTiAdfTAo9zY4r5L3XolEY29qCb5kutuKUvckN
	 /T/mvCiYFlALHAhQUeCl/NAdVvryCaOri/uhdCUpgIQ1/wp2/1hU3R898v+eTKrW49bI2
	 On8UhYC1qAUHe5ipoVebk+TPMplhkUQyAtLpEjrsc2KdaRwUIsMtQAHZYsf+3/0ypfxUT
	 kvrTxZdKMHuDLK5/V0lWOoIXn7Hjk2UJ3vhYPYnk/c9q4ScZoDbKSKIK2TEN/dz+Jqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
	b=t21NKozJ3xSUqQ8rLNld3AmVlo4xIhyUz649X2VuQ8fL4Ab2o3Yl3Sk+C8LThByRK0j6
	 DiAJaquEVyhMTwResgWRBeDmFhTOF4+k39Zbth7jXTNGZTRB7OmionV4xwzos7vNLW/Go
	 bkRHeCtGvz64O6XaKOVLuvaJAPtocSd0jbt5J8mmyPnW/Mwqc9bP05WRBmWKca9bfodqf
	 PXkD+zRFbp25jNFJcWjnGI1LmBzI6kd7ih0BRQJ+wPyXgB2kOcL9So5M8qMlkCfYAZE0z
	 2UMobB3QDK2VTm7jZgYWjzfcZ2KWU4TLAS7BdZjzRD2BPhaM1sUGTXavEthrrH+ZPHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Zdi/hXHn";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBE1606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBE1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zdi/hXHn
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f01f296937so1390585ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345994; x=1796950794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=Zdi/hXHnfh2cvJz3rGfS4mavCnXZaWiqkqEIRwvUUhwXAtz8QE0Dyib6bDVn25xPSH
         cp+cQc9n8gukF7Kn/nLiqvR0B4kAKTFlf2VIiRROiEO03Q+xMrOcmE2tfLD1MnT8ziQQ
         dY2u8mqm3ycCIf8K3e+lz1ralvhVKZ6R79XMA4hHSZXugWEZbCDxp/cH7fkN+UI8KsyS
         bYe9/LUV/XbwYpYkebAsmhV5Umz6CWzlCzr6vcaCNTpFlb5UYpAGQ2z5dPkhqRCa+wLC
         fPhzzvfabMRXxXgltuqrtH2tzdVKYhu9AWvhNGcNzDJc6Pnu9sFw+Gd3T+zEmy6z+K5x
         yJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345994; x=1796950794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=y5BqJUEO76cuMlBgPRHUOOz53ASTs/OFiwxrINTnciuGF0bycdD97rE1+DH3PBdqdK
         5uF4DaZJqL5u2N9pRaT32ZuCUjofK6rHJu9c3ydu2IJMVU7i5Qgvht1AkucbsDk19TCv
         3KEWPfoPBZOGhOafLZZjSTpHWXVFtHOL7dDbDhPMSOLjFCYnHlTtOp/7cTpOz9Zceisc
         Q+jys5JKVarWJZpMyB2yQQZwuw1JIJgf/n0tTRvKlxiRDpyVrYtWm9/WqRQZwJtJDuEw
         dzPx7DKaMOkW34bD/X1PquFe86Ku2nCevoGjLnHBMRoPvz3zSkVi+OYztDjWbpyEpXBQ
         CBXg==
X-Forwarded-Encrypted: i=1; AL+hErE4UYysRZeZnx/2c3Sw7DmuzOEvCfJGodAxqH2WoQGr20aHAshCuw79QVtfTnXBqUzSQ9GpRJnqJtRsrOo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WZq4L460O38hH5Pt/spX9+j+IMMU7SBeeUIKmCrlqmRMU4lgV
	jfBuhGDftdlnJ2z/0Kn9u38SqX22GjkWO+OoRkEXZcWPEpTvMC8kQZOiiVOd+Fvh0iCQgQ==
X-Gm-Gg: AZFdTZepgoYCt28TpFFPcYK+MymHcQxaElhBfk0fWFLW8XBqz7KdaW5yBEwM9qMIxbQ
	TLZKmiuYhaFHzIAUP8aWN5P3vdkNO/ngdmzdiMtBEBbKOmWGZv/evH9AX7B5zdvaMGO8AVPopMu
	ISRyvm8t1GgJ2UTmrTRm6fZXHAiLJI00xO337aD+ERRbNygcLf5fRXBKyaGRdZBM/tI+bPTP5us
	7ARR4YmQ4do3rDasf1Kfd0Py1HAqAYws1hFIFSoWh6WCdHo6iFO7nLVEa2HqAsBuee9V8IxIBzW
	/M7nTg2O7lp2x4WQJ7dtYKOq9O6y4zalbLl6H89Wp6qzALM/z42lM/8Yv76OBVKP90vHXBhRuwl
	vstQHOHnf+Vxiv7g4kaQ5metg42OmgBr4Lj7EN1VTVKqot+jqdULvuCt/nvfcvWs+VbHnwCC9Lc
	fDNYCgkHiN25xhH3/0uDWm3+IX5uE6t/XCiN8VR+5Rp6Sq5LUON7gpgtMOTI57ZjDctsgEJV4rj
	Cp5mHylKlMudXqYSRVr51l53EH6v3JQzMCWNq+dfWv0wBdw048igAcrJ9cLzl9ZJRgrPBrnXgkV
	9RneM+72kYMFNWgeQq7z+ffaVTXnH9AwMiO6HA==
X-Received: by 2002:a17:902:dacf:b0:2d7:107c:917b with SMTP id d9443c01a7336-2f1b9bec464mr3476935ad.0.1796345993684;
        Thu, 03 Dec 2026 16:59:53 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:52 -0800 (PST)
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
Subject: [PATCH v3 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Fri,  4 Dec 2026 08:59:01 +0800
Message-ID: <20261204005905.29740-6-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82..bea5ebb5ac 100644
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

