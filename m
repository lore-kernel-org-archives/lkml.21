Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346025;
	b=B3WCkhpCp3KJg7PSd2C68EiOv78FmDkTAF7OGdjrTZV/VOGUWiVcjLFBXsQSIv9gmXnB
	 g4hTrOBDSZd0AcPmY0SZQYgQwvIx43tAA7OqdLd3zKuxNurm9HYDvtGVr/Pzy40pmYVFC
	 DJW95l5xvJ/E9K+L4Ep5X5AXWsgUOeGgCphMScEyL2RjF7F5NrBMTz+SZn8Ex5004RGpu
	 ecROWiShS5XRq6dkz5bHWAxop8BYOOTQ/pn/q8qxoJitnQlpqcg/1WDyfxXjHA4pIV1cp
	 MNW0CLXnO7clqVHyGBpSIsLtgxEpbCi5jgq97nWOXzfdT3Av5LzQ8CthTuAMfrx3sPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
	b=b8jxRe2Y+SQSyrJAkrA3mT2ZLrlwfwt5cegE1KVVW4V5l4lZit7o+ehZgnGy9B7+yvg9
	 EeYDceoNdMtjQJFGFU+2ajTD+k5ngGdHg2r1xGxiZn6OXYXcQZLWI+8MAbkFbpIEXIzAY
	 L6oewRPFS/yxDVpB73jntIsyPL6vYMofZU2xu4+vyEMLzpGUUPPFIAILKiDAjaeThX/9x
	 RjL7q0QGpPqdpDbQAexUX3inuLT6xFXkZorKbCCZ67dRdYhJ2R1mfoRgn5QoFR4XW1X5y
	 DUKcoexjba5O8f5HfEylFp6JiJDdKEc+onxyqzDGI1Io2DziMzrRlCXdevhK3gDDr1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r9/KzUvA";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064E7606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 064E7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9/KzUvA
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f06ff94acfso3295255ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346024; x=1796950824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=r9/KzUvAXPFfuEhgdln0KZTa19SAuLCQDhb7aH3rNh55XL8Ph16tmRaTKSJWT1b+me
         6jTXRn8mXhDTipiBAwigc0cHDlRfmm4lyKp91OgBM2nxdUDIdF1ksEgegqqzTFj/QP+X
         E9xUG1COBcL0LAlPDtxAZThB1qBw6fF3MZpxSPQ1DGbD59oGQ8V4Ne5CEKCdHuRQWoLr
         gnP0x89jcS3ifBH/bva8iFIMwRQXCHV5q0fBT2rOfgsLLIyYXF4lLbVeNleCX5vWNDmw
         MPEmhDj/aeHE5eB7kX6ELK0Bav15Z4cMMglo45bSuZVwaQizRLxu8X66sLouUBz+gyKk
         NW5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346024; x=1796950824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=j1Z/FRn36Aw43RWz5qjj7909NHFT7QZ0646oS9LgWBrzQCOMZI1Vu+RLiW0gNYoMPA
         tQtvEqbrHzsbHsrQPxFDfxJvP4G+K4In4d+3CeM0IG8jCoT4Gb/1h35WOD4Z6hSkcMBO
         qvJd0BAVNMN2cCryMHIt+eV5kMvN4O9sxcs+zRikTHNSC4waAN1ENzmr0BBVWfOVKlIb
         3ZbybulFX6ipC8IaBQvFDLYom8cSq+W+hw62yFT1OLPaHUrvHqPhudj8CbCv4oGGCDDV
         4UPXblduCQVc6jnd8eJlIDVdIs1SvlpdTD2B3bSqwAfTbPdT4aeyMUxGpkOTQl+AMUHl
         ou1Q==
X-Forwarded-Encrypted: i=1; AL+hErH7XwnmsPosE+5xmCWanaL56+TAoN0yW3H9UQ78N2aW+RN0YdMQhPMrbNbpXndkRyxrj/FPMEZxlwxIJLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z834+Ou3Tl334TpWrdoBjn1DGOPopCRnMSWwyAzrdIWhm/Zetl2
	gwfHsj4AGUP5IoqcW9Omu2lRlc50XGWrXN7W5jnZ2urME5Y30m6OIrYs
X-Gm-Gg: AZFdTZfbJ/GYyLKNUJV298y2YueDH2dOScbHSwD6NCtisJ3P+EvpaYk38xs/UnWdZq8
	dsxcBORPvqASK1ek/llFdGLws/l9c5zhr8286p6Qr8cE35ZKUkze/vRzqtSKms78J9xpWVxU7kb
	3aLjKVrDBoQil33h+Mf9sHXwH9OgvDtIMdgkl/6vD2KKDG7v9MmZ9He53+ekFYgPYvxuq26OlDh
	hJlGRuApJdDdcfFF8t82euSdKFzmlTlrSrWh8CibpzUOuAfzMGKfu1kMBtFoiWKMT038gExp9ef
	SALHkYmTVccuji4TW8iQeeOfnOSto/9revGbQ9MvPPYVZdS7Dy3DYKX6z0EsEoQW4W74RTK32T5
	9rbslcow2p+eebhA6V/3J8dxsPNCnqViUO1UEyBybdx8IGY8Mq6bViqsaA+Jy/JvTe8oVfsXCJs
	WydlaXU5tLUBcVrHeuCWU9X37cRO2KsukAPaXX2cLfRh9eSCKR39eeqO0aXjDGGAZNRU6sK5bH8
	+7dSn29u35kdax4zRh++3SNtHKw3Iv2PfmGvSLE34kmXi0DlSuud2JLSzT+YTk39v4iLxWUeYKn
	CrlqMNTPvya7zKCQG/HrGJqZLEoKJpyullO6mr8XUsEzg7dFlU8LZ+QKfDg=
X-Received: by 2002:a17:902:e845:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f1ba1f0437mr2793715ad.41.1796346024231;
        Thu, 03 Dec 2026 17:00:24 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:23 -0800 (PST)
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
Subject: [PATCH v3 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Fri,  4 Dec 2026 08:59:05 +0800
Message-ID: <20261204005905.29740-10-idleassetsd@gmail.com>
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c..33765e001c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.47.3

