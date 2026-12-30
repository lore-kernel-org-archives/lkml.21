Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649571;
	b=Mgff4K3QwNnpPXCkYd3vdlgyLQ81xp4VAEKz8hZ84rJfsEZYZeVlPu52k8y4zOaMDhj6
	 89awlhorwdr1lkauZrLpBXoOvs6THO7vwtaB8yE5GF/r1uEzc+7fYjynlj60ChajHTjuy
	 7jeNQuAwrF5K4uy3kcrr7CmpOF9uL4Grump8OZyFHXRVzXizvkeU1ZkLfXV8NiluWvwyt
	 74WZ09vFRnaJwfphVhH2zwhH09gg5dj6eGR/sRV/V8gOJZjM96TRj6oGsmcZVpenEmREH
	 gkZFsclYnZI3NIyqrdwzrbn9kSpJk66DQtWJXh5IwR3AmDbDKFuRIQQ+ARw0AgKjCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
	b=pfv/WQgnCPgi2vZ5TB5aGtEgdgELbQeirk86xwMgSvJZpahlKlDj6GjB/v1M+TYsiMgw
	 DnOvKseCnhd12lmZECqYayyiIkBDeVELte8p0QC3YJrE0pQKcAHNAgjT9aPtnfoQNgAGf
	 Z7XsCGaYbdH3/bZPOebaj4jkwIJDJNpOIZ1mBTQ1+N6HrYhRXL+LnPaP2mlBw1EZhHcU5
	 VWNWuw2H/2siOpY3HmTiD8270GpF8wBOi7k3F7gROyzhAPGfTDrFBxkbIPo5YQj91Upew
	 7O6rcAk+InyBLgS0b7Dm8/G/4C2mngLVr9D1WUiUWJsv6GZETsIO7X+iwHyErVVUCDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVV3JbTa;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67401606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67401606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVV3JbTa
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso52766415e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649570; x=1799254370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
        b=GVV3JbTaa5WR30+xQUoAcQEt3nPrJ+4Gcv5w15+LFNBChH32mSXFFofyFDsle+0JcE
         3AsSesBqvETvoh5qS3HVmoP+Dt9da7zMJo8OqGjyuCp1QU7ND3oKShQtAXlIxdka8EvB
         R2AagPUN/3COkqGznUbg81gIUkiu1v++gwBjiIOmcTz8AnoI+2tbM7ichygEgI1rbt52
         8MvsxjXjkA+/B4VJ3qLE88jj7pYjQMFnhfjL5OV7B798uZ5RD0HXyywjFk42gUPVBWbB
         uULTnq3qUip3aiVpP8R9ss/Q8GA9W5vKP/eA7MZtsDHqAtQOFPttbMuAaS1Ca2CiYoIC
         fLjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649570; x=1799254370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dr7+0UuTS307wg0prnnXHWBYD41FlGOhwlGRB2+i1s=;
        b=wKLEL+QUfmZQCO341uCoCt8bLxMejiQZhOzpeLmSkfm9TqF6JwWpv15QULeo9NmBrw
         CwwLVJf78JAX3BgjQ0eRVjj9rUklMMOAEnUJ6WnHA3gzGCM9/DtsqPC00By5RTSTf12L
         SSH3oFiG75k3YAO2TCDmVKnLjxEpmYWjTHOkGNtc052oEyfPhNBM0mFCKmcOyiGpxt3I
         zmDp8PjT+9KyshcvGBIgIvsLbweOxPVD24NEUwDo8aBn+4Y2rpCkGSEdle005Wx5vQaQ
         ANFCOJPv6plvzccsos2iCWX57GwYSt3qYTZfMPXCaWo//g1z0LRWgqtMCHTM9wc1Bq9f
         IuJw==
X-Forwarded-Encrypted: i=1; AL+hErHccQJpDO7tABxeg5/C+At0kki79xjtqb7kkTvGK2a8O8bOohH2RWSDPnVM1LIQHyXe5ORHV9tUDFHTA/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH96yTFaBtgKbzoEvDb0P/9vIlQJLnLLazO0p+2+Q6WRxwLkpSA
	X0Ufi7Pi1nHMBfSFD3EGynzb6j5V7688f5mDroj4vhugaqS7O1shLCBC
