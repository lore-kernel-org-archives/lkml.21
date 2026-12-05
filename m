Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460156;
	b=WP2baGRuWdAXRrZqofzUhdJ1dK5v5HcjYj9F1JtyQw88KbQHiN7AHaXhykx66NPXmwqm
	 ZfyujpEjPdUvZivkgJP0Jt1oeR4ZGxEdvAEGbwBDVhO7rnNGrFOX2/4PFzQyloZFND5Px
	 WslFVJWrc45ZCI095fZnNKS5aZn4mGVjiY2RXxbd+ghpU6rjsGHlWmv+yMc4ZX8JTHz2Q
	 u7eDI5/uDid/oOLt13+kQWB256eNGJ4JmnOVxCxk1KYeVj9em3Y2nwGvCPbssrLBnFZ8k
	 xfJNTPzecWBgLlD1Ci/pswvoZwozonUCBOv4aAKAVF5VlpsGa4VdECFX95tTvhzkAGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v9kmEUOA5T51gtZRUvDcdKwW/rGVB0TUIj+yJFL2GNU=;
	b=Wh49hgZt0LpmAnsi5Qq+kOXvC3VivKlhfYnvkv8bqbCyZGDzX7Xp/nwAIG3Fh5KSHztg
	 oJm93CdJRc6Np5BLh8EgpZlfbqXBtS28Bf2IC4q8GsWuldsayXpWezkv03QaWy/xOs7ys
	 5hIVNUywxOyr6xoVA43rF3oyXsbtuiZCZ3+m0xOGkWK2jeB0kKhBK668F2K9yChw2shjL
	 ItF5HFVgnRacxNoEs0d895pViS2A+tpLJjofzdsnf6QC/V4pGT4k6e6vfYiSlOziUQETL
	 tbdDshY0UgrxWyWjnfQIbs9QQ1touCsDwqf2944p0G5JX+ZC2tHNOBnNxjnH6g2OBJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0uvigj6;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E23606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E23606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0uvigj6
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0481b35c9so12750195ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460155; x=1797064955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9kmEUOA5T51gtZRUvDcdKwW/rGVB0TUIj+yJFL2GNU=;
        b=E0uvigj61ILvUQ02OCTFAX+ZwkT0HyowwXByZ6u1jGM61a0UImY+yCMHtG09dhdKpV
         s4FUqu/Zvylmb88L55d+pXRa4IG/m93goV1eq4F0KaG5dndjo22/cv3i2Ht3G6heBlzj
         eQVrvhA1ys3xUzV3AyurEL8e/iONa4nXuQ/wZOvCC696/Mk/GvuBacP1aLd9zqj+4nPX
         OsHLImPuSnd/VO6Kb+LGUndjgU4PUY/aVBJlnG+n4NnTiejyFlP6GV60dJWguFiR3NRr
         XuLCPLk4H00llKaCWbLyYfp/Il/CGonxoBrOcpPlwm7yHc9ZnuvVCbYmUPw1qczw2UVb
         XKQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460155; x=1797064955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9kmEUOA5T51gtZRUvDcdKwW/rGVB0TUIj+yJFL2GNU=;
        b=LBeSlDiV0pZxZmhAw+auyw/ppzwT5TyCuGyqD8wWXDKwJhY9N0YVOHj9bgYISMBcog
         p5SdN/B6QMsrgNN/4fSukb1r5/MmJ3MLoF3sngJ8WgQnSj0Znz3S7ZgNV52u53T0zL/E
         F3HzBORvFTwEPQK8PesgmfxUpdD1jHWaUoZbWRr5oygXSuFT4DTAMYLTGHBRq/1eC9OZ
         ZnumHuJgB8aGNcF/qp5+dgX+5PqbSLadc2WJ08iMWIAyWck9hdsOFXkHO0CGk5gCmwea
         6bd5fTfATSYIOgXHIwdxN9paFUkSUZV8/tCGmzf7obYXbrVIN1S67veEvJZrXU0OskkK
         CeLA==
