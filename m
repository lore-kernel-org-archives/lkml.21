Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265968;
	b=r4p7Jg1VIo9XDAfeJcjeSLeXKMNFo55sI++o7C93NMGtEdwv2k7wAMvTBoWqU0QShfOd
	 lAyCp+Xk6Aj3AtrnKrmwTsFMI8VRlh9/yGPlThsg2LOZhcrlPMAKbPLPdE9z5MAY0zX7i
	 PJ31XWlq+ehycOvJ3aXKf4D0OX5jMcAnhn1zYXKtNHDOhIdcwd5uONRlv3QJAxY6cNXFD
	 xzXOlS26Xa45VWsqHVafCy9doMZkRA6wMV2C8/fgecjhViJSKTuiZMFLCobTMlSQlRau5
	 ypQUrMiDGNWE+sr/5iuAa/lWkOIYGH3JdXenZoEVXRjw79SQT4yUv4onTCBR0I8F1TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
	b=gUlDIlaE4Lb/TxMqdMpu67Ra/ur+IP4PcinhfTvLqmHqMQdjTZSGWg1pZblMW0Tc1QsR
	 J80HJ+y5Z711YjYn16QZcKa8GMAzH3npuFbargACZE/rHk5pLxYzsVS8p4X3zGLz3JMG/
	 ONMuRn0SLOCqhhqNdsikX+/lTSdMDrqfPQ57KV/lOfQfX46ROHVTWUff/0tJhlRTrMd4Y
	 SsdwmwCVTHLBqox5Lpj3byGy9mLB0jy8aArlYcjAnCapApEcr0XuTvcEbu/6Rp8LpQ4FZ
	 MrUk8eXEF8JhZN4j0q7pb+kXVR7CXqdFl5SECZUfMBitjByf5GLPqr62VAapspaEw6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXyFCEQ3;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7AD606A33D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7AD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXyFCEQ3
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so1813186eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265967; x=1796870767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
        b=vXyFCEQ3994FAH5hPcToCs0sf7/TRste5vMqnbFMy3MaAkKGE6nnhOeOz5sFxG8dKn
         4WcsagPbKZZwKNBUuVxeL5vW9ogHyXcpRI56/lpKFDvYHMv5UEjbnDe8r82xSAAaYBRo
         CBUoygoPZ3i98OGX1r+ljj2No4jfP8YCXj6TVgHC5IKFMQ8g8KcYyf/S/UQkjvPRku7K
         8/aWIar/RP5wy9PpNt/C/f6LShPeBnc/F5eRScKVtQH/tUUffO3ibwiuG0wbr1uwf7SA
         3wAinh65B6jyXNxATY5Bd66Y7wqnutpGgYTpNF4kwkGW8p+aTXdLYnb9tE+s0VKtCyow
         k39Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265967; x=1796870767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
        b=oeeh7KJ38aB7GbUZWJPzc0cq28O3ryeg4mUPtvCMCOFZW7EM9SfcN7CS5dvbZhNwSa
         jtm9YQJKmCO9zep1CH51Q/+UlctXm9EkeUK2cC5s6U0e0PjF19rst5OphXh6N5GUfCxJ
         oNKd+NFyRl2WeIH3HP+RTaHqRIVtdVRiroSKNRUqRjeEJAj8nJK80JgxeVOK3Fecq4t0
         e7uR7l7VKiGF0uGu0hJgrC52UscGpG4bK5VkQcH7GZ7Tfz11UA1RxhOnlvB6LAWhlJ2C
         0HxO4Pc4ESqOiSuUJPI1yxSd8B0LNKdPr8wCmrXkzlNLqSDJ0WO1cLs9til5/ALUbNMd
         HKYw==
X-Forwarded-Encrypted: i=1; AL+hErHBRaZylLnhmuLjcHRTgeVUzZUUpKuzui99X6lJbTMSbQewymFW/nbbtBZu2+gScpzNyzL35PerPNbP07Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qu8ldFDQYX/1r12ljvzWhMWEAzN4owCZaZdFNKyLHDp/xZ+tW
	ntCJxDVUNJd9qLPEL9MnKC4T7kT9C3/cdoId7K3II/rRJGrWauiaxnIx
X-Gm-Gg: AZFdTZcCAAJnOTYp4/NSbKyqBldABRf9SBry05yjsxJ8402/Xy6uMuf3jjQjxVpjiH5
	egpArJezTFw1gofQrmZutqMKUUM070GIjESaixXOLmKq4A8Eo6OOjXFKJioV5IsFMG/1UarvLNa
	VHlIYGB9h+K9QshtWDlzevm/P4uhrX6ZIU52+zpl9TjqsTP87FTKmX0gMFGQUceIqC4Xx4P/7kT
	V4wsAKmzXymNFAs1uGpewfroLoJ9fUam3NWC5H2S60JnRb7x3+WBJtorZetrhhFHUJj4CdoQBKJ
	mQBw2ltxuwY5UFIY1U7b2cVNS6yWnsgkClHJwkpMdfSpwTKHj1GJ00JFPpFhquEvf1sYPMdaYVq
	FtOgeYaQB45Lja6YAtSkgE8PRbsxSoglWSx4tSmFCWILeYNvhoxyTdOWbnBDigSfDKgLtmB29Cb
	37PBS4gYDXD4DxxdNDHbh5eydUApwR323rlrmxch8VdjWb2WeW1Hzhp5bEQOYwQVM8z6ucrn/ne
	yQQf20eWkWznoaRkZYz8M154TVz8jBvLBenNA5ttvt17Xk3EL8Dcphy4r1fTezcM3W27Lx7OCr2
	la+HkGpDhGjelRyU+Ca3MUM8dg4MWCV9PINccZPckJgQVeEgw9FpQSk=
X-Received: by 2002:a05:7301:4209:b0:369:fc93:eda5 with SMTP id 5a478bee46e88-3857054b988mr44986170eec.39.1796265966831;
        Wed, 02 Dec 2026 18:46:06 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:06 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v4 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu,  3 Dec 2026 02:43:37 +0000
Message-ID: <20261203024338.13729-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.52.1