X-Gm-Gg: AZFdTZcoNN5V4KBLr3pQW/6vi23WtqrQjjaKYmhlggLiCoRTsZ1OHYAkUJ21ZdOxELU
	cKiRQBnlTRMlsWOhkT0Yd1h74e4W6/+6xbhnzID1eQqZggnqQmYPIhXRu6YmAGz31eQcmAxrrL2
	fP4pWRSpiS9b55dsCLMvydSsy/0KqhvQSdrK42pVyvYrOmc4p1D8ghQpc3yMleTwUxxPztkeXVw
	olvaXcGJw9yPuLkoD7iEboTzXN/QZXYhghRg9TpcMVHfZElfnvreuG/xkbz4GrKt4B0o01EqV2m
	Kq4HZ65pIJlHIRTmegy782zV0iBl48xblFceioVGbPevkvV6mP3CHk6h40BNYA2MF5bxygeZ1Tc
	F7CGZtSzQLQhmHdsL3pwVXyY6dXVU4YxlUayo1ynotEYwtcRLq50S03chE/3HYi9FPIwGDhaIwG
	iltqEREXqUbi17RCTMvtaRvLUhGKmJKOPXAkRC5/YlK3Dd3tZyC80WcPrPZSgIBnuz24WgaSsys
	1MqiU8lg2xjSOP1Ze+XP2vQCD3+DqcJ05527bHvxsJGPD3deKiVVcE9HmsU/G2oxgD5tWeMwFrP
	TR2qvpsXSXsD/vLwTDV9/IVNEEVk+2I39BllrCqRrsDzY6FihZW9TQSZNDeflXeuSarBjH6njqf
	S6dw41gYyDkYab52aBIHgPohYpi32FI0/SLYYHVZq82QrLvH5ilyNUNth1/I+bJOqvc3NxXhA4m
	suoSQo5/Q2eYEt
X-Received: by 2002:a05:600c:3492:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bdcf8e56famr428273415e9.34.1798649569630;
        Wed, 30 Dec 2026 08:52:49 -0800 (PST)
Received: from bojack.localdomain ([185.2.144.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm496283455e9.0.2026.12.30.08.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:49 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Shawn Guo <shawnguo@kernel.org>
Subject: [PATCH v1 0/3] arm64: dts: Add Variscite DART-MX952 and Sonata support
Date: Wed, 30 Dec 2026 17:51:46 +0100
Message-ID: <cover.1798555375.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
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

Hi all,

This series adds device tree support for the Variscite DART-MX952 SoM on
the Sonata carrier board. The common DTSI describes the hardware on the
SoM, and the Sonata DTS describes the carrier wiring and peripherals.
The series also adds a Sonata variant for the Cortex-M7.

Patch 3 uses the remoteproc binding and driver updates for
memory-region-names (ebb21cc5d1c0 and 8396089f91fa). Both Sonata DTBs
build with W=1 on the base below with those prerequisites applied.

Thanks for reviewing, and happy New Year!

Stefano Radaelli (3):
  dt-bindings: arm: fsl: add Variscite DART-MX952 Boards
  arm64: dts: freescale: Add support for Variscite DART-MX952
  arm64: dts: imx952-var-dart: Add support for Variscite Sonata board

 .../devicetree/bindings/arm/fsl.yaml          |   6 +
 arch/arm64/boot/dts/freescale/Makefile        |   3 +
 .../dts/freescale/imx952-var-dart-m7.dtsi     |  68 +++
 .../freescale/imx952-var-dart-sonata-m7.dts   |  71 +++
 .../dts/freescale/imx952-var-dart-sonata.dts  | 467 ++++++++++++++++++
 .../boot/dts/freescale/imx952-var-dart.dtsi   | 337 +++++++++++++
 6 files changed, 952 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata-m7.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart.dtsi


base-commit: bb478272f99552bec6527344074eaa6811bdda1c
prerequisite-patch-id: 143f641804a1dbce61e7b35f686e07709b133544
prerequisite-patch-id: 05af0abb0c658f1a502d11505e71c2110d26c414
-- 
2.47.3