X-Forwarded-Encrypted: i=1; AL+hErGqMvBLTQKahRApo9bNq06fdOAfmROTBlPS+tJJCO305TnJCyyZmWwkMDfOa2vYfJNe+2FaBMp2i+cnYuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIjekulKcLqKDRYoQn6Ufur08v5/DOR6HEyBYVqL3vyKZJnydE
	o77kU6I/03LZ2s9LpZ+yvrETsLVdgjknNkblVlgBuvdflq9Jr2HFEp9l
X-Gm-Gg: AZFdTZdUq+Px7TYZd4BTwjB91eCNdCribrNePbqjwQh7IaiDK5PW3MTBM/gEV6qaYky
	P5arbXZYuj+eQiyIbI0G9xVDCARLA1vRTsyqeDsxzWmgzsVvUpaWpXmeDBe9MfOlWuZbtGsIa3a
	50kKJASy73a6Q6StN4OjQQZpDcm7S7LNwkLc5H4XpTFAsAENMCOCE2ipl1oP/sux4DRngmTYq9Y
	J/eF6volczrKcodCFEDJHU0nObGdjC6AfZoxBKCgFzHniTlOxfevnvrKPkfcfVISi0P0q3QHgxS
	KlYmqjwlwirGSo4J9XiV0lpYk2jMqFi8ucWdavt/y1ZEjbxzuoZEKl14JRcEqa5k49zqPHPGl6M
	mbu7QnPb6tdnxXkcCQ6b3js2VRG2KMMJ1Bs/kSw7TYnP71cE97R6V3CfqqPtcMjzrn7JmIdYtKn
	DMgnPzTJXE6Wi+8dlPaEgtJvdM420Kc/uNUjheHziO9ExqTsCl7MmU8dqyNXssCMI7l//PUhela
	obTfaY/FMP1B4NXAJRA4C/GTDIIG8CzGsTLpo1OVgEhkCfIdm8YcwJHxhmJw0ZvaXhNsI8cZae0
	EoJ9TI0uEPYrIMJIEvmb3gTsG/aQjM+4MxssUKRArERKBuepm0suGHbDSdOa4S0KjA+HBv+163H
	o06ron4Wv3xqZdw2+9u3WB+m+b9h/9tjJhrn1cpbeaIA=
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b5e0600e4dmr3648468a91.14.1796460155302;
        Sat, 05 Dec 2026 00:42:35 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:34 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 0/5] ARM: dts: bcm47622: Add RNG, GPIO, I2C, DMA and crypto blocks
Date: Sat,  5 Dec 2026 16:42:16 +0800
Message-ID: <20261205084221.1564842-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series adds the blocks of the BCM47622 SoC family that existing
bindings already describe to bcm47622.dtsi:
- iProc RNG200 random number generator
- MMIO GPIO banks
- BSC I2C controller
- ARM PL081 DMA controller
- SPU-M crypto engine and PDC mailbox

Not included:
- WLAN

Note that on CFE-booted SoCs, the RNG may be locked to the secure world
and every read register returns 0xdeadbeef, so boards booted by CFE
should disable it.

PDC mailbox and SPU drivers does not build on ARCH_BCMBCA for now,
since bug fixes are needed for it to work correctly.

Tested on an ASUS RT-AX55 (BCM6755)

This serves as a complement to this patch:
[1] https://lore.kernel.org/linux-arm-kernel/20261204151052.393800-1-wafgo01@gmail.com/

Ho Jie Feng (5):
  ARM: dts: bcm47622: Add iproc rng
  ARM: dts: bcm47622: Add GPIO blocks
  ARM: dts: bcm47622: Add I2C bus block
  ARM: dts: bcm47622: Add ARM PL081 DMA block
  ARM: dts: bcm47622: Add SPU-M crypto engine and PDC mailbox

 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)


base-commit: 32c2ae169607225211092a0cfa58eb84e6fa0778
-- 
2.53.0

