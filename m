Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907596;
	b=jhpkR+9AqiXKUPpMjRHv/sbugJD+JWhUVklxHTg/YxhrOHUm0VESvaE+4+oeDIGSYne1
	 fhh2d0AzSsoVhTz931KQOmS3H2dS+4NSCli2Pajs3LD0vOiVi5PtjUOHAZmM4ILjwgExg
	 Ti4hIZa2c0yHo7eNSKrQwMzsa2Wk5iAo2BCb/rhfwrq3m8UK+Zqtb3gW2b3c8BqVpMvf6
	 g+1DCOHf2KVBUHlLhpckYc4/Rh02y5JU0oS2jjjAkFMMb9oayjxKPkAU8ZoHAgowxUVvA
	 hXmYkSNztVjANx3RbzdH7dtHMMGf+Ft9T73WNleq/wtTNAqUtb018muDkbjJj5lLs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
	b=fiZYpHQsnPfyLmjB/xBJaLxERleCWKDmUbz4XGVv0IdAh8aj0zpTQ//CZF0pGSRuySsV
	 fvupveH4Q26+64v00fRsuYU8PIxWHr6QFBdFtQ0xeoXsYNAnH4vcD/ZZic4yLQDz3HBBO
	 iSW8n8BjhmL/MOurTHOo4Lj/fLfyC7C9V43y1rVynu2jFy/PNGHmiyhazKKGS9aFlvY/E
	 n59w9QwCkSJpvgs8lfuF+rbmv+JfgZ/mX5qfv7OM2WREde/UqKfTqMw+WQQzn6D652th0
	 aQ9D9bXvPuqk9YjzbqGG2GxKcUp9HP/NLj7QNsdBDEP3nIv3a/Ir6V3gPy4/PbZHAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="ri8t1Wb/";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E361E606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E361E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ri8t1Wb/
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso177567a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797907595; x=1798512395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
        b=ri8t1Wb/s4w76tS84HrqG+jnavI8SHCZNjrAqozE7TKiraR6u148fZFPMlfgXuSCT6
         fVZJ4a2bAiKIcMCzQmMy9Dz16LVvBomHkTc/aGT4U4ngjI/tb7/J+W7k8Zpd7zC8c2V+
         3b84lYigqy9YMb7l/WnMhJBkqNGCdUnzz7MR3HD/7h3MsX65nsvTUXAse9I+M7q4Y0Kg
         iCPqrSmmv8TzXj8/kRpAWvaKWsPr3yuXhyiYPVlHfz+0BQspRPVWkohN0LcCPZk7VP65
         8vfkumRWSxBEWsvYcBh1LXQCQuSdzY6Mb3Ryn79UxaDZM4udy4A7XmDmg4lWpn8lq25V
         LyKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907595; x=1798512395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
        b=NAX2Y3mqp6Eof/yvIXHVDv39vuUdM/8NGc1LIGy9XPOukmX6viz5pw/qq9+2rilEPd
         tjxaBOIJSslU+IJGW60CcDMkJ2uEu4nM9X+/jM8Zv+pMlDpysV6ZmSosZUqWIOORRLJG
         wIOHT3JSQAcwJ5pB+cxonDO3LWIGv+D6oDrsbAEKI6KsU4xIMF2DFtZ3UIuAgUPfpvZQ
         VP8IiQ9ALRL2ozwJkQoIAZPWBBARsRHiXNY2I2JoZvV78xHBtYFAXmQ5krGKNXOLn+L5
         8tf5Oba3LGtRKAUE33wOdYGTvb0z5Xzt7IymC58khPUiJuN3v8Ye5d6zZStUUMPRVIoa
         AgkQ==
X-Forwarded-Encrypted: i=1; AL+hErGtjs2PBoNfXdoGaklXU/Iv7bfsp+mpKxFz0BPIyq3HjeezF9Adpc8aDQqfYKAYtN5lh6hRMyn69I0fSHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKSwxspLyI4KsLJlIMEtFI/M3hlh4+xLaGrfOEYIDutt/zhcW/
	aQP/aRExFWRuyEnlIrOLmRzVvnK8lIywEf9gaddmplOobCOCAV/BETBDMLbNW5WINBg=
X-Gm-Gg: AZFdTZfxPgvv+GSxMY7q1aSA0wfUz7zs23Dbh8JhhSRmKLIY3lN51ey+g9zlbCPoddc
	PD3Wb+RF0gXEvf6r+8TUuV6sv9GHS5eRBkakwOrMRhPLy4fONiZPMeueikbip9y8BUZJTDGeGMd
	hapeWmo/X4VpPGbkkA3K9w6MIpr6Yt9mIENK/++jU2Wo4pcdZVFZ+CYee90tokCvXHmwWaRHBi3
	NH9UTQCeSgcqyPlXeZgpDfZLYyY7RWKeg+lt9IhTYd8jg1dcmR+S7feyiBgwq0k6C4/73PXTtFY
	zzqKH8aWWsAhVTe7CJd5DJ+3fJKMcXKOsENtH7X20sXMPMD7TL0q+jcqhicSieh1XD/BwTM6Caz
	krAJ7PxbeQ+8BNKE7mLhSbF0x1Hvrd6jQyvvKDrSFDBwXD2sPqOuNd9UuqSYiHLtEeVPmaduTaB
	yu82HE/OD0MRIT+Fz05Ti2hwqOX8e4B3k9JM2HM6QpAwje1Ng9hgsOT+GM6P+qw6ZbMGpSoQlzU
	mL3bHKprCSKRX7ulX1Y0qSMYqFH/plbLuMa1gq9VKzcqunijWVkP9tU6I3Ur6ovpuJI8oTxNBqO
	ve9EtF0c+sK3HkESTcuBvHDaX6pzeQWPj383yW6o9ZtFKqyTy5kAZtqvBKHgtzCRJmw/Jt9uYZn
	dDc4QPyraz7PAyWTq6y2YW4BryFbIk5b+nsQ=
X-Received: by 2002:a05:6372:4590:b0:41c:d3a2:4d9f with SMTP id adf61e73a8af0-430dd12c578mr702583637.32.1797907595263;
        Mon, 21 Dec 2026 18:46:35 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm7238965a12.23.2026.12.21.18.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:46:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: nuvoton: npcm8xx: Add stmmaceth resets to GMAC nodes
Date: Tue, 22 Dec 2026 02:46:34 +0000
Message-ID: <20261222024634.2155203-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

Wire the IPSRST1/IPSRST2 GMAC reset controls into the NPCM8xx gmac1,
gmac2, and gmac3 nodes (IPSRST2 bit 25, IPSRST1 bit 6, and IPSRST1
bit 21) so the stmmac driver resets each MAC on probe instead of
relying on the bootloader to leave the controller initialized.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi b/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
index 4d1f8b9..da4796e 100644
--- a/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
@@ -65,6 +65,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x24 25>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg2_pins
 					&rg2mdio_pins>;
@@ -79,6 +81,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x20 6>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&r1_pins
 					&r1err_pins
@@ -94,6 +98,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x20 21>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&r2_pins
 					&r2err_pins
-- 
2.98.0.rc2.307.g244b56dba8-goog

