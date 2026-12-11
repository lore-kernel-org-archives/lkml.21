Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028759;
	b=I6j4Mvvqgl/HJixL1vG9hKOGN1W9eE/2cTWkudy0ZLHDFgKL5di6tIub71TnxBFm/a1f
	 VmAgJPCE9rMhi1rVUdCuh7Q1ir4bL/iYoN+PU84QKmBaQ7wcjfuKTtLeNl4kVxa0j71qX
	 TwMHJJgTQ5o0QzZW4ZWiihfJgtDPUC8olq2OCXvKFCldwdUfQE+8q7AOrYfmeklHnZAGq
	 vSJnfvteHcK9gIy/7Y+6MOXdpFDQztftBUKjvWopqhuvabQj1JdJYELLHqnGwHo9/JHeD
	 y5bZPmu8aI6wQGcoVqvOhG6iOkV5HnJaUA+rbHbU2byGS3zEbmfHGvvmYDfHTCfK6Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
	b=vmXckKziMV8CT8cBUjOXfSbHtyoVI476MAl8hVKA2fmr7IbuZoA0815EAy9EKDZKjkwE
	 OSn7UocFMm2lMccIk1WiZDCFDtYay2PZKvAKZeE+aVZus1+7w8l3ceWdOVE+hnLbEL2IA
	 KL+uwLA0U7j2kOAYEtrPuXc7Rn9E1a63qDenuwxOVbyt6zoKaCaPFPhCPfUhJVI0imkPV
	 HaCcu3lQRDLfoFtPSyMy8/cYkOW+RgaBWVelBbrzPxTUWUWF9JZ1ndnLVAML1c+nojgsN
	 /S86zc8RNXovQLAc+GLYzWndOKMcoNT17x1dV0d6stkHbbfI7YpOwuRUBHy5i0rylPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTK1ODi+;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA94D606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA94D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTK1ODi+
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso837143a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028758; x=1797633558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=gTK1ODi+dEANUf8Pm39OaFzs7zO1fcFUkFnPcH/FzcNYnWg1yDvnDVTxRBebi6gHi+
         QEWEJca6M7ensaz2GJOZzpifyHnl/h9HSDjBTlGwMh7rGMaOD2sNnyuYWrE8EbYouaX+
         IOHtrzw1oMwmZK28fX8BrrG32MKQKgdXj1JtZ1u/vv1a/hmgDNulZmSgn4OBIP3pJeh3
         Y1IZ7ANQxJB4NUFqa1qqEEIPzjTKmv9rWe1XmohmCiQ1pLGVOdRoIlQRlQ/NISvhh/0f
         xdODyQjb+qx8E5j0rzNm6vq9bKlpOX3fWfMJwq566QT1aYPPLy244aCSHcB8LDX4P26i
         ceaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028758; x=1797633558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=HDsp8zDEPKbk57CW49oH+pzN8S5FThh7xOU4g3N2CUocbhuYnDlCC4ltLqF94jQABc
         NuEsA7LsYQt0VlCj7i/KRcNj9GHlqTjGuyni0afcAlSdpsPNIJemwmpKwc8CfCESpaKg
         dkLRKwebVBFpRK2vwc6NTH5wkVolwVuh+J/JxtibXexm/Db+wl0tqxUmZ3nsMH9oX3zy
         GDKjqYllbp9cDbmoHHRzI9NtHeII4aTiSTkPbPoBGsOHI4oYcHyp6DTDPyzwo/kMp2uH
         Exn+C2oxs3nVUXrmKoc6nY16FDsMbNboiyVbvxJ9BhThO8sDkEwiPpK0dpwywcdxEQmA
         2CTg==
X-Forwarded-Encrypted: i=1; AL+hErGIbuQl3ZBgoDOSUXqCwGY68/wWu6urtVqVtFl18oItT0QfuUqCGlN+6Yc682r2mN5uKcdmgZp2A/Hc3Fo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBfXOTUlpYs5GXvNTgxo2FIcZvdE75Pg5qxNr+5PXx4VwTp2ER
	T0ZZnIiEWlUQB8q/rJm8NANXiNrTHhrNNXEQoM+PIQCMGWTxg/gDahHl
X-Gm-Gg: AZFdTZe7U10U1LZHUNVYvzescrfQsntiCRTSAcbbEz5EXsRrnSngiaZEXnrgcNLBOZI
	ssOPfIzd0fz0L7qDQk8X2e6ea4MabXGxGceMQTnQWzGKw+hH2P1s116L7a2Qk8igTExhzJgEWF0
	XDw1asU/wrPbk4vyqBAeSy87rNF4yV7UCiw9i7Rr/UWnWPImGAQu0WstcZNWeSbDKD8rZiJLIHy
	qP9T+p9IbQw56JH4OT0GV2z3JeXzU+icN6jtdmNyg14Oczo+Rwj7JmxmWmvlDHSHb3uyH6+g6PT
	70610eujmXUfFo/uqMOhDcFJqpx2KjakztieSL/FGtNar/XtI3lVTtz4gQvzAopHf2BLAB4KG1p
	l7tUM1n0hxUJWMX7DKAzRQDDihrPpO6DIG1ohvRK49j0AvnabnOU7NCAtP9xZpWwI5SunDtAgbV
	PBgG+/AxMkrLsh8h+RhOheW0RuyQV7iKsIlyjZoC1JD9Z02eJO14lgiWhaKzCLXKYFq6LATIW/D
	18KCVHEoYHqi27lAR4KET2o71t60s5Qmx8EN2+WJYTAC0bGSmS6FtOOqC/sbYEmH4cpkvNWsi0o
	npkbf8X5tIKXS8epJd5QncYL1o/tMXlmmN+HTEIPpV1G2vZLEQ0830ht
X-Received: by 2002:a17:90b:2d48:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b8ba1c732bmr3398756a91.7.1797028758058;
        Fri, 11 Dec 2026 14:39:18 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:17 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 0/4] watchdog: histb: Add HiSilicon STB watchdog driver
Date: Sat, 12 Dec 2026 06:38:43 +0800
Message-ID: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

The watchdog integrated on HiSilicon STB SoCs reuses the register layout
of sp805, but deviates from the standard sp805 in several ways that make
the existing sp805 driver unusable on these SoCs. Add a dedicated
platform driver to handle these SoC-specific semantics natively without
regressing generic SP805 users.

v3:
 - drop "hisilicon,histb-wdt" and corresponding descriptions in Kconfig
 - reorder node properties in DT binding
v2: https://lore.kernel.org/r/20261124012755.328774-1-mmyangfl@gmail.com
 - fix issues reported by sashiko
v1: https://lore.kernel.org/r/20261122065549.3265519-1-mmyangfl@gmail.com

David Yang (4):
  dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB
    watchdog
  watchdog: histb: Add HiSilicon STB watchdog driver
  arm64: dts: hisilicon: hi3798cv200: Add watchdog node
  MAINTAINERS: Add HiSilicon STB drivers entry

 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   |  52 +++
 MAINTAINERS                                   |   8 +
 .../arm64/boot/dts/hisilicon/hi3798cv200.dtsi |   8 +
 drivers/watchdog/Kconfig                      |   8 +
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/histb_wdt.c                  | 305 ++++++++++++++++++
 6 files changed, 382 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
 create mode 100644 drivers/watchdog/histb_wdt.c

-- 
2.53.0

